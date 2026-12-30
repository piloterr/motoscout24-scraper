<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=motoscout24-scraper"><img src="images/banner.png" alt="MotoScout24 Scraper API by Piloterr – scrape MotoScout24 data as JSON" width="100%"></a>
</p>

# MotoScout24 Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=motoscout24-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr MotoScout24 Scraper API** lets you extract public data from MotoScout24 as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **MotoScout24 Ad API** — Get the price, year, mileage, power, seller and photo of a motorcycle ad on MotoScout24 Switzerland from its URL, to follow the Swiss used bike market.
- **MotoScout24 Search API** — List motorcycle ads from MotoScout24 Switzerland by brand name or search URL, with prices, year, mileage, seller and pagination, for market tracking.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [MotoScout24 Ad API](#motoscout24-ad-api) | `/v2/motoscout24/ad` | 100 | Get the price, year, mileage, power, seller and photo of a motorcycle ad on MotoScout24 Switzerland from its URL, to follow the Swiss used bike market. |
| [MotoScout24 Search API](#motoscout24-search-api) | `/v2/motoscout24/search` | 100 | List motorcycle ads from MotoScout24 Switzerland by brand name or search URL, with prices, year, mileage, seller and pagination, for market tracking. |

## Table of contents

- [How it works](#how-it-works)
- [MotoScout24 Ad API](#motoscout24-ad-api)
- [MotoScout24 Search API](#motoscout24-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=motoscout24-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## MotoScout24 Ad API

Get the price, year, mileage, power, seller and photo of a motorcycle ad on MotoScout24 Switzerland from its URL, to follow the Swiss used bike market.

`GET | POST https://api.piloterr.com/v2/motoscout24/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one ad on motoscout24.ch, ending with its numeric identifier, such as a url value returned by MotoScout24 Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/motoscout24/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.motoscout24.ch/de/d/yamaha-t-max-tech-max-xp-560-21088961",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type Motoscout24Ad = {
  id?: string;
  url?: string;
  fuel?: string;
  name?: string;
  year?: number;
  image?: string;
  price?: number;
  images?: string[];
  currency?: string;
  location?: string;
  mileage_km?: number;
  description?: unknown;
  seller_name?: string;
  transmission?: string;
  power_display?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.motoscout24.ch/de/d/yamaha-t-max-tech-max-xp-560-21088961",
});

const response = await fetch(`https://api.piloterr.com/v2/motoscout24/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as Motoscout24Ad;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/motoscout24/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.motoscout24.ch/de/d/yamaha-t-max-tech-max-xp-560-21088961"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "21088961",
  "url": "https://www.motoscout24.ch/de/d/yamaha-t-max-tech-max-xp-560-21088961",
  "fuel": "Benzin",
  "name": "YAMAHA T-MAX Tech-Max XP 560",
  "year": 2024,
  "image": "https://listing-images.motoscout24.ch/listing/961/21088961/590494610.jpg?w=1920&q=90",
  "price": 13480,
  "images": [
    "https://listing-images.motoscout24.ch/listing/961/21088961/590494610.jpg?w=1920&q=90"
  ],
  "currency": "CHF",
  "location": "8957 Spreitenbach",
  "mileage_km": 8790,
  "description": null,
  "seller_name": "example",
  "transmission": "Stufenlos",
  "power_display": "47 PS (35 kW)",
  "price_display": "CHF 13'480.–"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Numeric identifier of the ad. |
| `url` | string | URL of the ad, without query string. |
| `fuel` | string | Fuel type in German, such as Benzin. |
| `name` | string | Title of the ad: make, model and version. |
| `year` | integer | Year of first registration, or null. |
| `image` | string | URL of the main photo. |
| `price` | integer | Asking price as a number. |
| `images` | string[] | List holding the main photo URL. |
| `currency` | string | Currency of the price, CHF. |
| `location` | string | Postcode and town of the seller. |
| `mileage_km` | integer | Mileage in kilometres, or null. |
| `description` | null | Short text of the listing card, or null. |
| `seller_name` | string | Name of the seller shown on the listing. |
| `transmission` | string | Gearbox type in German. |
| `power_display` | string | Engine power as written, in PS and kW. |
| `price_display` | string | Price as written on the site. |

## MotoScout24 Search API

List motorcycle ads from MotoScout24 Switzerland by brand name or search URL, with prices, year, mileage, seller and pagination, for market tracking.

`GET | POST https://api.piloterr.com/v2/motoscout24/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A brand name, or a search URL on motoscout24.ch copied from the site. To get the next page, send the pagination.next value. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/motoscout24/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "kawasaki",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type Motoscout24Search = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: unknown;
    image?: string;
    price?: number;
    currency?: string;
    location?: string;
    mileage_km?: number;
    description?: unknown;
    seller_name?: string;
    transmission?: string;
    power_display?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "kawasaki",
});

const response = await fetch(`https://api.piloterr.com/v2/motoscout24/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as Motoscout24Search;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/motoscout24/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "kawasaki"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "21089018",
      "url": "https://www.motoscout24.ch/de/d/kawasaki-versys-1100-se-grand-tourer-21089018",
      "fuel": "Benzin",
      "name": "KAWASAKI Versys 1100 SE Grand Tourer",
      "year": null,
      "image": "https://listing-images.motoscout24.ch/listing/18/21089018/1867759359.jpg?w=1920&q=90",
      "price": 20740,
      "currency": "CHF",
      "location": "4414 Füllinsdorf",
      "mileage_km": 3,
      "description": null,
      "seller_name": "example",
      "transmission": "Schaltgetriebe manuell",
      "power_display": "134 PS (99 kW)",
      "price_display": "CHF 20'740.–"
    },
    {
      "id": "20889762",
      "url": "https://www.motoscout24.ch/de/d/kawasaki-z-900-35-91kw-stage-1-candy-red-20889762",
      "fuel": "Benzin",
      "name": "KAWASAKI Z 900 (35/91kW) STAGE 1 Candy Red",
      "year": null,
      "image": "https://listing-images.motoscout24.ch/listing/762/20889762/978548716.jpg?w=1920&q=90",
      "price": 15490,
      "currency": "CHF",
      "location": "5036 Oberentfelden",
      "mileage_km": 3,
      "description": null,
      "seller_name": "example",
      "transmission": "Schaltgetriebe manuell",
      "power_display": "47 PS (35 kW)",
      "price_display": "CHF 15'490.–"
    }
  ],
  "pagination": {
    "next": "https://www.motoscout24.ch/de/s/mk-kawasaki?pagination%5Bpage%5D=1",
    "page": 1,
    "per_page": 20,
    "total_pages": 123,
    "total_results": 2460
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, currency, year, mileage_km, fuel, power_display, transmission, location, seller_name, image and descriptio |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | null |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].mileage_km` | integer |  |
| `results[].description` | null |  |
| `results[].seller_name` | string |  |
| `results[].transmission` | string |  |
| `results[].power_display` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page (starting at 1), per_page (ads returned), total_results, total_pages and next (URL of the next page, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — MotoScout24 plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=motoscout24-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape MotoScout24?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/motoscout24/ad` **100**, `/v2/motoscout24/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=motoscout24-scraper) for plans.

### What data does the MotoScout24 API return?

Each endpoint returns structured JSON: **MotoScout24 Ad** — `id`, `url`, `fuel`, `name`, `year`, `image`; **MotoScout24 Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=motoscout24-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=motoscout24-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=motoscout24-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=motoscout24-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>MotoScout24 is a trademark of its respective owner. This repository is not affiliated with or endorsed by MotoScout24. Examples are released under the MIT license.</sub>
