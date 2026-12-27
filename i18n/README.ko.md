<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**주권 내장 데이터 계층. 핸들 1개, 엔진 8개 — Python, Node.js, Ruby, PHP, Java, .NET 그리고 Go.** KV, SQL, 그래프, 문서, 대기열, 벡터 및 Merkle-DAG 감사 로그가 종속성이 없는 하나의 로컬 코어에 있습니다. 데몬도 없고, 네트워크도 없고, 외부 데이터베이스도 없습니다.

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

> **📖 전체 매뉴얼 — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **상태: 라이브러리 + 독립 실행형 바이너리.** 기본 라이브러리와 독립 실행형 제공
> `b4n1-db` CLI (KV, SQL, 그래프, 문서, 대기열, 벡터, 감사, 마이그레이션,
> 전송, 플러스 오프라인 `demo` 그리고 `docs`). 아니요 MCP 섬기는 사람.

**언어:** [العربية](README.ar.md) · [독일어](README.de.md) · [스페인어](README.es.md) · [프랑스](README.fr.md) · [힌디어](README.hi.md) · [이탈리아노](README.it.md) · [일본어](README.ja.md) · [한국어](README.ko.md) · [포르투갈어(BR)](README.pt-BR.md) · [Русский](README.ru.md) · [중국어](README.zh-CN.md)

---

## 목차

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## 그것은 무엇입니까

`b4n1-db` 내장된 다중 엔진 데이터 계층입니다. 당신은 디렉토리를 열고 얻을
모두 로컬이고 모두 결정적이며 8개의 스토리지 엔진을 노출하는 단일 핸들
모두 감사 가능:

| 엔진 | 기능 |
|--------|-------------|
| KV | TTL, 원자 카운터, CAS를 포함한 키/값 |
| SQL | 분석적 SQL 컬럼형 스토리지 이상 |
| 그래프 | 하이브리드 검색을 사용한 지식 그래프 |
| 의사 | 필드 쿼리가 포함된 문서 컬렉션 |
| 대기줄 | 확인/확인이 포함된 FIFO 대기열 |
| 벡터 | 코사인 유사성 벡터 인덱스 |
| 심사 | 시간 여행이 포함된 Merkle-DAG 감사 로그 |
| 이주 | 스키마 마이그레이션 레지스트리 |

데몬이 없습니다. 네트워크가 없습니다. 외부 데이터베이스가 없습니다. 경로를 열어서 사용하면 됩니다.

## 설치하다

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

### 바이너리(CLI)
[릴리스 페이지에서 다운로드](https://github.com/B4N1-com/b4n1-db/releases)
또는 소스에서 빌드하세요.

## 빠른 시작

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

## 하위 시스템

각 하위 시스템은 다음의 하위 명령입니다. `b4n1-db` 바이너리:

| 동사 | 설명 |
|------|-------------|
| `kv` | 키/값 저장소: 넣기, 가져오기, 삭제, 스캔, TTL |
| `sql` | 분석적 SQL 엔진 |
| `graph` | 지식 그래프와 하이브리드 검색 |
| `doc` | 문서 컬렉션 |
| `queue` | 확인/확인이 포함된 FIFO 대기열 |
| `vector` | 코사인 유사성을 갖는 벡터 인덱스 |
| `audit` | Merkle-DAG 감사 로그 |
| `migration` | 스키마 마이그레이션 레지스트리 |
| `transfer` | 백업, 복원 및 JSON 옮기다 |
| `stats` | 데이터베이스 통계 |
| `demo` | 오프라인 원클릭 데모 |
| `docs` | 내장 문서 |

## SDK

그만큼 `sdks/` 디렉토리에는 7개 언어에 대한 얇은 래퍼가 포함되어 있습니다. 각 SDK 해결하다
엔진은 이 순서대로:

1. `B4N1_DB_BIN` env var(명시적 재정의)
2. 캐시된 바이너리 또는 다음에서 다운로드하세요. GitHub 최초 사용 시 출시(검증됨
   ~에 맞서 `SHA256SUMS`)
3. `PATH` (시스템 전체 설치)

| SDK | 예배 규칙서 | 패키지 |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go 모듈 |
| Java | `sdks/java/` | Maven 본부: `com.b4n1:b4n1-db:0.1.6` (0.2.3이 보류 중입니다) |

## 특허

비즈니스 소스 라이선스 1.1(BUSL-1.1). [라이센스](../LICENSE) 그리고 [EULA.txt](../EULA.txt).

---

*[의 일부B4N1 생태계](https://b4n1.com).*

