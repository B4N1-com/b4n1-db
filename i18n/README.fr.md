<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**La couche de données embarquée souveraine. Une poignée, huit moteurs — Python, Node.js, Ruby, PHP, Java, .NET et Go.**KV, SQL, graphiques, documents, files d'attente, vecteurs et un journal d'audit Merkle-DAG dans un noyau local et sans dépendance. Pas de démon, pas de réseau, pas de base de données externe.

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

> **📖 Manuel complet — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **Statut : bibliothèque + binaire autonome.** Livré une bibliothèque native ET un binaire autonome.
> `b4n1-db` CLI (KV, SQLgraphique, documents, files d'attente, vecteurs, audit, migrations,
> transfert, plus un hors-ligne `demo` et `docs`). Non MCP serveur.

**Langues :** [العربية](README.ar.md) · [Allemand](README.de.md) · [Espagnol](README.es.md) · [English](README.fr.md) · [हिन्दी](README.hi.md) · [italien](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## Table des matières

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## Qu'est-ce que c'est

`b4n1-db` est une couche de données intégrée et multimoteur. Vous ouvrez un répertoire et obtenez
un seul handle qui expose huit moteurs de stockage, tous locaux, tous déterministes,
tous vérifiables :

| Moteur | Ce que ça fait |
|--------|-------------|
| KV | Clé/valeur avec TTL, compteurs atomiques, CAS |
| SQL | Analytique SQL sur le stockage en colonnes |
| Graphique | Graphe de connaissances avec recherche hybride |
| Doc | Collections de documents avec requêtes sur le terrain |
| File d'attente | Files d'attente FIFO avec ack/nack |
| Vecteur | Indice vectoriel de similarité cosinus |
| Audit | Journal d'audit Merkle-DAG avec voyage dans le temps |
| Migration | Registre de migration de schéma |

Pas de démon. Pas de réseau. Pas de base de données externe. Ouvrez simplement un chemin et utilisez-le.

## Installer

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

### Binaire (CLI)
Télécharger à partir de la [page des versions](https://github.com/B4N1-com/b4n1-db/releases)
ou construire à partir des sources.

## Démarrage rapide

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

## Sous-systèmes

Chaque sous-système est une sous-commande du `b4n1-db` binaire:

| Verbe | Description |
|------|-------------|
| `kv` | Magasin de clés/valeurs : mettre, obtenir, supprimer, analyser, TTL |
| `sql` | Analytique SQL moteur |
| `graph` | Graphe de connaissances et recherche hybride |
| `doc` | Collections de documents |
| `queue` | Files d'attente FIFO avec ack/nack |
| `vector` | Index vectoriel avec similarité cosinus |
| `audit` | Journal d'audit Merkle-DAG |
| `migration` | Registre de migration de schéma |
| `transfer` | Sauvegarde, restauration et JSON transfert |
| `stats` | Statistiques de la base de données |
| `demo` | Démonstration hors ligne en 1 clic |
| `docs` | Documentation intégrée |

## SDK

Le `sdks/` Le répertoire contient des wrappers fins pour 7 langues. Chaque SDK résout
le moteur dans cet ordre :

1. `B4N1_DB_BIN` env var (remplacement explicite)
2. Binaire mis en cache ou téléchargé depuis le GitHub libération à la première utilisation (vérifié
   contre `SHA256SUMS`)
3. `PATH` (installation à l'échelle du système)

| SDK | Annuaire | Emballer |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go modules |
| Java | `sdks/java/` | Maven Central: `com.b4n1:b4n1-db:0.1.6` (0.2.3 en attente là-bas) |

## Licence

Licence de source commerciale 1.1 (BUSL-1.1). Voir [LICENCE](../LICENSE) et [EULA.SMS](../EULA.txt).

---

*Une partie du [B4N1 écosystème](https://b4n1.com).*

