using System;
using System.Diagnostics;
using System.IO;
using B4n1.Db.Engines;

namespace B4n1.Db
{
    /// <summary>
    /// Thin C# wrapper over the <c>b4n1-db</c> standalone binary. All storage,
    /// SQL, graph, vector and audit logic lives in the binary; this class only
    /// invokes it. JSON is returned as text so the wrapper stays dependency-free.
    /// </summary>
    public sealed class Database
    {
        public const string Version = "0.2.1";

        private const int TimeoutMs = 60000;

        private readonly string _path;

        public Database(string path = "./data")
        {
            _path = PrepareStore(path);
            Kv = new KvEngine(this);
            Sql = new SqlEngine(this);
            Graph = new GraphEngine(this);
            Doc = new DocEngine(this);
            Queue = new QueueEngine(this);
            Vector = new VectorEngine(this);
            Audit = new AuditEngine(this);
            Migration = new MigrationEngine(this);
            Transfer = new TransferEngine(this);
        }

        /// <summary>Key-value engine.</summary>
        public KvEngine Kv { get; }

        /// <summary>Analytical SQL engine.</summary>
        public SqlEngine Sql { get; }

        /// <summary>Knowledge graph engine.</summary>
        public GraphEngine Graph { get; }

        /// <summary>Document collections.</summary>
        public DocEngine Doc { get; }

        /// <summary>FIFO queues with ack/nack.</summary>
        public QueueEngine Queue { get; }

        /// <summary>Vector index with cosine similarity.</summary>
        public VectorEngine Vector { get; }

        /// <summary>Merkle-DAG audit log.</summary>
        public AuditEngine Audit { get; }

        /// <summary>Schema migration registry.</summary>
        public MigrationEngine Migration { get; }

        /// <summary>Backup, restore and JSON transfer.</summary>
        public TransferEngine Transfer { get; }

        /// <summary>
        /// Runs a verb with <c>--json</c> and returns its answer as text. The
        /// engine groups call this; consumers never need to.
        /// </summary>
        public string Invoke(params string[] args) => Run(true, args);

        /// <summary>
        /// Platform → file name inside the package's <c>native/</c> dir. Must
        /// match the names scripts/bundle-sdk-binaries.sh writes (one list,
        /// four readers).
        /// </summary>
        private static readonly (string Rid, string File)[] Bundled =
        {
            ("linux-x64", "b4n1-db-linux-amd64"),
            ("linux-arm64", "b4n1-db-linux-arm64"),
            ("osx-x64", "b4n1-db-macos-x64"),
            ("osx-arm64", "b4n1-db-macos-arm64"),
            ("win-x64", "b4n1-db-windows-amd64.exe"),
        };

        /// <summary>Runtime identifier of the current process.</summary>
        private static string CurrentRid()
        {
            var arch = System.Runtime.InteropServices.RuntimeInformation.OSArchitecture
                == System.Runtime.InteropServices.Architecture.Arm64 ? "arm64" : "x64";
            if (System.Runtime.InteropServices.RuntimeInformation.IsOSPlatform(
                    System.Runtime.InteropServices.OSPlatform.Windows))
            {
                return "win-" + arch;
            }

            if (System.Runtime.InteropServices.RuntimeInformation.IsOSPlatform(
                    System.Runtime.InteropServices.OSPlatform.OSX))
            {
                return "osx-" + arch;
            }

            return "linux-" + arch;
        }

        /// <summary>Path to the binary shipped with the package, or null.</summary>
        private static string? BundledBinary()
        {
            var rid = CurrentRid();
            foreach (var entry in Bundled)
            {
                if (entry.Rid != rid)
                {
                    continue;
                }

                var candidate = Path.Combine(AppContext.BaseDirectory, "native", entry.File);
                return File.Exists(candidate) ? candidate : null;
            }

            return null;
        }

        /// <summary>
        /// Ruta del motor: B4N1_DB_BIN o el asset del release, verificado y
        /// cacheado. Sin bin/ empotrado ni adivinar por PATH.
        /// </summary>
        public static string Binary()
        {
            return B4n1.Db.Resolver.Resolve();
        }

        /// <summary>Database counters as JSON.</summary>
        public string Stats() => Run(true, "stats");

        /// <summary>Writes a key/value pair (alias of <c>Kv.Put</c>).</summary>
        public void Put(string key, string value) => Kv.Put(key, value);

        /// <summary>Reads a key (alias of <c>Kv.Get</c>).</summary>
        public string Get(string key) => Kv.Get(key);

        /// <summary>Runs the offline one-click demonstration and returns its transcript.</summary>
        public string Demo() => Run(false, "demo");

        /// <summary>
        /// Prepara la ruta del store para el motor nuevo.
        ///
        /// Un DIRECTORIO es un store sled antiguo: se migra UNA vez con el
        /// sidecar <c>b4n1-db migrate</c>, dejando ANTES un backup intacto. Si
        /// tras migrar sigue siendo un directorio se falla loud: nunca se abre
        /// el motor nuevo sobre datos viejos. Un store nuevo (sin extension)
        /// nace con <c>.BDB</c>.
        /// </summary>
        public static string PrepareStore(string path)
        {
            var basePath = path.TrimEnd('/');
            if (Directory.Exists(path))
            {
                if (File.Exists(Path.Combine(basePath, "store.bdb")))
                {
                    return path; // redb store directory: use it as-is
                }

                if (File.Exists(Path.Combine(basePath, "conf")) &&
                    File.Exists(Path.Combine(basePath, "db")))
                {
                    throw new InvalidOperationException(
                        "legacy sled store " + path +
                        ": migrate it with the b4n1-db-migrate sidecar before opening");
                }

                return path; // fresh directory: the binary creates store.bdb inside
            }

            if (string.IsNullOrEmpty(Path.GetExtension(path)))
            {
                path += ".BDB"; // extension default de stores nuevos
            }

            return path;
        }

        private static void CopyTree(string from, string to)
        {
            Directory.CreateDirectory(to);
            foreach (var file in Directory.GetFiles(from))
            {
                File.Copy(file, Path.Combine(to, Path.GetFileName(file)), overwrite: true);
            }

            foreach (var sub in Directory.GetDirectories(from))
            {
                CopyTree(sub, Path.Combine(to, Path.GetFileName(sub)));
            }
        }

        private string Run(bool jsonOut, params string[] args)
        {
            var start = new ProcessStartInfo
            {
                FileName = Binary(),
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                UseShellExecute = false,
            };
            start.ArgumentList.Add("--db");
            start.ArgumentList.Add(_path);
            if (jsonOut)
            {
                start.ArgumentList.Add("--json");
            }

            foreach (var arg in args)
            {
                start.ArgumentList.Add(arg);
            }

            using (var process = Process.Start(start))
            {
                if (process == null)
                {
                    throw new InvalidOperationException("failed to start b4n1-db");
                }

                var stdout = process.StandardOutput.ReadToEnd();
                var stderr = process.StandardError.ReadToEnd();
                if (!process.WaitForExit(TimeoutMs))
                {
                    process.Kill();
                    throw new TimeoutException("b4n1-db timed out after " + TimeoutMs + " ms");
                }

                if (process.ExitCode != 0)
                {
                    throw new InvalidOperationException(
                        string.IsNullOrWhiteSpace(stderr) ? stdout.Trim() : stderr.Trim());
                }

                return stdout;
            }
        }
    }
}
