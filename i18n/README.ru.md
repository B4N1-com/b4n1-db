<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Суверенный уровень встроенных данных. Одна ручка, восемь двигателей — Python, Node.js, Ruby, PHP, Java, .NET и Go.** КВ, SQL, график, документы, очереди, векторы и журнал аудита Merkle-DAG в одном локальном ядре без зависимостей. Ни демона, ни сети, ни внешней базы данных.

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

> **📖 Полное руководство — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **Статус: библиотека + автономный двоичный файл.** Поставляется собственная библиотека И автономный
> `b4n1-db` CLI (КВ, SQL, график, документы, очереди, векторы, аудит, миграции,
>перенос плюс офлайн `demo` и `docs`). Нет MCP сервер.

**Языки:** [العربية](README.ar.md) · [Немецкий](README.de.md) · [Испанский](README.es.md) · [Французский](README.fr.md) · [हिन्दी](README.hi.md) · [итальянский](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Португальский (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## Оглавление

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## Что это такое

`b4n1-db` представляет собой встроенный многоядерный уровень данных. Вы открываете каталог и получаете
один дескриптор, который предоставляет восемь механизмов хранения, все локальные, все детерминированные,
все проверяемые:

| Двигатель | Что он делает |
|--------|-------------|
| КВ | Ключ/значение с TTL, атомарными счетчиками, CAS |
| SQL | Аналитический SQL над столбчатым хранилищем |
| График | График знаний с гибридным поиском |
| Док | Коллекции документов с запросами к полям |
| Очередь | Очереди FIFO с подтверждением/нетом |
| Вектор | Индекс вектора косинус-подобия |
| Аудит | Журнал аудита Merkle-DAG с путешествиями во времени |
| Миграция | Реестр миграции схемы |

Никакого демона. Нет сети. Нет внешней базы данных. Просто откройте путь и используйте его.

## Установить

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

### Двоичный (CLI)
Загрузите со страницы [релизы]](https://github.com/B4N1-com/b4n1-db/releases)
или собрать из исходников.

## Быстрый старт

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

## Подсистемы

Каждая подсистема является подкомандой `b4n1-db` двоичный:

| Глагол | Описание |
|------|-------------|
| `kv` | Хранилище ключей/значений: размещение, получение, удаление, сканирование, TTL |
| `sql` | Аналитический SQL двигатель |
| `graph` | Граф знаний и гибридный поиск |
| `doc` | Коллекции документов |
| `queue` | Очереди FIFO с подтверждением/нетом |
| `vector` | Векторный индекс с косинусоидальным подобием |
| `audit` | Журнал аудита Merkle-DAG |
| `migration` | Реестр миграции схемы |
| `transfer` | Резервное копирование, восстановление и JSON передача |
| `stats` | Статистика базы данных |
| `demo` | Офлайн-демонстрация в 1 клик |
| `docs` | Встроенная документация |

## SDK

 `sdks/` Каталог содержит тонкие обертки для 7 языков. Каждый SDK решает
двигатель в таком порядке:

1. `B4N1_DB_BIN` env var (явное переопределение)
2. Кэшированный двоичный файл или загрузка с  GitHub выпуск при первом использовании (проверено
   против `SHA256SUMS`)
3. `PATH` (общесистемная установка)

| SDK | Каталог | Упаковка |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go модули |
| Java | `sdks/java/` | Maven Центральный: `com.b4n1:b4n1-db:0.1.6` (там ожидается версия 0.2.3) |

## Лицензия

Лицензия на бизнес-источник 1.1 (BUSL-1.1). См. [ЛИЦЕНЗИЯ](../LICENSE) и [EULA.текст](../EULA.txt).

---

*Часть [B4N1 экосистема](https://b4n1.com).*

