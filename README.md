# Latvia New Companies: Fresh Leads from the Enterprise Register

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/latvia-new-companies)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20company-brightgreen)](#pricing)

**Export newly registered Latvian companies from the official Enterprise Register (Uzņēmumu reģistrs) open data, with registration number, name, legal form, registration date, register, status, address, postcode, city and municipality.** Filter by legal form, city or keyword. Fresh B2B leads in Latvia, every day. No API key.

Latvia registered 819 new companies and organisations in November. 743 were limited liability companies (SIA), 356 of them in Rīga.

**Try it now →** [apify.com/Turboextract/latvia-new-companies](https://apify.com/Turboextract/latvia-new-companies)

---

## Why this exists

- The Latvian Enterprise Register shows one company at a time.
- The open data file has almost 500,000 entries in a 129 MB CSV.
- Finding new companies means filtering by registration date yourself.
- Sales and service teams need fresh Latvian leads every day.

---

## Who this is for

- **Accountants and bookkeepers** offering services to new SIAs
- **Banks, fintechs and payment firms** reaching businesses in their first weeks
- **B2B sales teams** building fresh lead lists in Latvia and the Baltics
- **Office, IT and insurance providers** looking for new customers
- **Analysts** tracking new business formation by city

---

## What you get

```json
{
  "registrationNumber": "40203802910",
  "name": "SIA \"Baltic Medical Properties\"",
  "legalForm": "SIA",
  "legalFormName": "Sabiedrība ar ierobežotu atbildību",
  "legalFormEnglish": "limited liability company",
  "registeredDate": "2026-11-30",
  "register": "Komercreģistrs",
  "status": "active",
  "address": "Rīga, Grēdu iela 4A",
  "postcode": "LV-1019",
  "city": "Rīga",
  "municipality": null,
  "url": "https://info.ur.gov.lv/#/legal-entity/40203802910"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days back and filters] --> B[Enterprise Register open data file]
    B --> C[New entries by registration date]
    C --> D[Form, city, keyword filters]
    D --> E[Rows, newest first]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Registered within days**, like 7.
3. Optional: pick **Legal forms**, like `SIA`, or **Cities**, like `Rīga`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~latvia-new-companies/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"registeredWithinDays": 30, "companyForms": ["SIA"], "cities": ["Rīga"]}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/latvia-new-companies").call(run_input={"registeredWithinDays": 14, "keywords": ["tech"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["registeredDate"], row["city"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `registeredWithinDays` | 7 | Days back to read, newest first |
| `companyForms` | SIA | SIA, AS, BDR, NOD, AKF, PS, KS or KB |
| `cities` | – | Cities or municipalities, like Rīga or Mārupes |
| `keywords` | – | Words in the company name |
| `includeClosed` | false | Also include new companies already terminated |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per company delivered.** 1,000 new companies cost $2.

| Option | 1,000 companies |
|---|---|
| **Latvia New Companies** | **$2** |
| Latvian lead list vendors | $100+ |
| Looking up the register by hand | days |

---

## Common use cases

- **Accounting leads**: new SIAs in Rīga every week
- **Banking and fintech**: businesses that still need an account
- **Baltic expansion**: pair with Estonia and Finland for a regional lead feed
- **Market research**: new business formation by city and legal form
- **Datasets**: Latvian company formation for research

---

## Tips for best results

- Run it daily with a scheduler and **Registered within days** set to 2 for a steady lead feed.
- Use municipality names without "nov.", like `Mārupes` or `Ādažu`, to cover the towns around Rīga.
- The register publishes a fresh file every day, so the newest day may lag by one day.

---

## Pairs well with

- [Estonia New Companies](https://apify.com/Turboextract/estonia-new-companies): new Estonian companies from Äriregister
- [Finland New Companies](https://apify.com/Turboextract/finland-new-companies): new Finnish companies from PRH
- [Norway New Companies](https://apify.com/Turboextract/norway-new-companies): new Norwegian companies from Brreg

---

## FAQ

**Do I need a key?** No. The actor reads the free open data file of the Latvian Enterprise Register.

**Does it include sole traders?** No. Individual merchants (IK), farms and family businesses belong to private people, so they are left out.

**Does it include emails or phone numbers?** No. The open data file does not publish them.

**How fresh is the data?** Daily. The register updates its open data file every day.

**Is it legal?** Yes. The Enterprise Register publishes this data as open data under CC0.

---

## SEO keywords

Latvia new companies, Latvian company register API, Uzņēmumu reģistrs open data export, new SIA companies list, Latvia B2B leads, Rīga business leads, Latvian business registrations, Baltic company data

---

## Support

- Actor page: https://apify.com/Turboextract/latvia-new-companies
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
