<div align="center">

<img src="../b4n1db_presentation.png" alt="B4N1 DB — Sovereign Data Future" width="100%">

# 🗄️ b4n1-db

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**संप्रभु एम्बेडेड डेटा परत। एक हैंडल, आठ इंजन - Python, Node.js, Ruby, PHP, Java, .NET और Go.** केवी, SQL, ग्राफ़, दस्तावेज़, कतारें, वैक्टर और एक स्थानीय, निर्भरता-मुक्त कोर में एक मर्कल-डीएजी ऑडिट लॉग। कोई डेमॉन नहीं, कोई नेटवर्क नहीं, कोई बाहरी डेटाबेस नहीं।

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

> **📖 पूर्ण मैनुअल — [b4n1-com.github.io/b4n1-db](https://b4n1-com.github.io/b4n1-db/)**

</div>

> **स्थिति: लाइब्रेरी + स्टैंडअलोन बाइनरी।** एक मूल लाइब्रेरी और एक स्टैंडअलोन शिप करता है
> `b4n1-db` CLI (केवी, SQL, ग्राफ़, दस्तावेज़, कतारें, वैक्टर, ऑडिट, माइग्रेशन,
> स्थानांतरण, प्लस एक ऑफ़लाइन `demo` और `docs`). नहीं MCP सर्वर.

**भाषाएँ:** [العربية](README.ar.md) · [जर्मन](README.de.md) · [स्पेनॉल](README.es.md) · [फ्रांसीसी](README.fr.md) · [हिन्दी](README.hi.md) · [इतालवी](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [पुर्तगाली (बीआर)](README.pt-BR.md) · [Русский](README.ru.md) · [中文](README.zh-CN.md)

---

## विषयसूची

- [What it is](#what-it-is)
- [Install](#install)
- [Quick start](#quick-start)
- [Subsystems](#subsystems)
- [SDKs](#sdks)
- [License](#license)

---

## यह क्या है

`b4n1-db` एक एम्बेडेड, बहु-इंजन डेटा परत है। आप एक निर्देशिका खोलें और प्राप्त करें
एक एकल हैंडल जो आठ भंडारण इंजनों को उजागर करता है, सभी स्थानीय, सभी नियतात्मक,
सभी श्रव्य:

| इंजन | यह क्या करता है |
|--------|-------------|
| के.वी | टीटीएल, परमाणु काउंटर, सीएएस के साथ कुंजी/मान |
| SQL | विश्लेषणात्मक SQL स्तंभ भंडारण पर |
| ग्राफ़ | हाइब्रिड खोज के साथ ज्ञान ग्राफ |
| डॉक्टर | फ़ील्ड प्रश्नों के साथ दस्तावेज़ संग्रह |
| कतार | एकैक/नैक के साथ फीफो कतारें |
| वेक्टर | कोसाइन-समानता वेक्टर सूचकांक |
| अंकेक्षण | समय यात्रा के साथ मर्कले-डीएजी ऑडिट लॉग |
| प्रवास | स्कीमा माइग्रेशन रजिस्ट्री |

कोई डेमन नहीं. कोई नेटवर्क नहीं. कोई बाहरी डेटाबेस नहीं. बस एक रास्ता खोलें और उसका उपयोग करें।

## स्थापित करना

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

### बाइनरी (CLI)
[रिलीज़ पृष्ठ से डाउनलोड करें](https://github.com/B4N1-com/b4n1-db/releases)
या स्रोत से निर्माण करें।

## त्वरित शुरुआत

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

## उपप्रणालियाँ

प्रत्येक सबसिस्टम का एक उपकमांड है `b4n1-db` बाइनरी:

| क्रिया | विवरण |
|------|-------------|
| `kv` | कुंजी/मूल्य संग्रह: डालें, प्राप्त करें, हटाएं, स्कैन करें, टीटीएल |
| `sql` | विश्लेषणात्मक SQL इंजन |
| `graph` | ज्ञान ग्राफ और हाइब्रिड खोज |
| `doc` | दस्तावेज़ संग्रह |
| `queue` | एकैक/नैक के साथ फीफो कतारें |
| `vector` | कोसाइन समानता के साथ वेक्टर सूचकांक |
| `audit` | मर्कल-डीएजी ऑडिट लॉग |
| `migration` | स्कीमा माइग्रेशन रजिस्ट्री |
| `transfer` | बैकअप, पुनर्स्थापना और JSON स्थानांतरण |
| `stats` | डेटाबेस आँकड़े |
| `demo` | ऑफ़लाइन 1-क्लिक प्रदर्शन |
| `docs` | अंतर्निहित दस्तावेज़ीकरण |

## एसडीके

 `sdks/` निर्देशिका में 7 भाषाओं के लिए पतले रैपर हैं। प्रत्येक SDK निराकरण
इस क्रम में इंजन:

1. `B4N1_DB_BIN` env var (स्पष्ट ओवरराइड)
2. कैश्ड बाइनरी, या से डाउनलोड करें  GitHub प्रथम उपयोग पर रिलीज़ (सत्यापित)।
   ख़िलाफ़ `SHA256SUMS`)
3. `PATH` (सिस्टम-व्यापी स्थापना)

| SDK | निर्देशिका | पैकेट |
|-----|-----------|---------|
| Python | `sdks/python/` | PyPI: `b4n1-db` |
| Node.js | `sdks/node/` | npm: `b4n1-db` |
| .NET | `sdks/cs/` | NuGet: `B4n1.Db` |
| Ruby | `sdks/ruby/` | RubyGems: `b4n1-db` |
| PHP | `sdks/php/` | Packagist: `b4n1/b4n1-db` |
| Go | `sdks/go/` | Go मॉड्यूल |
| Java | `sdks/java/` | Maven केंद्रीय: `com.b4n1:b4n1-db:0.1.6` (0.2.3 वहां लंबित है) |

## लाइसेंस

व्यवसाय स्रोत लाइसेंस 1.1 (BUSL-1.1). देखें [लाइसेंस](../LICENSE) और [EULA।TXT](../EULA.txt).

---

*का हिस्सा [B4N1 पारिस्थितिकी तंत्र](https://b4n1.com).*

