# b4n1-db

[![License](https://img.shields.io/badge/license-BUSL--1.1-blue.svg)](LICENSE)
[![PyPI](https://img.shields.io/pypi/v/b4n1-db.svg)](https://pypi.org/project/b4n1-db/)
[![PyPI downloads](https://img.shields.io/pypi/dm/b4n1-db.svg)](https://pypi.org/project/b4n1-db/)
[![Pepy downloads](https://img.shields.io/pepy/dt/b4n1-db.svg)](https://pepy.tech/project/b4n1-db)
[![npm](https://img.shields.io/npm/v/b4n1-db.svg)](https://www.npmjs.com/package/b4n1-db)
[![npm downloads](https://img.shields.io/npm/dm/b4n1-db.svg)](https://www.npmjs.com/package/b4n1-db)
[![NuGet](https://img.shields.io/nuget/v/B4n1.Db.svg)](https://www.nuget.org/packages/B4n1.Db)
[![NuGet downloads](https://img.shields.io/nuget/dt/B4n1.Db.svg)](https://www.nuget.org/packages/B4n1.Db)
[![RubyGems](https://img.shields.io/gem/v/b4n1-db.svg)](https://rubygems.org/gems/b4n1-db)
[![Packagist](https://img.shields.io/packagist/v/b4n1/b4n1-db.svg)](https://packagist.org/packages/b4n1/b4n1-db)
[![Go Reference](https://pkg.go.dev/badge/github.com/B4N1-com/b4n1-db/sdks/go.svg)](https://pkg.go.dev/github.com/B4N1-com/b4n1-db/sdks/go)


**Soberane eingebettete Datenschicht für das B4N1-Ökosystem.** Ein einziges Handle
(`SovereignDB`) über acht lokale Speicher-Engines — keine Client/Server-Datenbank,
keine Netzwerk-Engine, kein Daemon, keine externen Abhängigkeiten.

> **Status: Bibliothek + eigenständiges Binary.** Liefert eine native Bibliothek UND
> ein eigenständiges `b4n1-db`-CLI (KV, SQL, Graph, Dokumente, Queues, Vektoren,
> Audit, Migrationen, Transfer, plus ein Offline-`demo` und `docs`). Kein
> MCP-Server. Veröffentlichte SDKs: PyPI, npm, NuGet, RubyGems, Packagist und
> Go-Module (siehe `sdks/`).

**Sprachen:** [العربية](README.ar.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## Inhaltsverzeichnis

- [Was es ist](#was-es-ist)
- [Installation](#installation)
- [Schnellstart](#schnellstart)
- [Subsysteme](#subsysteme)
- [SDKs](#sdks)
- [Lizenz](#lizenz)

---

## Was es ist

`b4n1-db` ist eine eingebettete Multi-Engine-Datenschicht. Sie öffnen ein
Verzeichnis und erhalten ein einziges Handle, das acht Speicher-Engines
bereitstellt — alle lokal, alle deterministisch, alle auditierbar.

| Engine | Funktion |
|--------|----------|
| KV | Schlüssel/Wert mit TTL, atomare Zähler, CAS |
| SQL | Analytisches SQL über spaltenorientierter Speicherung |
| Graph | Wissensgraph mit Hybrid-Suche |
| Doc | Dokumentensammlungen mit Feldsuchen |
| Queue | FIFO-Queues mit Ack/Nack |
| Vector | Vektorindex mit Kosinus-Ähnlichkeit |
| Audit | Merkle-DAG-Audit-Log mit Zeitreise |
| Migration | Schema-Migrationsregister |

Kein Daemon. Kein Netzwerk. Keine externe Datenbank.

## Installation

### Python
```bash
pip install b4n1-db
```

### Node.js
```bash
npm install b4n1-db
```

### .NET
```bash
dotnet add package B4n1.Db
```

### Ruby
```bash
gem install b4n1-db
```

### PHP (Composer)
```bash
composer require b4n1/b4n1-db
```

### Go
```bash
go get github.com/B4N1-com/b4n1-db/sdks/go
```

## Schnellstart

```bash
b4n1-db kv put mydb greeting "hello"
b4n1-db kv get mydb greeting
b4n1-db sql query mydb "SELECT * FROM users WHERE age > 25"
b4n1-db demo
b4n1-db docs
b4n1-db --licenses
```

## Subsysteme

| Verb | Beschreibung |
|------|-------------|
| `kv` | Schlüssel/Wert-Speicher: put, get, delete, scan, TTL |
| `sql` | Analytische SQL-Engine |
| `graph` | Wissensgraph und Hybrid-Suche |
| `doc` | Dokumentensammlungen |
| `queue` | FIFO-Queues mit Ack/Nack |
| `vector` | Vektorindex mit Kosinus-Ähnlichkeit |
| `audit` | Merkle-DAG-Audit-Log |
| `migration` | Schema-Migrationsregister |
| `transfer` | Backup, Restore und JSON-Transfer |
| `demo` | Offline-1-Klick-Demo |
| `docs` | Integrierte Dokumentation |

## SDKs

Das Verzeichnis `sdks/` enthält dünne Wrapper für 7 Sprachen. Jedes SDK bettet
das native Binary ein und löst es in dieser Reihenfolge auf: `B4N1_DB_BIN` →
eingebettetes `bin/` → `PATH`.

| SDK | Verzeichnis | Paket |
|-----|-------------|-------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go-Module |
| Java | `sdks/java/` | (Maven ausstehend) |

## Lizenz

Business Source License 1.1 (BUSL-1.1). Siehe [LICENSE](../LICENSE) und [EULA.txt](../EULA.txt).

---

*Teil des [B4N1-Ökosystems](https://b4n1.com).*
