<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**ソブリン埋め込みデータ層。 1 つのハンドル、8 つのエンジン — Python、 Node.js、 Ruby、 PHP、 Java、 .NET そして Go.** KV、 SQL、グラフ、ドキュメント、キュー、ベクトル、および Merkle-DAG 監査ログを、依存関係のない 1 つのローカル コアに保存します。デーモンもネットワークも外部データベースもありません。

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

> **📖 完全なマニュアル — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **ステータス: ライブラリ + スタンドアロン バイナリ。** ネイティブ ライブラリとスタンドアロンを出荷します。
> `b4n1-db` CLI (KV、 SQL、グラフ、ドキュメント、キュー、ベクトル、監査、移行、
> 転送、さらにオフライン `demo` そして `docs`）。いいえ MCP サーバ。

**言語:** [العربية](README.ar.md) · [ドイツ語]](README.de.md) · [スペイン語](README.es.md) ・【フランセ】](README.fr.md) · [हिन्दी]](README.hi.md) ・【イタリア語】](README.it.md) · [日本語](README.ja.md) · [한국어]](README.ko.md) · [ポルトガル語 (BR)](README.pt-BR.md) · [Русский]](README.ru.md) · [中文](README.zh-CN.md)

---

## 目次

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## それは何ですか

`b4n1-db` 埋め込まれたマルチエンジン データ レイヤーです。ディレクトリを開いて取得すると、
8 つのストレージ エンジンを公開する 1 つのハンドル (すべてローカル、すべて決定論的)
すべて監査可能:

| エンジン | 何をするのか |
|--------|-------------|
| KV | TTL、アトミックカウンター、CASを使用したキー/値 |
| SQL | 分析的 SQL 円柱型ストレージを超えて |
| グラフ | ハイブリッド検索を備えたナレッジ グラフ |
| ドクター | フィールドクエリを含むドキュメントコレクション |
| 列 | ACK/NACK を使用した FIFO キュー |
| ベクター | コサイン類似度ベクトルインデックス |
| 監査 | タイムトラベルを含む Merkle-DAG 監査ログ |
| 移行 | スキーマ移行レジストリ |

デーモンはありません。ネットワークがありません。外部データベースはありません。パスを開いて使用するだけです。

## インストール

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

### バイナリ (CLI)
ダウンロードは【リリースページ】から](https://github.com/B4N1-com/b4n1-db/releases)
またはソースからビルドします。

## クイックスタート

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

## サブシステム

各サブシステムは、 `b4n1-db` バイナリ：

| 動詞 | 説明 |
|------|-------------|
| `kv` | キー/値ストア: put、get、delete、scan、TTL |
| `sql` | 分析的 SQL エンジン |
| `graph` | ナレッジグラフとハイブリッド検索 |
| `doc` | 文書コレクション |
| `queue` | ACK/NACK を使用した FIFO キュー |
| `vector` | コサイン類似度を持つベクトルインデックス |
| `audit` | Merkle-DAG 監査ログ |
| `migration` | スキーマ移行レジストリ |
| `transfer` | バックアップ、復元、 JSON 移行 |
| `stats` | データベース統計 |
| `demo` | オフライン 1 クリック デモンストレーション |
| `docs` | 内蔵ドキュメント |

## SDK

の `sdks/` ディレクトリには 7 つの言語の薄いラッパーが含まれています。それぞれ SDK 解決する
エンジンは次の順序で取り付けられます。

1. `B4N1_DB_BIN` env var (明示的なオーバーライド)
2. キャッシュされたバイナリ、またはからダウンロード GitHub 最初の使用時にリリース (検証済み)
   に対して `SHA256SUMS`)
3. `PATH` (システム全体のインストール)

| SDK | ディレクトリ | パッケージ |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go モジュール |
| Java | `sdks/java/` | Maven 中央: `com.b4n1:b4n1-db:0.1.6` (0.2.3は保留中です) |

## ライセンス

ビジネス ソース ライセンス 1.1 (BUSL-1.1）。 「ライセンス」を参照してください。](../LICENSE) そして [EULA。TXT](../EULA.txt)。

---

※一部【B4N1 生態系](https://b4n1.com).*

