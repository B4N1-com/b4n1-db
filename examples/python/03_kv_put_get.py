"""b4n1-db example 3: kv put/get."""
import subprocess, tempfile, os
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
d = tempfile.mkdtemp()
subprocess.run([BIN, "--db", d, "kv", "put", "key1", "value1"], capture_output=True, text=True)
r = subprocess.run([BIN, "--db", d, "kv", "get", "key1"], capture_output=True, text=True)
print("get:", (r.stdout or r.stderr).strip())
print("OK")
