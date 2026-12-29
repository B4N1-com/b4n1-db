"""b4n1-db example 4: kv scan."""
import subprocess, tempfile
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
d = tempfile.mkdtemp()
subprocess.run([BIN, "--db", d, "kv", "put", "a", "1"], capture_output=True, text=True)
subprocess.run([BIN, "--db", d, "kv", "put", "b", "2"], capture_output=True, text=True)
r = subprocess.run([BIN, "--db", d, "kv", "scan"], capture_output=True, text=True)
print("scan:", (r.stdout or r.stderr).strip()[:120])
print("OK")
