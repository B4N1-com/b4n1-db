<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**La capa de datos integrada soberana. Una manija, ocho motores. Python, Node.js, Ruby, PHP, Java, .NET y Go.** kilovoltio, SQL, gráficos, documentos, colas, vectores y un registro de auditoría Merkle-DAG en un núcleo local libre de dependencias. Sin demonio, sin red, sin base de datos externa.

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

> **📖 Manual completo — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **Estado: biblioteca + binario independiente.** Incluye una biblioteca nativa Y una independiente
> `b4n1-db` CLI (KV, SQL, gráfico, documentos, colas, vectores, auditoría, migraciones,
> transferencia, más una conexión fuera de línea `demo` y `docs`). No MCP servidor.

**Idiomas:** [العربية](README.ar.md) · [alemán](README.de.md) · [English](README.es.md) · [francés](README.fr.md) · [हिन्दी](README.hi.md) · [italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Portugués (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## Tabla de contenido

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## que es

`b4n1-db` es una capa de datos integrada y multimotor. Abres un directorio y obtienes
un único identificador que expone ocho motores de almacenamiento, todos locales, todos deterministas,
todo auditable:

| Motor | que hace |
|--------|-------------|
| kV | Clave/valor con TTL, contadores atómicos, CAS |
| SQL | Analítico SQL sobre almacenamiento en columnas |
| Gráfico | Gráfico de conocimiento con búsqueda híbrida |
| Doc | Colecciones de documentos con consultas de campo. |
| Cola | Colas FIFO con ack/nack |
| Vector | Índice de vector de similitud de coseno |
| Auditoría | Registro de auditoría Merkle-DAG con viaje en el tiempo |
| Migración | Registro de migración de esquemas |

Ningún demonio. Sin red. Sin base de datos externa. Simplemente abre un camino y úsalo.

## Instalar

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

### binario (CLI)
Descargar desde la [página de lanzamientos](https://github.com/B4N1-com/b4n1-db/releases)
o construir desde la fuente.

## Inicio rápido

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

## Subsistemas

Cada subsistema es un subcomando del `b4n1-db` binario:

| Verbo | Descripción |
|------|-------------|
| `kv` | Almacén de clave/valor: poner, obtener, eliminar, escanear, TTL |
| `sql` | Analítico SQL motor |
| `graph` | Gráfico de conocimiento y búsqueda híbrida. |
| `doc` | Colecciones de documentos |
| `queue` | Colas FIFO con ack/nack |
| `vector` | Índice vectorial con similitud de coseno |
| `audit` | Registro de auditoría de Merkle-DAG |
| `migration` | Registro de migración de esquemas |
| `transfer` | Copia de seguridad, restauración y JSON transferir |
| `stats` | Estadísticas de la base de datos |
| `demo` | Demostración sin conexión con 1 clic |
| `docs` | Documentación incorporada |

## SDK

El `sdks/` El directorio contiene envoltorios finos para 7 idiomas. Cada SDK resuelve
el motor en este orden:

1. `B4N1_DB_BIN` env var (anulación explícita)
2. Binario almacenado en caché o descárguelo desde GitHub liberación en el primer uso (verificado
   contra `SHA256SUMS`)
3. `PATH` (instalación en todo el sistema)

| SDK | Directorio | Paquete |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go módulos |
| Java | `sdks/java/` | Maven Central: `com.b4n1:b4n1-db:0.1.6` (0.2.3 pendiente ahí) |

## Licencia

Licencia de fuente comercial 1.1 (BUSL-1.1). Ver [LICENCIA](../LICENSE) y [EULA.TXT](../EULA.txt).

---

*Parte del [B4N1 ecosistema](https://b4n1.com).*

