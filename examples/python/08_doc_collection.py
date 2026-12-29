"""b4n1-db example 8: doc collection."""
import subprocess, tempfile
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
d = tempfile.mkdtemp()
r = subprocess.run([BIN, "--db", d, "doc", "insert", "users", '{"name":"alice"}'], capture_output=True, text=True)
print("doc insert:", (r.stdout or r.stderr).strip()[:120])
print("OK")
