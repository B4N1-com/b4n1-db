"""b4n1-db example 5: stats."""
import subprocess, tempfile
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
d = tempfile.mkdtemp()
subprocess.run([BIN, "--db", d, "kv", "put", "a", "1"], capture_output=True, text=True)
r = subprocess.run([BIN, "--db", d, "stats"], capture_output=True, text=True)
print("stats:", (r.stdout or r.stderr).strip()[:120])
print("OK")
