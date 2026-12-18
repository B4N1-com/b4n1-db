// Package b4n1db is a thin Go wrapper over the `b4n1-db` standalone binary.
// All storage, SQL, graph, vector and audit logic lives in the binary; this
// package only invokes it.
package b4n1db

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
)

// Version is the SDK version and tracks the crate version.
const Version = "0.2.0"

// Stats mirrors the JSON emitted by `b4n1-db --json stats`.
type Stats struct {
	CurrentVersion int `json:"current_version"`
	KvEntries      int `json:"kv_entries"`
	MerkleNodes    int `json:"merkle_nodes"`
}

// Entry mirrors the JSON emitted by `b4n1-db --json kv get`.
type Entry struct {
	Key   string `json:"key"`
	Value string `json:"value"`
}

// prepareStore prepara la ruta del store para el motor nuevo.
//
//   - Un DIRECTORIO es un store sled antiguo: se migra UNA vez con el sidecar
//     `b4n1-db migrate`, dejando ANTES un backup intacto. Si tras migrar sigue
//     siendo un directorio se falla loud: nunca se abre el motor nuevo sobre
//     datos viejos.
//   - Un store nuevo (sin extension) nace con la extension default ".BDB".
func prepareStore(path string) string {
	if info, err := os.Stat(path); err == nil && info.IsDir() {
		if _, err := os.Stat(filepath.Join(path, "store.bdb")); err == nil {
			return path // redb store directory: use it as-is
		}
		_, confErr := os.Stat(filepath.Join(path, "conf"))
		_, dbErr := os.Stat(filepath.Join(path, "db"))
		if confErr == nil && dbErr == nil {
			panic("b4n1-db: legacy sled store " + path +
				": migrate it with the b4n1-db-migrate sidecar before opening")
		}
		return path // fresh directory: the binary creates store.bdb inside
	}
	if filepath.Ext(path) == "" {
		path += ".BDB" // extension default de stores nuevos
	}
	return path
}

func copyTree(from, to string) error {
	return filepath.Walk(from, func(p string, info os.FileInfo, err error) error {
		if err != nil {
			return err
		}
		rel, err := filepath.Rel(from, p)
		if err != nil {
			return err
		}
		dst := filepath.Join(to, rel)
		if info.IsDir() {
			return os.MkdirAll(dst, 0o755)
		}
		data, err := os.ReadFile(p)
		if err != nil {
			return err
		}
		return os.WriteFile(dst, data, info.Mode())
	})
}

// DB is a handle to a database directory. Each engine is a field, one per
// module of the binary: db.KV, db.SQL, db.Graph, db.Doc, db.Queue, db.Vector,
// db.Audit, db.Migration, db.Transfer.
type DB struct {
	Path string

	KV        KV
	SQL       SQL
	Graph     Graph
	Doc       Doc
	Queue     Queue
	Vector    Vector
	Audit     Audit
	Migration Migration
	Transfer  Transfer
}

// New opens (creates on demand) the database at path.
func New(path string) *DB {
	if path == "" {
		path = "./data"
	}
	path = prepareStore(path)
	db := &DB{Path: path}
	db.KV = KV{db}
	db.SQL = SQL{db}
	db.Graph = Graph{db}
	db.Doc = Doc{db}
	db.Queue = Queue{db}
	db.Vector = Vector{db}
	db.Audit = Audit{db}
	db.Migration = Migration{db}
	db.Transfer = Transfer{db}
	return db
}

// Binary resolves the engine: B4N1_DB_BIN wins, then the release asset
// verified by SHA-256. No bundled bin/ and no PATH guessing.
func Binary() (string, error) {
	return resolveEngine()
}

func (db *DB) run(jsonOut bool, args ...string) ([]byte, error) {
	bin, err := Binary()
	if err != nil {
		return nil, err
	}
	full := []string{"--db", db.Path}
	if jsonOut {
		full = append(full, "--json")
	}
	full = append(full, args...)
	out, err := exec.Command(bin, full...).Output()
	if err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) && len(exitErr.Stderr) > 0 {
			return nil, fmt.Errorf("%s", string(exitErr.Stderr))
		}
		return nil, err
	}
	return out, nil
}

// Stats returns the database counters.
func (db *DB) Stats() (Stats, error) {
	out, err := db.run(true, "stats")
	if err != nil {
		return Stats{}, err
	}
	var s Stats
	if err := json.Unmarshal(out, &s); err != nil {
		return Stats{}, err
	}
	return s, nil
}

// Put writes a key/value pair.
func (db *DB) Put(key, value string) error {
	_, err := db.run(false, "kv", "put", key, value)
	return err
}

// Get reads a key.
func (db *DB) Get(key string) (Entry, error) {
	out, err := db.run(true, "kv", "get", key)
	if err != nil {
		return Entry{}, err
	}
	var e Entry
	if err := json.Unmarshal(out, &e); err != nil {
		return Entry{}, err
	}
	return e, nil
}

// Demo runs the offline one-click demonstration and returns its transcript.
func (db *DB) Demo() (string, error) {
	out, err := db.run(false, "demo")
	if err != nil {
		return "", err
	}
	return string(out), nil
}
