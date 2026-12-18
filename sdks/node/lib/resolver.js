/**
 * resolver.js — de donde sale el motor cuando el paquete NO lo lleva dentro.
 *
 * El paquete publicado es el SDK: el motor viaja como asset del release
 * `v<version>` del crate, se verifica por SHA-256 contra el SHA256SUMS del
 * MISMO tag y se cachea. Un `npm install` nunca depende de la red; el motor se
 * resuelve al primer uso.
 *
 * Contrato: B4N1_DB_BIN gana SIEMPRE (puerta offline), luego cache verificado,
 * y solo entonces descarga. Errores tipados por prefijo: db-unsupported-platform,
 * db-download-failed, db-checksum-mismatch, db-binary-not-found.
 */
'use strict';

const crypto = require('node:crypto');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');

const CRATE = 'b4n1-db';
const ASSET_PREFIX = 'b4n1-db';
const BIN_ENV = 'B4N1_DB_BIN';
const CACHE_ENV = 'B4N1_DB_CACHE_DIR';
const BASE_ENV = 'B4N1_DB_RELEASE_BASE_URL';
const DEFAULT_BASE = 'https://github.com/B4N1-com/b4n1-db/releases/download';
const PUBLISHED = [
  'linux-amd64', 'linux-arm64', 'linux-ia32',
  'macos-x64', 'macos-arm64',
  'windows-amd64', 'windows-ia32',
];

class ResolveError extends Error {
  constructor(code, message) {
    super(`${code}: ${message}`);
    this.code = code;
  }
}

function version() {
  return process.env.B4N1_DB_VERSION || require('../package.json').version;
}

function platformKey() {
  const arch = { x64: 'amd64', arm64: 'arm64', ia32: 'ia32' }[process.arch];
  const plat = { linux: 'linux', darwin: 'macos', win32: 'windows' }[process.platform];
  if (!arch || !plat) return null;
  const key = `${plat}-${arch}`;
  return PUBLISHED.includes(key) ? key : null;
}

function assetName(plat) {
  return plat.startsWith('windows-') ? `${ASSET_PREFIX}-${plat}.exe` : `${ASSET_PREFIX}-${plat}`;
}

function cacheRoot() {
  const override = (process.env[CACHE_ENV] || '').trim();
  if (override) return override;
  const base = process.env.XDG_CACHE_HOME || path.join(os.homedir(), '.cache');
  return path.join(base, 'b4n1', CRATE, version());
}

function sha256(file) {
  return crypto.createHash('sha256').update(fs.readFileSync(file)).digest('hex');
}

function readSums(text, asset) {
  for (const line of text.split(/\r?\n/)) {
    const m = /^([a-f0-9]{64})\s+\*?(.+)$/.exec(line.trim());
    if (m && path.basename(m[2]) === asset) return m[1];
  }
  return null;
}

async function download(url, dest) {
  const res = await fetch(url, { redirect: 'follow' });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  fs.writeFileSync(dest, Buffer.from(await res.arrayBuffer()));
}

/** Ruta del motor, bajandolo y verificandolo si hace falta. */
async function resolve() {
  const explicit = (process.env[BIN_ENV] || '').trim();
  if (explicit) {
    if (!fs.existsSync(explicit)) {
      throw new ResolveError(
        'db-binary-not-found',
        `${BIN_ENV}=${explicit} no existe (la variable es la puerta offline)`,
      );
    }
    return explicit;
  }

  const plat = platformKey();
  if (!plat) {
    throw new ResolveError(
      'db-unsupported-platform',
      `${process.platform}/${process.arch} fuera de la matriz (${PUBLISHED.join(' ')})`,
    );
  }

  const asset = assetName(plat);
  const dir = path.join(cacheRoot(), plat);
  const file = path.join(dir, asset);
  const sums = path.join(dir, 'SHA256SUMS');
  const base = (process.env[BASE_ENV] || DEFAULT_BASE).replace(/\/$/, '');
  const v = version();

  if (fs.existsSync(file) && fs.existsSync(sums)) {
    const want = readSums(fs.readFileSync(sums, 'utf8'), asset);
    if (want && want === sha256(file)) return file; // cache fiel: sin red
  }

  fs.mkdirSync(dir, { recursive: true });
  try {
    await download(`${base}/v${v}/${asset}`, file);
    await download(`${base}/v${v}/SHA256SUMS`, sums);
  } catch (e) {
    throw new ResolveError(
      'db-download-failed',
      `no se pudo descargar ${asset} desde ${base}/v${v} (${e.message}). ` +
        `pon ${asset} y SHA256SUMS en ${dir} o define ${BIN_ENV}`,
    );
  }

  const want = readSums(fs.readFileSync(sums, 'utf8'), asset);
  const got = sha256(file);
  if (!want || want !== got) {
    try { fs.unlinkSync(file); } catch { /* el error que importa es el de abajo */ }
    throw new ResolveError(
      'db-checksum-mismatch',
      `${asset} esperado ${want || '<sin linea>'} y recibido ${got}; NO se ejecuta`,
    );
  }
  fs.chmodSync(file, 0o755);
  return file;
}

module.exports = { resolve, platformKey, assetName, cacheRoot, version, ResolveError, BIN_ENV };
