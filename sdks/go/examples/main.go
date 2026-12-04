// b4n1-db: store, read and delete one key. Runnable, no services, no network.
//
// Run from the module root: `go run ./examples`.
package main

import (
	"fmt"
	"os"
	"path/filepath"

	b4n1db "github.com/B4N1-com/b4n1-db/polyglot/go"
)

func main() {
	root, err := os.MkdirTemp("", "b4n1db-go-")
	if err != nil {
		fail(err)
	}
	defer os.RemoveAll(root)

	db := b4n1db.New(filepath.Join(root, "store"))

	if err := db.Put("greeting", "hello"); err != nil {
		fail(err)
	}

	entry, err := db.Get("greeting")
	if err != nil {
		fail(err)
	}
	if entry.Value != "hello" {
		fail(fmt.Errorf("get returned %q", entry.Value))
	}

	if _, err := db.KV.Delete("greeting"); err != nil {
		fail(err)
	}

	fmt.Println("b4n1-db", b4n1db.Version, "kv round-trip OK")
}

func fail(err error) {
	fmt.Fprintln(os.Stderr, "example failed:", err)
	os.Exit(1)
}
