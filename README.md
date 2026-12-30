<p align="center">
  <a href="https://www.pricebell.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=google-shopping-sellers-api"><img src="images/banner.png" alt="Google Shopping Sellers API by PriceBell" width="100%"></a>
</p>

# Google Shopping Sellers API

[![Get API key](https://img.shields.io/badge/PriceBell-Get%20an%20API%20key-111827)](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **PriceBell Google Shopping Sellers API** lists the sellers of a tracked product at its latest check, cheapest first: who sells it new, at what price and struck-through price, with the number of sellers and the median price.

- **Get a Product's Sellers** — The sellers of a tracked product at its latest check, cheapest first: each offer that is the product as sold new (accessories, used, refurbished and rental offers, copies and multipacks are left out by the check), who sells it, its price and struck-through price, and whether your rules for the product leave it out.
- **Read the Sellers Again Now** — Asks for a check right away (1 credit), at most once per 5 minutes; earlier calls return the product unchanged.

Use it for MAP monitoring, reseller tracking, buy box analysis and competitive pricing.

| Endpoint | Request | Cost |
|---|---|---|
| [Get a Product's Sellers](#get-a-products-sellers) | `GET /products/{id}/sellers` | No credit |
| [Read the Sellers Again Now](#read-the-sellers-again-now) | `POST /products/{id}/check` | 1 credit |

## Table of contents

- [How it works](#how-it-works)
- [Get a Product's Sellers](#get-a-products-sellers)
- [Read the Sellers Again Now](#read-the-sellers-again-now)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why PriceBell?](#why-pricebell)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a PriceBell account](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api)** and copy your API key from [your account](https://www.pricebell.dev/app?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api#api).
2. **Call `https://www.pricebell.dev/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or let PriceBell email you when a price moves.

```bash
export PRICEBELL_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Get a Product's Sellers

The sellers of a tracked product at its latest check, cheapest first: each offer that is the product as sold new (accessories, used, refurbished and rental offers, copies and multipacks are left out by the check), who sells it, its price and struck-through price, and whether your rules for the product leave it out. pinned marks the product you track itself; the others are the same product listed under other titles. An offer through a comparison site (in Europe) has comparison true; its seller is the site's name, or null when the result doesn't name it. sellers_count and median_price count each named seller once and the unnamed ones together as one. Free: nothing is read again, these are the product's last check (checked_at); check_product reads it now.

`GET https://www.pricebell.dev/api/v1/products/{id}/sellers` · **No credit** · [API reference](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | product_id |

### Python example

```python
import os

import requests

API_KEY = os.environ["PRICEBELL_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30/sellers",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type GetAProductSSellers = {
  product_id?: string;
  google_product_id?: string;
  marketplace?: string;
  currency?: string;
  checked_at?: string;
  pinned_found?: boolean;
  several_versions?: boolean;
  sellers_count?: number;
  median_price?: number;
  rules?: {
    excluded_words?: string[];
    min_price?: number;
    max_price?: number;
    excluded_sellers?: string[];
    big_stores_only?: boolean;
  };
  offers?: {
    title?: string;
    seller?: string;
    seller_marketplace?: string;
    comparison?: boolean;
    pinned?: boolean;
    price?: number;
    old_price?: number;
    tag?: string;
    currency?: string;
    url?: string;
    excluded?: boolean;
    excluded_by?: string;
  }[];
};

const headers = { Authorization: `Bearer ${process.env.PRICEBELL_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30/sellers", { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GetAProductSSellers;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "product_id": "8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30",
  "google_product_id": "6883422599141817139",
  "marketplace": "fr",
  "currency": "EUR",
  "checked_at": "2026-12-04T08:10:00.000Z",
  "pinned_found": true,
  "several_versions": false,
  "sellers_count": 3,
  "median_price": 229,
  "rules": {
    "excluded_words": [],
    "min_price": null,
    "max_price": null,
    "excluded_sellers": [
      "eBay"
    ],
    "big_stores_only": false
  },
  "offers": [
    {
      "title": "Apple AirPods Pro 2",
      "seller": "example",
      "seller_marketplace": "eBay",
      "comparison": false,
      "pinned": false,
      "price": 189.9,
      "old_price": null,
      "tag": null,
      "currency": "EUR",
      "url": "https://www.pricebell.dev/go/6883422599141817139?m=fr&o=0",
      "excluded": true,
      "excluded_by": "seller"
    },
    {
      "title": "Apple AirPods Pro 2",
      "seller": null,
      "seller_marketplace": null,
      "comparison": true,
      "pinned": true,
      "price": 219,
      "old_price": null,
      "tag": null,
      "currency": "EUR",
      "url": "https://www.pricebell.dev/go/6883422599141817139?m=fr&o=1",
      "excluded": false,
      "excluded_by": null
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `product_id` | string | The product |
| `google_product_id` | string | Its product code |
| `marketplace` | string | Its country |
| `currency` | string | The country's currency (ISO 4217) |
| `checked_at` | string | When these offers were read; null before the first check |
| `pinned_found` | boolean | Whether that check showed the product itself, rather than only the same product under other titles; null before the first check |
| `several_versions` | boolean | The product's title covers several versions ("Apple iPhone 16" for 128, 256 and 512 GB): its offers can be of any of them. Track a listing that names the versio |
| `sellers_count` | integer | Sellers your rules keep: each named seller once, the unnamed ones together as one |
| `median_price` | number | Median of their prices, each seller at its lowest |
| `rules` | object | Your rules for this product, set in the app |
| `rules.excluded_words` | string[] | Offers whose title has one of these don't count |
| `rules.min_price` | number | Offers under it don't count |
| `rules.max_price` | number | Offers over it don't count |
| `rules.excluded_sellers` | string[] | Shops, or marketplaces and all their sellers, that don't count |
| `rules.big_stores_only` | boolean | Only shops selling directly count: no marketplace seller, comparison site or unnamed seller |
| `offers[]` | object[] | Cheapest first |
| `offers[].title` | string | The offer's title |
| `offers[].seller` | string | Who sells it: a shop ("Fnac"), a marketplace and its seller ("eBay (techdeals)"), or a comparison site; null when not named |
| `offers[].seller_marketplace` | string | The marketplace the seller sells on ("eBay", "Kaufland.de"), if any |
| `offers[].comparison` | boolean | The offer comes through a comparison site, which names no shop |
| `offers[].pinned` | boolean | It's the product you track itself |
| `offers[].price` | number | Price |
| `offers[].old_price` | number | Struck-through price, when the offer shows one |
| `offers[].tag` | string | Promotion shown, as written ("18% OFF") |
| `offers[].currency` | string | ISO 4217 code |

## Read the Sellers Again Now

Asks for a check right away (1 credit), at most once per 5 minutes; earlier calls return the product unchanged. A paused product has to be resumed first. The check runs in the background; with wait=true the answer waits for it. Read last_error if it didn't go through.

`POST https://www.pricebell.dev/api/v1/products/{id}/check` · **1 credit** · [API reference](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | product_id returned when the product was added |
| `wait` | query | boolean | — | Answer once the check is done (up to 45 seconds). Counts as a history read (600 per hour). |

### Python example

```python
import os

import requests

API_KEY = os.environ["PRICEBELL_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.post(
    "https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30/check",
    headers=HEADERS,
    params={
        "wait": "true",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ReadTheSellersAgainNow = {
  product_id?: string;
  google_product_id?: string;
  marketplace?: string;
  url?: string;
  title?: string;
  image?: string;
  brand?: string;
  currency?: string;
  price?: number;
  first_price?: number;
  lowest_price?: number;
  highest_price?: number;
  in_stock?: boolean;
  stock?: string;
  coupon?: string;
  seller?: string;
  best_sellers_rank?: string;
  target_price?: number;
  alert_on_drop?: boolean;
  alerts_paused?: boolean;
  interval_minutes?: number;
  status?: string;
  pause_reason?: string;
  last_error?: string;
  found_on?: string[];
  [key: string]: unknown;
};

const headers = { Authorization: `Bearer ${process.env.PRICEBELL_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "wait": "true",
});

const response = await fetch(`https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30/check?${params}`, { method: "POST", headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReadTheSellersAgainNow;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "product_id": "8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30",
  "google_product_id": "6883422599141817139",
  "marketplace": "us",
  "url": "https://www.pricebell.dev/go/6883422599141817139?m=us",
  "title": "Apple AirPods Pro 2nd Generation with MagSafe Charging Case",
  "image": "https://www.pricebell.dev/api/images/0123456789abcdef0123456789abcdef.webp",
  "brand": "Apple",
  "currency": "USD",
  "price": 199.99,
  "first_price": 249,
  "lowest_price": 189.99,
  "highest_price": 249,
  "in_stock": true,
  "stock": "12 sellers",
  "coupon": null,
  "seller": "example",
  "best_sellers_rank": null,
  "target_price": 179,
  "alert_on_drop": true,
  "alerts_paused": false,
  "interval_minutes": 1440,
  "status": "active",
  "pause_reason": null,
  "last_error": null,
  "found_on": []
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `product_id` | string | Id of this watchlist entry |
| `google_product_id` | string | The product's Google Shopping id: the number after catalogid: in a Google Shopping link, or the id a search result was returned with |
| `marketplace` | string | Google Shopping store |
| `url` | string | Product page on Google Shopping |
| `title` | string | null until the first check |
| `image` | string | Main product image |
| `brand` | string | Brand shown by Google Shopping |
| `currency` | string | ISO code, e.g. USD, EUR, JPY |
| `price` | number | Latest price; null when there is no offer |
| `first_price` | number | Price at the first check. It starts over, like lowest_price and highest_price, if the price's currency changes. A price the store converted to another currency  |
| `lowest_price` | number | Lowest price seen |
| `highest_price` | number | Highest price seen |
| `in_stock` | boolean | null until the first check |
| `stock` | string | Google Shopping's availability text |
| `coupon` | string | Always null: Google Shopping pages show no coupons |
| `seller` | string | Seller of the offer shown (Buy Box) |
| `best_sellers_rank` | string | Always null: Google Shopping has no Best Sellers Rank |
| `target_price` | number | Alert threshold |
| `alert_on_drop` | boolean | Email when the price drops or the product is offered again (on the free plan, for the first 5 products with an alert) |
| `alerts_paused` | boolean | true when the product has an alert set (alert_on_drop or target_price) but no email goes: past the free plan's 5 products with an alert. A plan or a credit pack |
| `interval_minutes` | integer | Minutes between two checks |
| `status` | string | Paused products aren't checked |
| `pause_reason` | string | Who paused it: user (you, resumed with paused: false) or team (our team: only we resume it, write to us; paused: false answers paused_by_team). null while activ |
| `last_error` | string | Why the last check didn't go through, if it didn't |
| `found_on` | string[] | Always empty: there is no other marketplace to find it on |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `PRICEBELL_API_KEY`.

| Language | `sellers` | `check-sellers` |
|---|---|---|
| cURL (Bash) | [sellers.sh](examples/curl/sellers.sh) | [check_sellers.sh](examples/curl/check_sellers.sh) |
| PHP | [sellers.php](examples/php/sellers.php) | [check_sellers.php](examples/php/check_sellers.php) |
| C# | [Sellers.cs](examples/csharp/Sellers.cs) | [CheckSellers.cs](examples/csharp/CheckSellers.cs) |
| Go | [sellers.go](examples/go/sellers.go) | [check_sellers.go](examples/go/check_sellers.go) |
| Java | [SellersExample.java](examples/java/SellersExample.java) | [CheckSellersExample.java](examples/java/CheckSellersExample.java) |
| Ruby | [sellers.rb](examples/ruby/sellers.rb) | [check_sellers.rb](examples/ruby/check_sellers.rb) |
| Node.js | [sellers.mjs](examples/nodejs/sellers.mjs) | [check_sellers.mjs](examples/nodejs/check_sellers.mjs) |

## Use cases

- **MAP monitoring** — See which resellers sell below your minimum advertised price.
- **Reseller tracking** — Know who sells your products and for how much.
- **Competitive pricing** — Price against the cheapest seller and the median.

## Why PriceBell?

- **A watchlist that runs on its own** — each product is checked on schedule, from every 5 minutes to every 24 hours depending on the plan.
- **34 Google Shopping countries** — from the US, the UK and the euro area to Canada, Brazil, India, Australia and the UAE, each priced in its own currency.
- **Every seller at once** — the offers of a product as sold new, cheapest first, with struck-through prices and the median price.
- **Compare countries** — track the same product in several countries and see where it's cheapest, converted at the day's reference rates.
- **Price history for any product ID** — read every price PriceBell has seen, free and without tracking the product.
- **Pay for what you check** — each price check costs 1 credit (about 30 credits a month for a product checked daily) and failed checks are refunded. Free for 5 products.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a PriceBell account](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api), copy your API key from [your account](https://www.pricebell.dev/app?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.pricebell.dev/api/v1`. Keys start with `pb_`.

### How much does it cost?

`GET /products/{id}/sellers`: No credit, `POST /products/{id}/check`: 1 credit. PriceBell is free for 5 products; a product checked daily in one country uses about 30 credits a month, each alert email costs 1 credit and failed checks are refunded. See [PriceBell pricing](https://www.pricebell.dev/pricing?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api).

### Which offers are listed?

The product as sold new. Accessories, used, refurbished and rental offers, copies and multipacks are left out by the check.

### Does it cost credits?

No. It returns the sellers found at the product's last check; `POST /products/{id}/check` reads them again.

### Which countries are supported?

34: `us`, `gb`, `fr`, `de`, `es`, `it`, `nl`, `be`, `at`, `ch`, `ie`, `pt`, `pl`, `se`, `dk`, `no`, `fi`, `cz`, `hu`, `ro`, `gr`, `tr`, `ca`, `mx`, `br`, `ar`, `cl`, `co`, `au`, `nz`, `in`, `sg`, `ae` and `za`, each in its own currency.

### Where do I find the product ID?

It is the `catalogid` in a Google Shopping link, or the `google_product_id` returned by `GET /search`. A product ID alone works only for a product PriceBell already knows in that country: otherwise send its Google Shopping link.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use PriceBell from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@pricebell/sdk`](https://www.npmjs.com/package/@pricebell/sdk) | `npm install @pricebell/sdk` |
| Python | [`pricebell`](https://pypi.org/project/pricebell/) | `pip install pricebell` |
| Go | [`pricebell-go`](https://pkg.go.dev/github.com/pricebelldev/pricebell-go) | `go get github.com/pricebelldev/pricebell-go` |
| .NET | [`PriceBell`](https://www.nuget.org/packages/PriceBell) | `dotnet add package PriceBell` |
| Ruby | [`pricebell`](https://rubygems.org/gems/pricebell) | `gem install pricebell` |
| PHP | [`pricebell/sdk`](https://packagist.org/packages/pricebell/sdk) | `composer require pricebell/sdk` |
| Java | [`pricebell-java`](https://github.com/pricebelldev/pricebell-java) | build from source, see its README |
| CLI | [`@pricebell/cli`](https://www.npmjs.com/package/@pricebell/cli) | `npm install -g @pricebell/cli` |
| MCP server | [`@pricebell/mcp`](https://www.npmjs.com/package/@pricebell/mcp) | `npx -y @pricebell/mcp` |

## Related repositories

- [Google Shopping Price Tracker API](https://github.com/pricebelldev/google-shopping-price-tracker-api)
- [Google Shopping Price History API](https://github.com/pricebelldev/google-shopping-price-history-api)
- [Google Shopping Price Alerts API](https://github.com/pricebelldev/google-shopping-price-alerts-api)
- [Google Shopping Search API](https://github.com/pricebelldev/google-shopping-search-api)
- [Google Shopping Price Comparison API](https://github.com/pricebelldev/google-shopping-price-comparison-api)
- [All PriceBell repositories](https://github.com/pricebelldev)

## Support

- 📚 Read the [API reference](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api).
- ✉️ Write to [contact@pricebell.dev](mailto:contact@pricebell.dev).
- 🔑 [Get your API key](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-sellers-api).

---

<p align="center">
  <a href="https://www.pricebell.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=google-shopping-sellers-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="PriceBell" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.pricebell.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=google-shopping-sellers-api">PriceBell</a>. Examples are released under the MIT license.</sub>
</p>
