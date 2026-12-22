# Order Ledger — b4n1-db example

Keep orders, a fulfilment queue and a tamper-evident audit trail in one local
database. No server, no external database.

The example uses the published Python SDK (`b4n1-db==0.2.2`). On first use the
SDK downloads the precompiled engine for the platform from the versioned GitHub
release, checks its SHA-256 against `SHA256SUMS`, and caches it.

## What it does

1. Creates 8 orders in the `orders` document collection and pushes one
   fulfilment job per order into the `fulfil` queue.
2. A worker acks 4 jobs, pops the 5th and nacks it: the job is requeued at the
   front of the queue.
3. Marks one order as `paid` and queries paid and pending orders by field.
4. Writes `order:order-00` in the KV engine, reads it back, and confirms that a
   missing key fails with `urn:b4n1:error:b4n1-db:runtime`.
5. Reads the audit history of the key (`put`), verifies the chain intact with
   one node, then writes a second key: the chain is still intact with two
   nodes and the Merkle root has changed.
6. Backs up the database, opens the copy and confirms the same documents,
   queue, KV value and Merkle root.
7. Exports to JSON Lines and imports into a fresh database: documents, queue
   and KV value match. The import records its own audit nodes, so its root is
   not the backup root (the backup is the exact copy).
8. Benchmarks 25 KV writes and 25 KV reads through the SDK and reports the
   average milliseconds per call and operations per second.

## Run

```bash
python3 -m venv .venv
. .venv/bin/activate
pip install b4n1-db==0.2.2
python order_ledger.py
```

The summary is JSON on stdout. Exit code 0 means every check matched.

## Live verification

```bash
bash verify.sh
```

`verify.sh` installs the SDK from PyPI in a clean venv, downloads the
`b4n1-db-linux-amd64` release asset and checks `SHA256SUMS`, runs the example
twice (cold cache, then warm cache), and asserts every measured result. It
prints the exact numbers and ends with `ALL_CHECKS_PASSED`.

## Notes

- Each SDK call starts the precompiled engine process once for that call. The
  benchmark numbers include that process cost; they measure the SDK path, not
  an in-process loop.
- The analytical SQL engine is an optional component and is not used here.
- `transfer.backup` copies the whole database directory (data, queue and
  Merkle log). `transfer.export` writes the key/value records as JSON Lines;
  `transfer.import` writes each record into the new store and audits each
  write.
