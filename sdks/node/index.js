/**
 * b4n1-db SDK for Node.js — thin wrapper over the `b4n1-db` binary (§9/§10m).
 *
 * The heavy lifting lives in the Rust binary; this module only shells out to
 * it, so consumers never need a Rust toolchain.
 */

"use strict";

const { execFileSync } = require("node:child_process");
const fs = require("node:fs");
const path = require("node:path");

const { attachEngines } = require("./engines");

const SDK_VERSION = "0.2.0";

const PLATFORM_BINARIES = {
  "linux-x64": "b4n1-db-linux-amd64",
  "linux-arm64": "b4n1-db-linux-arm64",
  "darwin-x64": "b4n1-db-macos-x64",
  "darwin-arm64": "b4n1-db-macos-arm64",
  "win32-x64": "b4n1-db-windows-amd64.exe",
};

function bundledBinary() {
  const name = PLATFORM_BINARIES[`${process.platform}-${process.arch}`];
  if (!name) return null;
  const candidate = path.join(__dirname, "bin", name);
  return fs.existsSync(candidate) ? candidate : null;
}

function findBinary() {
  // El paquete es el SDK, no el motor: sale de B4N1_DB_BIN (puerta offline) o
  // del asset del release, verificado por SHA-256. Sin bin/ empotrado y sin
  // adivinar por PATH. La resolucion es sincrona, asi que la descarga corre en
  // un hijo que ejecuta el resolver y devuelve la ruta.
  const resolver = path.join(__dirname, 'lib', 'resolver.js');
  const { execFileSync } = require('node:child_process');
  const script =
    `require(${JSON.stringify(resolver)}).resolve()` +
    `.then((p) => process.stdout.write(p))` +
    `.catch((e) => { process.stderr.write(String(e.message || e)); process.exit(1); });`;
  try {
    return execFileSync(process.execPath, ['-e', script], { encoding: 'utf8' }).trim();
  } catch (e) {
    throw new Error(String((e.stderr || e.message || e)).trim());
  }
}

/**
 * Prepara la ruta del store para el motor nuevo.
 *
 * - Un DIRECTORIO es un store sled antiguo: se migra UNA vez con el sidecar
 *   `b4n1-db migrate`, dejando ANTES un backup intacto. Si tras migrar sigue
 *   siendo un directorio se falla loud: nunca se abre el motor nuevo sobre
 *   datos viejos.
 * - Un store nuevo (sin extension) nace con la extension default `.BDB`.
 */
function prepareStore(dbPath) {
  if (fs.existsSync(dbPath) && fs.statSync(dbPath).isDirectory()) {
    if (fs.existsSync(path.join(dbPath, "store.bdb"))) return dbPath; // redb store
    if (
      fs.existsSync(path.join(dbPath, "conf")) &&
      fs.existsSync(path.join(dbPath, "db"))
    ) {
      throw new Error(
        `legacy sled store ${dbPath}: migrate it with the b4n1-db-migrate sidecar before opening`,
      );
    }
    return dbPath; // fresh directory: the binary creates store.bdb inside
  }
  if (!path.extname(dbPath)) dbPath += ".BDB"; // extension default de stores nuevos
  return dbPath;
}

class DB {
  constructor(dbPath = "./data") {
    this.path = prepareStore(dbPath);
    Object.assign(this, attachEngines(this));
  }

  _run(args, jsonOut = true) {
    const cmd = [findBinary(), "--db", this.path];
    if (jsonOut) cmd.push("--json");
    cmd.push(...args);
    const stdout = execFileSync(cmd[0], cmd.slice(1), {
      encoding: "utf8",
      stdio: ["ignore", "pipe", "pipe"],
    });
    if (jsonOut && stdout.trim()) return JSON.parse(stdout);
    return stdout;
  }

  stats() {
    return this._run(["stats"]);
  }

  /** Alias of `db.kv.put(...)`, kept from 0.1. */
  kvPut(key, value) {
    return this.kv.put(key, value);
  }

  /** Alias of `db.kv.get(...)`, kept from 0.1. */
  kvGet(key) {
    return this.kv.get(key);
  }

  demo() {
    return this._run(["demo"], false);
  }
}

module.exports = { DB, SDK_VERSION };
