<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Il livello dati incorporato sovrano. Una maniglia, otto motori... Python, Node.js, Ruby, PHP, Java, .NET E Go.**KV, SQL, grafico, documenti, code, vettori e un registro di controllo Merkle-DAG in un core locale privo di dipendenze. Nessun demone, nessuna rete, nessun database esterno.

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

> **📖 Manuale completo — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **Stato: libreria + file binario autonomo.** Fornisce una libreria nativa E una libreria autonoma
> `b4n1-db` CLI (KV, SQLgrafico, documenti, code, vettori, audit, migrazioni,
> trasferimento, più un offline `demo` E `docs`). NO MCP server.

**Lingue:** [العربية](README.ar.md) · [Tedesco](README.de.md) · [Spagnolo](README.es.md) · [Francese](README.fr.md) · [हिन्दी](README.hi.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Portoghese (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## Sommario

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## Di cosa si tratta

`b4n1-db` è un livello dati integrato e multi-motore. Apri una directory e ottieni
un singolo handle che espone otto motori di archiviazione, tutti locali, tutti deterministici,
tutto verificabile:

| Motore | Cosa fa |
|--------|-------------|
| KV | Chiave/valore con TTL, contatori atomici, CAS |
| SQL | Analitico SQL su stoccaggio colonnare |
| Grafico | Grafico della conoscenza con ricerca ibrida |
| Dott | Raccolte di documenti con query sui campi |
| Coda | Code FIFO con ack/nack |
| Vettore | Indice del vettore di similarità coseno |
| Controllo | Registro di controllo Merkle-DAG con viaggio nel tempo |
| Migrazione | Registro di migrazione dello schema |

Nessun demone. Nessuna rete. Nessun database esterno. Basta aprire un percorso e usarlo.

## Installare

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

### Binario (CLI)
Scaricalo dalla [pagina delle versioni](https://github.com/B4N1-com/b4n1-db/releases)
o creare dal sorgente.

## Avvio rapido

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

## Sottosistemi

Ogni sottosistema è un sottocomando di `b4n1-db` binario:

| Verbo | Descrizione |
|------|-------------|
| `kv` | Archivio chiave/valore: put, get, delete, scan, TTL |
| `sql` | Analitico SQL motore |
| `graph` | Grafico della conoscenza e ricerca ibrida |
| `doc` | Raccolte di documenti |
| `queue` | Code FIFO con ack/nack |
| `vector` | Indice vettoriale con somiglianza del coseno |
| `audit` | Registro di controllo Merkle-DAG |
| `migration` | Registro di migrazione dello schema |
| `transfer` | Backup, ripristino e JSON trasferire |
| `stats` | Statistiche del database |
| `demo` | Dimostrazione offline con 1 clic |
| `docs` | Documentazione integrata |

## SDK

IL `sdks/` la directory contiene wrapper sottili per 7 lingue. Ogni SDK risolve
il motore in questo ordine:

1. `B4N1_DB_BIN` env var (override esplicito)
2. Binario memorizzato nella cache o scaricato da GitHub rilascio al primo utilizzo (verificato
   contro `SHA256SUMS`)
3. `PATH` (installazione a livello di sistema)

| SDK | Direttorio | Pacchetto |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go moduli |
| Java | `sdks/java/` | Maven Centrale: `com.b4n1:b4n1-db:0.1.6` (0.2.3 in sospeso lì) |

## Licenza

Licenza Business Source 1.1 (BUSL-1.1). Vedi [LICENZA](../LICENSE) E [EULA.TXT](../EULA.txt).

---

*Parte del [B4N1 ecosistema](https://b4n1.com).*

