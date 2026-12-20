#!/usr/bin/env bash
# Live verification of the Order Ledger example and of every install command
# in the post. Installs b4n1-db from PyPI in a clean venv, verifies the GitHub
# release asset against SHA256SUMS, runs the example twice (cold cache and
# warm cache) and asserts the measured results. Exit 0 only when all checks
# pass.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="$(mktemp -d /tmp/order-ledger-verify.XXXXXX)"
DB_VER=0.2.1
CACHE="$WORK/cache/db"
export B4N1_DB_CACHE_DIR="$CACHE"

cleanup() {
    rm -rf "$WORK"
}
trap cleanup EXIT
cd "$WORK"

echo "== 1. Install from PyPI (clean venv) =="
python3 -m venv .venv
. .venv/bin/activate
T0=$(date +%s%N)
pip install -q --disable-pip-version-check "b4n1-db==$DB_VER"
T1=$(date +%s%N)
INSTALL_SECONDS=$(awk -v a="$T0" -v b="$T1" 'BEGIN{printf "%.2f", (b-a)/1000000000}')
echo "METRIC install_seconds=$INSTALL_SECONDS"
pip list --format=freeze | grep -E '^b4n1-db==' | sort

echo "== 2. Install the engine asset from GitHub release + verify SHA256SUMS =="
mkdir -p gh
base="https://github.com/B4N1-com/b4n1-db/releases/download/v$DB_VER"
asset="b4n1-db-linux-amd64"
curl -fsSL "$base/$asset" -o "gh/$asset"
curl -fsSL "$base/SHA256SUMS" -o gh/SHA256SUMS
(cd gh && grep "  $asset\$" SHA256SUMS > SHA256SUMS.asset && sha256sum -c SHA256SUMS.asset >/dev/null)
sum=$(sha256sum "gh/$asset" | awk '{print $1}')
size=$(stat -c%s "gh/$asset")
echo "METRIC github_asset=b4n1-db@$DB_VER name=$asset bytes=$size sha256=$sum verified=yes"

echo "== 3. Run order_ledger.py (cold cache, engine downloaded on first use) =="
python "$HERE/order_ledger.py" --orders 8 --acks 4 --bench-ops 25 > cold.json
cat cold.json

echo "== 4. Run order_ledger.py again (warm cache) =="
python "$HERE/order_ledger.py" --orders 8 --acks 4 --bench-ops 25 > warm.json
cat warm.json

echo "== 5. Assert measured results and print metrics =="
python - <<'PY'
import json

cold = json.load(open("cold.json"))
warm = json.load(open("warm.json"))
for label, r in (("cold", cold), ("warm", warm)):
    assert r["sdk_version"] == "0.2.1", (label, r)
    assert r["orders"] == 8 and r["doc_count"] == 8, (label, r)
    assert r["queue_acked"] == 4, (label, r)
    assert r["queue_nacked_body"] == "order-04", (label, r)
    assert r["queue_nack_requeued"] is True, (label, r)
    assert r["queue_pending"] == 4, (label, r)
    assert r["queue_peek"] == "order-04", (label, r)
    assert r["paid_docs"] == 1 and r["pending_docs"] == 7, (label, r)
    assert r["kv_value"] == "paid", (label, r)
    assert r["missing_key_typed_error"] is True, (label, r)
    assert r["audit_history_count"] == 1, (label, r)
    assert r["audit_history_operation"] == "put", (label, r)
    v1, v2 = r["audit_verify_one"], r["audit_verify_two"]
    assert v1.get("intact") is True and v1.get("nodes") == 1, (label, r)
    assert v2.get("intact") is True and v2.get("nodes") == 2, (label, r)
    assert len(r["audit_root_one"]) == 64 and len(r["audit_root_two"]) == 64, (label, r)
    assert r["audit_root_changed"] is True, (label, r)
    assert r["backup_ok"] is True, (label, r)
    assert r["backup_kv_value"] == "paid" and r["backup_doc_count"] == 8, (label, r)
    assert r["backup_queue_pending"] == 4, (label, r)
    assert r["backup_verify"].get("intact") is True and r["backup_verify"].get("nodes") == 2, (label, r)
    assert r["backup_root_matches"] is True, (label, r)
    assert r["export_ok"] is True, (label, r)
    assert r["import_ok"] is True, (label, r)
    assert r["import_records"] == r["export_lines"], (label, r)
    assert r["import_kv_value"] == "paid" and r["import_doc_count"] == 8, (label, r)
    assert r["import_queue_pending"] == 4, (label, r)
    assert r["import_verify"].get("intact") is True, (label, r)
    b = r["bench"]
    assert b["ops"] == 25 and b["reads_ok"] == 25, (label, r)
    assert b["put_seconds"] > 0 and b["get_seconds"] > 0, (label, r)
    print(
        "METRIC run=%s sdk=%s docs=%d acked=%d nacked=%s requeued=%s "
        "queue_pending=%d peek=%s paid=%d pending=%d kv=%s missing_typed=%s "
        "history=%d audit_nodes=%d->%d root_changed=%s "
        "backup_bytes=%s backup_files=%s backup_root_matches=%s "
        "export_bytes=%s export_lines=%d import_records=%d import_audit_nodes=%d "
        "bench_ops=%d put_seconds=%s get_seconds=%s put_ms_each=%s "
        "get_ms_each=%s put_per_second=%s get_per_second=%s"
        % (
            label, r["sdk_version"], r["doc_count"], r["queue_acked"],
            r["queue_nacked_body"], str(r["queue_nack_requeued"]).lower(),
            r["queue_pending"], r["queue_peek"], r["paid_docs"],
            r["pending_docs"], r["kv_value"], str(r["missing_key_typed_error"]).lower(),
            r["audit_history_count"], v1.get("nodes"), v2.get("nodes"),
            str(r["audit_root_changed"]).lower(), r["backup_bytes"],
            r["backup_files"], str(r["backup_root_matches"]).lower(),
            r["export_bytes"], r["export_lines"], r["import_records"],
            r["import_verify"].get("nodes"), b["ops"], b["put_seconds"],
            b["get_seconds"], b["put_ms_each"], b["get_ms_each"],
            b["put_per_second"], b["get_per_second"],
        )
    )
    print(
        "METRIC run=%s audit_root_one=%s audit_root_two=%s import_audit_root=%s"
        % (label, r["audit_root_one"], r["audit_root_two"],
           json.dumps(r["import_verify"]))
    )
PY

echo "== 6. Verify the cached engine downloaded by the SDK resolver =="
rel="b4n1/b4n1-db/$DB_VER/linux-amd64/b4n1-db-linux-amd64"
if [ -f "$CACHE/$rel" ]; then
    echo "METRIC resolver_cache=db bytes=$(stat -c%s "$CACHE/$rel") present=yes"
else
    echo "METRIC resolver_cache=db present=no"
    exit 1
fi
echo "ALL_CHECKS_PASSED"
