#!/usr/bin/env bash
# Latvia New Companies - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~latvia-new-companies"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New SIAs in Rīga in 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 30,
    "companyForms": [
      "SIA"
    ],
    "cities": [
      "Rīga"
    ]
  }'

# 2. New tech companies (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 14,
    "keywords": [
      "tech"
    ]
  }'

# 3. All new companies this week (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 7,
    "maxResults": 500
  }'
