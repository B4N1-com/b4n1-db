"""b4n1-db example 9: queue."""
import subprocess, tempfile
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
d = tempfile.mkdtemp()
subprocess.run([BIN, "--db", d, "queue", "push", "q1", "msg1"], capture_output=True, text=True)
r = subprocess.run([BIN, "--db", d, "queue", "pop", "q1"], capture_output=True, text=True)
print("queue pop:", (r.stdout or r.stderr).strip()[:120])
print("OK")
