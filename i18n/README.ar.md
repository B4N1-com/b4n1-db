<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

** طبقة البيانات السيادية المضمنة. مقبض واحد، ثمانية محركات - Python, Node.js, Ruby, PHP, Java, .NET و Go.** كيلو فولت، SQLوالرسم البياني والمستندات وقوائم الانتظار والمتجهات وسجل تدقيق Merkle-DAG في نواة محلية واحدة خالية من التبعية. لا يوجد برنامج خفي ولا شبكة ولا قاعدة بيانات خارجية.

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

> **📖 الدليل كاملاً — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **الحالة: مكتبة + ثنائي مستقل.** يشحن مكتبة أصلية ومكتبة مستقلة
> `b4n1-db` CLI (كيلو فولت، SQLالرسم البياني، الوثائق، قوائم الانتظار، المتجهات، التدقيق، الهجرات،
> نقل، بالإضافة إلى وضع عدم الاتصال `demo` و `docs`). لا MCP الخادم.

**اللغات:** [العربية](README.ar.md) · [الألمانية](README.de.md) · [الإسبانية](README.es.md) · [الفرنسية](README.fr.md) · [الهندية](README.hi.md) · [الإيطالية](README.it.md) · [الصفحة الرئيسية](README.ja.md) · [한국어](README.ko.md) · [البرتغالية (BR)](README.pt-BR.md) · [الروسية](README.ru.md) · [中文](README.zh-CN.md)

---

## جدول المحتويات

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## ما هو عليه

`b4n1-db` هي طبقة بيانات مدمجة ومتعددة المحركات. قمت بفتح دليل والحصول على
مقبض واحد يكشف عن ثمانية محركات تخزين، جميعها محلية، وكلها حتمية،
جميعها قابلة للتدقيق:

| محرك | ماذا يفعل |
|--------|-------------|
| كيلو فولت | المفتاح/القيمة مع TTL والعدادات الذرية وCAS |
| SQL | تحليلية SQL على التخزين العمودي |
| رسم بياني | الرسم البياني المعرفي مع البحث المختلط |
| وثيقة | مجموعات المستندات مع الاستعلامات الميدانية |
| طابور | قوائم انتظار FIFO مع ack/nack |
| ناقل | مؤشر ناقلات تشابه جيب التمام |
| مراجعة | سجل تدقيق Merkle-DAG مع السفر عبر الزمن |
| الهجرة | سجل ترحيل المخطط |

لا الخفي. لا توجد شبكة. لا توجد قاعدة بيانات خارجية. فقط افتح المسار واستخدمه.

## ثَبَّتَ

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

### ثنائي (CLI)
قم بالتنزيل من [صفحة الإصدارات](https://github.com/B4N1-com/b4n1-db/releases)
أو البناء من المصدر

## بداية سريعة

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

## الأنظمة الفرعية

كل نظام فرعي هو أمر فرعي من `b4n1-db` ثنائي:

| فعل | وصف |
|------|-------------|
| `kv` | مخزن المفتاح/القيمة: وضع، الحصول على، حذف، مسح، TTL |
| `sql` | تحليلية SQL محرك |
| `graph` | الرسم البياني للمعرفة والبحث المختلط |
| `doc` | مجموعات الوثائق |
| `queue` | قوائم انتظار FIFO مع ack/nack |
| `vector` | مؤشر المتجهات مع تشابه جيب التمام |
| `audit` | سجل تدقيق Merkle-DAG |
| `migration` | سجل ترحيل المخطط |
| `transfer` | النسخ الاحتياطي والاستعادة و JSON تحويل |
| `stats` | إحصائيات قاعدة البيانات |
| `demo` | العرض التوضيحي غير المتصل بنقرة واحدة |
| `docs` | الوثائق المضمنة |

## أدوات تطوير البرامج (SDKs).

ال `sdks/` يحتوي الدليل على أغلفة رقيقة لـ 7 لغات. كل SDK يحل
المحرك بهذا الترتيب :

1. `B4N1_DB_BIN` env var (تجاوز صريح)
2. تم تخزين الملف الثنائي مؤقتًا، أو تنزيله من ملف GitHub إطلاق عند الاستخدام الأول (تم التحقق منه
   ضد `SHA256SUMS`)
3. `PATH` (التثبيت على مستوى النظام)

| SDK | دليل | طَرد |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go وحدات |
| Java | `sdks/java/` | Maven المركزية: `com.b4n1:b4n1-db:0.1.6` (0.2.3 معلق هناك) |

## رخصة

ترخيص مصدر الأعمال 1.1 (BUSL-1.1). انظر [الترخيص](../LICENSE) و [EULA.رسالة قصيرة](../EULA.txt).

---

* جزء من [B4N1 النظام البيئي](https://b4n1.com).*

