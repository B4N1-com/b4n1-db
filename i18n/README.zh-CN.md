<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**主权嵌入式数据层。一个手柄，八个引擎 — Python, Node.js, Ruby, PHP, Java, .NET 和 Go.** KV， SQL、图形、文档、队列、向量和 Merkle-DAG 审核日志位于一个本地、无依赖性核心中。没有守护程序，没有网络，没有外部数据库。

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

> **📖 完整手册 — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **状态：库 + 独立二进制文件。** 提供本机库和独立库
> `b4n1-db` CLI （KV， SQL、图表、文档、队列、向量、审计、迁移、
> 传输，加离线 `demo` 和 `docs`）。不 MCP 服务器。

**语言：** [阿拉伯语]](README.ar.md) · [德语](README.de.md) · [西班牙语](README.es.md) · [法语](README.fr.md) · [हिन्दी](README.hi.md) · [意大利语](README.it.md) · [日本语](README.ja.md) · [한국어]](README.ko.md) · [葡萄牙语（巴西）](README.pt-BR.md) · [ 俄罗斯 ]](README.ru.md) · [中文](README.zh-CN.md)

---

## 目录

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## 它是什么

`b4n1-db` 是一个嵌入式多引擎数据层。你打开一个目录并得到
一个公开八个存储引擎的句柄，所有存储引擎都是本地的，都是确定性的，
全部可审核：

| 引擎 | 它的作用 |
|--------|-------------|
| 电压 | 具有 TTL、原子计数器、CAS 的键/值 |
| SQL | 分析型 SQL 超过列式存储 |
| 图形 | 具有混合搜索的知识图 |
| 医生 | 带有字段查询的文档集合 |
| 队列 | 带 ack/nack 的 FIFO 队列 |
| 向量 | 余弦相似度向量索引 |
| 审计 | 带时间旅行的 Merkle-DAG 审计日志 |
| 迁移 | 架构迁移注册表 |

没有守护进程。没有网络。没有外部数据库。只需打开一条路径并使用它即可。

## 安装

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

### PHP （Composer）
```bash
composer require b4n1/b4n1-db
```

### Go
```bash
go get github.com/B4N1-com/b4n1-db/sdks/go
```

### 二进制（CLI）
从[发布页面下载](https://github.com/B4N1-com/b4n1-db/releases)
或从源代码构建。

## 快速启动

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

## 子系统

每个子系统都是一个子命令 `b4n1-db` 二进制：

| 动词 | 描述 |
|------|-------------|
| `kv` | 键/值存储：放置、获取、删除、扫描、TTL |
| `sql` | 分析型 SQL 引擎 |
| `graph` | 知识图谱和混合搜索 |
| `doc` | 文献集 |
| `queue` | 带 ack/nack 的 FIFO 队列 |
| `vector` | 具有余弦相似度的向量索引 |
| `audit` | Merkle-DAG 审计日志 |
| `migration` | 架构迁移注册表 |
| `transfer` | 备份、恢复和 JSON 转移 |
| `stats` | 数据库统计 |
| `demo` | 离线一键演示 |
| `docs` | 内置文档 |

## 软件开发工具包

这 `sdks/` 目录包含 7 种语言的瘦包装器。每个 SDK 决心
引擎按此顺序：

1. `B4N1_DB_BIN` env var（显式覆盖）
2. 缓存的二进制文件，或者从 GitHub 首次使用时释放（已验证
   反对 `SHA256SUMS`）
3. `PATH` （系统范围安装）

| SDK | 目录 | 包裹 |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go 模块 |
| Java | `sdks/java/` | Maven 中央： `com.b4n1:b4n1-db:0.1.6` （0.2.3 待定） |

## 执照

商业源码许可证1.1（BUSL-1.1）。请参阅[许可证](../LICENSE) 和 [EULA。TXT](../EULA.txt)。

---

*部分[B4N1 生态系统](https://b4n1.com).*

