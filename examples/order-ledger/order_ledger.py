#!/usr/bin/env python3
"""Order Ledger: local orders, a fulfilment queue and a tamper-evident audit trail.

Uses the published b4n1-db Python SDK (0.2.2). On first use the SDK downloads
the precompiled engine for the platform from the versioned GitHub release,
verifies its SHA-256 against SHA256SUMS and caches it. No compiler, no server
and no network after the first call.

  1. Seed 8 orders as documents and push one fulfilment job per order.
  2. A worker acks 4 jobs; the 5th is nacked and requeued at the front.
  3. Mark one order paid and query paid / pending orders by field.
  4. Write a KV key, read it back, and confirm a missing key fails typed.
  5. Audit log: history for the key, intact verify, root changes on a new write.
  6. Backup and open the copy: same data and the same Merkle root.
  7. Export to JSON Lines and import into a fresh database: same data; the
     import writes its own audit nodes (recorded, not hidden).
  8. Benchmark: 25 KV writes and 25 KV reads through the SDK.
"""

from __future__ import annotations

import argparse
import json
import tempfile
import time
from pathlib import Path

from b4n1db import DB, __version__ as SDK_VERSION


def order_name(i: int) -> str:
    return "order-%02d" % i


def seed(db: DB, orders: int) -> int:
    for i in range(orders):
        db.doc.insert("orders", {
            "order": order_name(i),
            "status": "pending",
            "total_cents": 4900 + i * 100,
        })
        db.queue.push("fulfil", order_name(i))
    return db.doc.find("orders")["count"]


def work_queue(db: DB, acks: int) -> dict:
    acked = 0
    for _ in range(acks):
        job = db.queue.pop("fulfil")
        if db.queue.ack("fulfil", job["id"]).get("ok"):
            acked += 1
    job = db.queue.pop("fulfil")
    nack = db.queue.nack("fulfil", job["id"])
    return {
        "acked": acked,
        "nacked_body": job["body"],
        "nack_requeued": bool(nack.get("requeued")),
        "queue_pending": db.queue.len("fulfil")["pending"],
        "queue_peek": db.queue.peek("fulfil")["body"],
    }


def benchmark(work: Path, ops: int) -> dict:
    bench = DB(str(work / "bench"))
    t0 = time.perf_counter()
    for i in range(ops):
        bench.kv.put("bench:%02d" % i, "value-%02d" % i)
    put_seconds = time.perf_counter() - t0
    t0 = time.perf_counter()
    reads_ok = sum(
        bench.kv.get("bench:%02d" % i)["value"] == "value-%02d" % i
        for i in range(ops)
    )
    get_seconds = time.perf_counter() - t0
    return {
        "ops": ops, "reads_ok": reads_ok,
        "put_seconds": round(put_seconds, 3), "get_seconds": round(get_seconds, 3),
        "put_ms_each": round(put_seconds * 1000 / ops, 1),
        "get_ms_each": round(get_seconds * 1000 / ops, 1),
        "put_per_second": round(ops / put_seconds, 1),
        "get_per_second": round(ops / get_seconds, 1),
    }


def run(work: Path, orders: int, acks: int, bench_ops: int) -> int:
    db = DB(str(work / "shop"))
    doc_count = seed(db, orders)
    queue = work_queue(db, acks)

    docs = db.doc.find("orders")["documents"]
    first_id = next(d["_id"] for d in docs if d["order"] == "order-00")
    db.doc.update("orders", first_id, {"status": "paid"})
    paid = db.doc.find_by_field("orders", "status", "paid")
    pending = db.doc.find_by_field("orders", "status", "pending")

    kv_key = "order:" + order_name(0)
    db.kv.put(kv_key, "paid")
    kv_value = db.kv.get(kv_key)["value"]
    missing_typed = False
    try:
        db.kv.get("order:missing")
    except RuntimeError as exc:
        missing_typed = "urn:b4n1:error:b4n1-db:runtime" in str(exc)

    history = db.audit.history(kv_key)
    verify_one = db.audit.verify()
    root_one = db.audit.root_hash()["root_hash"]
    db.kv.put("order:" + order_name(1), "paid")
    verify_two = db.audit.verify()
    root_two = db.audit.root_hash()["root_hash"]

    backup = db.transfer.backup(str(work / "backup"))
    copy = DB(str(work / "backup"))
    copy_kv = copy.kv.get(kv_key)["value"]
    copy_docs = copy.doc.find("orders")["count"]
    copy_queue = copy.queue.len("fulfil")["pending"]
    copy_verify = copy.audit.verify()
    copy_root = copy.audit.root_hash()["root_hash"]

    dump = work / "dump.jsonl"
    exported = db.transfer.export(str(dump))
    lines = len(dump.read_text(encoding="utf-8").splitlines())
    restored = DB(str(work / "restored"))
    imported = restored.transfer.import_(str(dump))
    import_verify = restored.audit.verify()

    bench = benchmark(work, bench_ops) if bench_ops > 0 else {}

    summary = {
        "sdk_version": SDK_VERSION, "orders": orders, "doc_count": doc_count,
        "queue_acked": queue["acked"], "queue_nacked_body": queue["nacked_body"],
        "queue_nack_requeued": queue["nack_requeued"],
        "queue_pending": queue["queue_pending"], "queue_peek": queue["queue_peek"],
        "paid_docs": paid["count"], "pending_docs": pending["count"],
        "kv_key": kv_key, "kv_value": kv_value, "missing_key_typed_error": missing_typed,
        "audit_history_count": history["count"],
        "audit_history_operation": history["nodes"][0]["operation"] if history["nodes"] else "",
        "audit_verify_one": verify_one, "audit_root_one": root_one,
        "audit_verify_two": verify_two, "audit_root_two": root_two,
        "audit_root_changed": root_one != root_two,
        "backup_ok": bool(backup.get("ok")), "backup_bytes": backup.get("bytes"),
        "backup_files": backup.get("files"), "backup_kv_value": copy_kv,
        "backup_doc_count": copy_docs, "backup_queue_pending": copy_queue,
        "backup_verify": copy_verify, "backup_root_matches": copy_root == root_two,
        "export_ok": bool(exported.get("ok")), "export_bytes": exported.get("bytes"),
        "export_lines": lines, "import_ok": bool(imported.get("ok")),
        "import_records": imported.get("records"),
        "import_kv_value": restored.kv.get(kv_key)["value"],
        "import_doc_count": restored.doc.find("orders")["count"],
        "import_queue_pending": restored.queue.len("fulfil")["pending"],
        "import_verify": import_verify, "bench": bench,
    }
    print(json.dumps(summary, indent=2))
    ok = all([
        doc_count == orders,
        queue["acked"] == acks,
        queue["nacked_body"] == order_name(acks),
        queue["nack_requeued"],
        queue["queue_pending"] == orders - acks,
        queue["queue_peek"] == order_name(acks),
        paid["count"] == 1 and pending["count"] == orders - 1,
        kv_value == "paid" and missing_typed,
        history["count"] == 1,
        verify_one.get("intact") is True and verify_one.get("nodes") == 1,
        len(root_one) == 64,
        verify_two.get("intact") is True and verify_two.get("nodes") == 2,
        len(root_two) == 64 and root_one != root_two,
        summary["backup_ok"] and copy_kv == "paid",
        copy_docs == orders and copy_queue == orders - acks,
        copy_verify.get("intact") is True and copy_verify.get("nodes") == 2,
        summary["backup_root_matches"],
        summary["export_ok"] and lines > 0 and summary["import_ok"],
        summary["import_records"] == lines,
        summary["import_kv_value"] == "paid",
        summary["import_doc_count"] == orders,
        summary["import_queue_pending"] == orders - acks,
        import_verify.get("intact") is True,
        (not bench) or (bench["reads_ok"] == bench_ops and bench["put_seconds"] > 0),
    ])
    return 0 if ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Order Ledger b4n1-db example")
    parser.add_argument("--orders", type=int, default=8)
    parser.add_argument("--acks", type=int, default=4)
    parser.add_argument("--bench-ops", type=int, default=25)
    args = parser.parse_args()
    if args.orders < 2 or args.acks < 1 or args.acks >= args.orders:
        parser.error("need orders >= 2 and 1 <= acks < orders")
    with tempfile.TemporaryDirectory(prefix="order-ledger-") as tmp:
        return run(Path(tmp), args.orders, args.acks, args.bench_ops)


if __name__ == "__main__":
    raise SystemExit(main())
