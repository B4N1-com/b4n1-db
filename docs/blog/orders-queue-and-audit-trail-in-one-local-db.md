---
title: "KV, SQL and a Tamper-Evident Audit Trail in One Local Database — b4n1-db"
slug: orders-queue-and-audit-trail-in-one-local-db
summary: "b4n1-db gives one local directory and eight engines: KV, SQL, graph, documents, queues, vectors, a Merkle-DAG audit log and migrations. A real run installed the Python SDK (pip install b4n1-db 0.2.2), verified the binary from the release, ran sql install, wrote a KV key, read it back, ran SQL over a table and confirmed the audit chain with 2 intact nodes at exit code 0."
language: en
author: b4n1
status: published
date_posted: 2026-12-22
tags: [b4n1-db, embedded-database, sql, key-value, audit, python]
---

# KV, SQL and a Tamper-Evident Audit Trail in One Local Database

A small app usually ends up with three things: a database file for its data, a separate service for its job queue, and another store for its audit trail. `b4n1-db` puts them behind one handle: open a directory, and you get key/value, SQL, documents, queues, vectors, graph, an audit log and migrations.

```bash
pip install b4n1-db
```

No daemon, no network, no external service. The Python package is a thin client over the `b4n1-db` engine; the first time it runs, it downloads the precompiled engine for your platform from the release, checks its SHA-256 and caches it. `B4N1_DB_BIN` points the client at a local copy if you keep one.

## The one-click demo first

The engine binary carries a demo that walks its capabilities over a throwaway directory, then exits without touching your data.

```bash
base="https://github.com/B4N1-com/b4n1-db/releases/download/v0.2.2"
curl -fsSL "$base/b4n1-db-linux-amd64" -o b4n1-db-linux-amd64
curl -fsSL "$base/SHA256SUMS" -o SHA256SUMS
grep '  b4n1-db-linux-amd64$' SHA256SUMS > SHA256SUMS.asset
sha256sum -c SHA256SUMS.asset
chmod +x b4n1-db-linux-amd64
./b4n1-db-linux-amd64 demo
```

Real output on the test machine:

```text
b4n1-db-linux-amd64: OK
-> database: <temp dir>/b4n1-db-demo
OK 1/6 key/value — put, then read back
OK    get -> Some([104, 101, 108, 108, 111])
OK 2/6 TTL — a key that expires on its own
OK    ttl -> Some(3600)s remaining
OK 3/6 audit — every write is a node in the Merkle DAG
OK    verify_integrity -> 24 nodes intact
OK    root_hash -> 56e2c6343afe1eb40fbec0c9f4742c387c53308a7a128536eeacf58a54f5f46a
OK 4/6 graph — a node, a relation, a hybrid search
OK    search -> 5 hit(s)
OK 5/6 queue — push, then pop
OK 6/6 stats
{
  "current_version": 0,
  "kv_entries": 50,
  "merkle_nodes": 24,
  "path": "<temp dir>/b4n1-db-demo"
}
OK demo complete — nothing was written to your database
```

Exit code 0, no network outside the release download, no account.

## Use case: exactly these commands

Copy and paste this whole block into an empty directory. It verifies the engine binary, creates a clean Python environment, installs the client, fetches the analytical SQL module once, runs KV and SQL from the shell, then opens the same database from Python and checks the audit chain.

```bash
set -e
base="https://github.com/B4N1-com/b4n1-db/releases/download/v0.2.2"
curl -fsSL "$base/b4n1-db-linux-amd64" -o b4n1-db-linux-amd64
curl -fsSL "$base/SHA256SUMS" -o SHA256SUMS
grep '  b4n1-db-linux-amd64$' SHA256SUMS > SHA256SUMS.asset
sha256sum -c SHA256SUMS.asset
chmod +x b4n1-db-linux-amd64

python3 -m venv .venv
. .venv/bin/activate
pip install -q b4n1-db

./b4n1-db-linux-amd64 sql install

export B4N1_DB_BIN="$PWD/b4n1-db-linux-amd64"

./b4n1-db-linux-amd64 --db ./data kv put greeting hello
./b4n1-db-linux-amd64 --db ./data kv get greeting --json
./b4n1-db-linux-amd64 --db ./data sql execute "CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT, age INTEGER)"
./b4n1-db-linux-amd64 --db ./data sql execute "INSERT INTO users (name, age) VALUES ('ada', 36)"
./b4n1-db-linux-amd64 --db ./data sql execute "INSERT INTO users (name, age) VALUES ('linus', 24)"
./b4n1-db-linux-amd64 --db ./data sql query "SELECT name, age FROM users WHERE age > 25" --json

cat > app.py <<'PY'
from b4n1db import DB

db = DB("./data")
db.kv.put("order:1001", "paid")
print("kv get:", db.kv.get("order:1001"))
print("sql query:", db.sql.query("SELECT name, age FROM users WHERE age > 25"))
print("audit verify:", db.audit.verify())
PY

python app.py
```

Real output of that block on the test machine (exit code 0; the cache path is shortened):

```text
b4n1-db-linux-amd64: OK
OK SQL jewel ready for linux-amd64 (v0.2.2): <cache>/b4n1/jewels/sql/0.2.2/linux-amd64/b4n1-sql-jewel-linux-amd64
OK put greeting (5 bytes)
{
  "key": "greeting",
  "value": "hello"
}
OK executed: 0 row(s) affected
OK executed: 0 row(s) affected
OK executed: 0 row(s) affected
{
  "columns": [
    "name",
    "age"
  ],
  "rows": [
    {
      "age": 36,
      "name": "ada"
    }
  ]
}
kv get: {'key': 'order:1001', 'value': 'paid'}
sql query: {'columns': ['name', 'age'], 'rows': [{'age': 36, 'name': 'ada'}]}
audit verify: {'intact': True, 'nodes': 2, 'ok': True}
```

What happened, line by line: `sha256sum -c` confirmed the binary; `sql install` fetched the analytical SQL module for the platform once; `kv put` stored 5 bytes and `kv get --json` returned `hello`; three SQL statements created the table and inserted two users; `sql query --json` filtered by age and returned only `ada`; then the Python client opened the **same** directory, added one more key, ran the same SQL query and got the same row; `audit.verify()` confirmed the Merkle chain with `nodes: 2`, `intact: true`. The two Python writes (KV put and the create/insert statements) each left a node in the audit chain.

## Why it is better

- **Eight engines, one handle.** KV (TTL, counters, compare-and-set), SQL (analytical, columnar), graph (hybrid search), documents (field queries), queues (FIFO with ack/nack), vectors (cosine similarity), audit (Merkle-DAG with time travel) and migrations — same directory, same binary.
- **Truly embedded.** One directory is the database. Backups, exports and copies are ordinary files. No daemon, no port, no separate service.
- **Auditable by construction.** Every write adds a node to a Merkle chain; `audit verify` recomputes the hashes and fails at the first mismatch, and `audit root-hash` gives a single value that changes with every write.
- **Errors are typed.** A read of a missing key raises a typed error (`urn:b4n1:error:b4n1-db:runtime`) instead of returning `None`; a missing SQL module fails with `urn:b4n1:error:b4n1-db:jewel-missing` and names the exact command (`sql install`) that fixes it.
- **One SDK shape across seven languages.** Python, Node.js, Ruby, PHP, .NET, Java and Go wrappers drive the same engine and the same directory.
- **The queue survives a crash.** A popped message stays delivered-but-unacknowledged until `ack`, so a nack or a restart hands it back.

## How to check it yourself

1. Copy the `set -e` block from [Use case](#use-case-exactly-these-commands) into an empty directory; it must print `b4n1-db-linux-amd64: OK` and exit 0.
2. Check the KV answer: `{"key": "greeting", "value": "hello"}`.
3. Check the SQL answer: one row, `ada`, age `36` — `linus` (24) is filtered out by `age > 25`.
4. Check the Python lines: `kv get: {'key': 'order:1001', 'value': 'paid'}`, the same SQL row, and `audit verify: {'intact': True, 'nodes': 2, 'ok': True}`.
5. Optional: run the full order-ledger example (`examples/order-ledger` in the repository) — it adds a document collection, a fulfilment queue with ack/nack, backups, exports and the Merkle verification end to end.

Useful extras: `./b4n1-db-linux-amd64 docs --list` prints the offline manual, `--json` gives pure JSON on stdout, and `--db <path>` chooses the directory (default `./data`, or `B4N1_DB_PATH`).

The full manual is at [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/).

## License

Business Source License 1.1 (BUSL-1.1) plus an EULA for the engine binary. Free for development, evaluation, personal projects and organizations under USD 100K annual revenue; terms at [b4n1.com/licensing](https://b4n1.com/licensing).
