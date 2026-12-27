<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Die souveräne eingebettete Datenschicht. Ein Griff, acht Motoren – Python, Node.js, Ruby, PHP, Java, .NET Und Go.** KV, SQL, Diagramme, Dokumente, Warteschlangen, Vektoren und ein Merkle-DAG-Prüfprotokoll in einem lokalen, abhängigkeitsfreien Kern. Kein Daemon, kein Netzwerk, keine externe Datenbank.

[![License](https://img.shields.io/badge/license-BUSL--1.1-blue.svg)](../LICENSE)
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

> **📖 Vollständiges Handbuch — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **Status: Bibliothek + Standalone-Binärdatei.** Liefert eine native Bibliothek UND eine Standalone-Bibliothek
> `b4n1-db` CLI (KV, SQL, Diagramm, Dokumente, Warteschlangen, Vektoren, Prüfung, Migrationen,
> Übertragung, plus Offline `demo` Und `docs`). NEIN MCP Server.

**Sprachen:** [العربية](README.ar.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Französisch](README.fr.md) · [हिन्दी](README.hi.md) · [Italienisch](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Português (BR)](README.pt-BR.md) · [Russisch](README.ru.md) · [中文](README.zh-CN.md)

---

## Inhaltsverzeichnis

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## Was es ist

`b4n1-db` ist eine eingebettete, mehrmotorige Datenschicht. Sie öffnen ein Verzeichnis und erhalten
ein einziges Handle, das acht Speicher-Engines verfügbar macht, alle lokal, alle deterministisch,
alles prüfbar:

| Motor | Was es bewirkt |
|--------|-------------|
| KV | Schlüssel/Wert mit TTL, Atomzählern, CAS |
| SQL | Analytisch SQL über Säulenspeicher |
| Graph | Wissensgraph mit Hybridsuche |
| Dok | Dokumentensammlungen mit Feldabfragen |
| Warteschlange | FIFO-Warteschlangen mit Bestätigung/Nack |
| Vektor | Cosinus-Ähnlichkeitsvektorindex |
| Prüfung | Merkle-DAG-Audit-Protokoll mit Zeitreise |
| Migration | Schema-Migrationsregistrierung |

Kein Dämon. Kein Netzwerk. Keine externe Datenbank. Öffnen Sie einfach einen Pfad und verwenden Sie ihn.

## Installieren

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

### Binär (CLI)
Laden Sie es von der [Veröffentlichungsseite] herunter](https://github.com/B4N1-com/b4n1-db/releases)
oder aus dem Quellcode erstellen.

## Schnellstart

```bash
# Open a database and put a value
b4n1-db kv put mydb greeting "hello"

# Read it back
b4n1-db kv get mydb greeting

# Run SQL
b4n1-db sql query mydb "SELECT * FROM users WHERE age > 25"

# Offline demo (no network needed)
b4n1-db demo

# Built-in documentation
b4n1-db docs

# License text
b4n1-db --licenses
```

## Subsysteme

Jedes Subsystem ist ein Unterbefehl des `b4n1-db` binär:

| Verb | Beschreibung |
|------|-------------|
| `kv` | Schlüssel-/Wertspeicher: Put, Get, Delete, Scan, TTL |
| `sql` | Analytisch SQL Motor |
| `graph` | Wissensgraph und Hybridsuche |
| `doc` | Dokumentensammlungen |
| `queue` | FIFO-Warteschlangen mit Bestätigung/Nack |
| `vector` | Vektorindex mit Kosinusähnlichkeit |
| `audit` | Merkle-DAG-Überwachungsprotokoll |
| `migration` | Schema-Migrationsregistrierung |
| `transfer` | Sichern, Wiederherstellen und JSON überweisen |
| `stats` | Datenbankstatistiken |
| `demo` | Offline-1-Klick-Demonstration |
| `docs` | Integrierte Dokumentation |

## SDKs

Der `sdks/` Das Verzeichnis enthält Thin Wrapper für 7 Sprachen. Jede SDK löst
den Motor in dieser Reihenfolge:

1. `B4N1_DB_BIN` env var (explizite Überschreibung)
2. Zwischengespeicherte Binärdatei oder Download von GitHub Freigabe bei der ersten Verwendung (überprüft).
   gegen `SHA256SUMS`)
3. `PATH` (systemweite Installation)

| SDK | Verzeichnis | Paket |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go Module |
| Java | `sdks/java/` | Maven Zentral: `com.b4n1:b4n1-db:0.1.6` (0.2.3 dort ausstehend) |

## Lizenz

Business Source-Lizenz 1.1 (BUSL-1.1). Siehe [LIZENZ](../LICENSE) Und [EULA.txt](../EULA.txt).

---

*Teil der [B4N1 Ökosystem](https://b4n1.com).*

