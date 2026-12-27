<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**A camada de dados incorporada soberana. Uma alça, oito motores — Python, Node.js, Ruby, PHP, Java, .NET e Go.** KV, SQL, gráfico, documentos, filas, vetores e um log de auditoria Merkle-DAG em um núcleo local e livre de dependências. Sem daemon, sem rede, sem banco de dados externo.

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

> **Status: biblioteca + binário independente.** Envia uma biblioteca nativa E uma biblioteca independente
> `b4n1-db` CLI (KV, SQL, gráfico, documentos, filas, vetores, auditoria, migrações,
> transferência, além de um offline `demo` e `docs`). Não MCP servidor.

**Idiomas:** [العربية](README.ar.md) · [Alemão](README.de.md) · [Espanhol](README.es.md) · [Francês](README.fr.md) · [हिन्दी](README.hi.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## Índice

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## O que é isso

`b4n1-db` é uma camada de dados multimecanismo incorporada. Você abre um diretório e obtém
um único identificador que expõe oito mecanismos de armazenamento, todos locais, todos determinísticos,
todos auditáveis:

| Motor | O que isso faz |
|--------|-------------|
| KV | Chave/valor com TTL, contadores atômicos, CAS |
| SQL | Analítico SQL sobre armazenamento colunar |
| Gráfico | Gráfico de conhecimento com pesquisa híbrida |
| Doutor | Coleções de documentos com consultas de campo |
| Fila | Filas FIFO com ack/nack |
| Vetor | Índice vetorial de similaridade de cosseno |
| Auditoria | Registro de auditoria Merkle-DAG com viagem no tempo |
| Migração | Registro de migração de esquema |

Nenhum demônio. Sem rede. Nenhum banco de dados externo. Basta abrir um caminho e usá-lo.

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

### Binário (CLI)
Baixe na [página de lançamentos](https://github.com/B4N1-com/b4n1-db/releases)
ou construir a partir da fonte.

## Início rápido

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

Cada subsistema é um subcomando do `b4n1-db` binário:

| Verbo | Descrição |
|------|-------------|
| `kv` | Armazenamento de chave/valor: colocar, obter, excluir, digitalizar, TTL |
| `sql` | Analítico SQL motor |
| `graph` | Gráfico de conhecimento e pesquisa híbrida |
| `doc` | Coleções de documentos |
| `queue` | Filas FIFO com ack/nack |
| `vector` | Índice vetorial com similaridade de cosseno |
| `audit` | Registro de auditoria Merkle-DAG |
| `migration` | Registro de migração de esquema |
| `transfer` | Backup, restauração e JSON transferir |
| `stats` | Estatísticas de banco de dados |
| `demo` | Demonstração off-line com 1 clique |
| `docs` | Documentação integrada |

## SDKs

O `sdks/` diretório contém wrappers finos para 7 idiomas. Cada SDK resolve
o motor nesta ordem:

1. `B4N1_DB_BIN` env var (substituição explícita)
2. Binário armazenado em cache ou baixe do GitHub liberação no primeiro uso (verificado
   contra `SHA256SUMS`)
3. `PATH` (instalação em todo o sistema)

| SDK | Diretório | Pacote |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go módulos |
| Java | `sdks/java/` | Maven Central: `com.b4n1:b4n1-db:0.1.6` (0.2.3 pendente lá) |

## Licença

Licença de fonte comercial 1.1 (BUSL-1.1). Consulte [LICENÇA](../LICENSE) e [EULA.TXT](../EULA.txt).

---

*Parte do [B4N1 ecossistema](https://b4n1.com).*

