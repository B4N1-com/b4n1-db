# Examples — b4n1-db

Runnable examples that use the published Python SDK and the precompiled
engine. Every example runs offline after the first engine download and ships a
live verification script.

## Order Ledger

[`order-ledger/`](order-ledger/) keeps orders, a fulfilment queue and a
tamper-evident audit trail in one local database: acks and nacks, field
queries, KV, an intact Merkle log, backup and JSON Lines export/import, plus a
KV benchmark.

```bash
cd order-ledger
pip install b4n1-db==0.2.2
python order_ledger.py
bash verify.sh
```

See [`order-ledger/README.md`](order-ledger/README.md) for the full commands.
