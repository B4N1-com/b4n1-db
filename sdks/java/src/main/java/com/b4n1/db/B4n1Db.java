package com.b4n1.db;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;

/**
 * Thin Java wrapper over the {@code b4n1-db} standalone binary.
 *
 * <p>All storage, SQL, graph, vector and audit logic lives in the binary; this
 * class only invokes it. JSON is returned as text so the wrapper stays
 * dependency-free: parse it with the JSON library the application already uses.
 */
public final class B4n1Db {

    public static final String VERSION = "0.2.2";

    private static final long TIMEOUT_SECONDS = 60;

    private final String path;

    public B4n1Db() {
        this("./data");
    }

    public B4n1Db(String path) {
        this.path = prepareStore(path);
        this.kv = new Kv(this);
        this.sql = new Sql(this);
        this.graph = new Graph(this);
        this.doc = new Doc(this);
        this.queue = new Queue(this);
        this.vector = new Vector(this);
        this.audit = new Audit(this);
        this.migration = new Migration(this);
        this.transfer = new Transfer(this);
    }

    private final Kv kv;
    private final Sql sql;
    private final Graph graph;
    private final Doc doc;
    private final Queue queue;
    private final Vector vector;
    private final Audit audit;
    private final Migration migration;
    private final Transfer transfer;

    /** Key-value engine. */
    public Kv kv() {
        return kv;
    }

    /** Analytical SQL engine. */
    public Sql sql() {
        return sql;
    }

    /** Knowledge graph engine. */
    public Graph graph() {
        return graph;
    }

    /** Document collections. */
    public Doc doc() {
        return doc;
    }

    /** FIFO queues with ack/nack. */
    public Queue queue() {
        return queue;
    }

    /** Vector index with cosine similarity. */
    public Vector vector() {
        return vector;
    }

    /** Merkle-DAG audit log. */
    public Audit audit() {
        return audit;
    }

    /** Schema migration registry. */
    public Migration migration() {
        return migration;
    }

    /** Backup, restore and JSON transfer. */
    public Transfer transfer() {
        return transfer;
    }

    /**
     * Runs a verb with {@code --json} and returns its answer as text.
     *
     * <p>The engine groups call this; consumers never need to.
     */
    public String invoke(String... args) throws IOException {
        return run(true, args);
    }

    /**
     * Ruta del motor: B4N1_DB_BIN o el asset del release, verificado y cacheado.
     * Sin bin/ empotrado ni adivinar por PATH.
     */
    public static String binary() {
        return Resolver.resolve();
    }

    /** Database counters as JSON. */
    public String stats() throws IOException {
        return run(true, "stats");
    }

    /** Writes a key/value pair (alias of {@code kv().put}). */
    public void put(String key, String value) throws IOException {
        kv.put(key, value);
    }

    /** Reads a key (alias of {@code kv().get}); returns the entry as JSON. */
    public String get(String key) throws IOException {
        return kv.get(key);
    }

    /** Runs the offline one-click demonstration and returns its transcript. */
    public String demo() throws IOException {
        return run(false, "demo");
    }

    /**
     * Prepara la ruta del store para el motor nuevo.
     *
     * <p>Un DIRECTORIO es un store sled antiguo: se migra UNA vez con el
     * sidecar {@code b4n1-db migrate}, dejando ANTES un backup intacto. Si tras
     * migrar sigue siendo un directorio se falla loud: nunca se abre el motor
     * nuevo sobre datos viejos. Un store nuevo (sin extension) nace con
     * {@code .BDB}.
     */
    static String prepareStore(String path) {
        File dir = new File(path);
        String base = path.replaceAll("/+$", "");
        if (dir.isDirectory()) {
            if (new File(base + "/store.bdb").isFile()) {
                return path; // redb store directory: use it as-is
            }
            if (new File(base + "/conf").isFile() && new File(base + "/db").isFile()) {
                throw new IllegalStateException(
                        "legacy sled store " + path
                                + ": migrate it with the b4n1-db-migrate sidecar before opening");
            }
            return path; // fresh directory: the binary creates store.bdb inside
        }
        if (!new File(path).getName().contains(".")) {
            path += ".BDB"; // extension default de stores nuevos
        }
        return path;
    }

    private static void copyTree(java.nio.file.Path from, java.nio.file.Path to) throws IOException {
        try (java.util.stream.Stream<java.nio.file.Path> walk = java.nio.file.Files.walk(from)) {
            for (java.nio.file.Path p : (Iterable<java.nio.file.Path>) walk::iterator) {
                java.nio.file.Path dst = to.resolve(from.relativize(p).toString());
                if (java.nio.file.Files.isDirectory(p)) {
                    java.nio.file.Files.createDirectories(dst);
                } else {
                    java.nio.file.Files.createDirectories(dst.getParent());
                    java.nio.file.Files.copy(p, dst,
                            java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                }
            }
        }
    }

    private String run(boolean jsonOut, String... args) throws IOException {
        List<String> cmd = new ArrayList<>();
        cmd.add(binary());
        cmd.add("--db");
        cmd.add(path);
        if (jsonOut) {
            cmd.add("--json");
        }
        for (String arg : args) {
            cmd.add(arg);
        }

        ProcessBuilder builder = new ProcessBuilder(cmd);
        builder.redirectErrorStream(false);
        Process process = builder.start();
        String stdout = read(process.getInputStream());
        String stderr = read(process.getErrorStream());
        try {
            if (!process.waitFor(TIMEOUT_SECONDS, TimeUnit.SECONDS)) {
                process.destroyForcibly();
                throw new IOException("b4n1-db timed out after " + TIMEOUT_SECONDS + "s");
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("interrupted while waiting for b4n1-db", e);
        }
        if (process.exitValue() != 0) {
            throw new IOException(stderr.isBlank() ? stdout.trim() : stderr.trim());
        }
        return stdout;
    }

    private static String read(InputStream in) throws IOException {
        try (InputStream stream = in) {
            return new String(stream.readAllBytes(), StandardCharsets.UTF_8);
        }
    }
}
