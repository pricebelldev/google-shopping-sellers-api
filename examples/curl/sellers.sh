#!/usr/bin/env bash
# Get a Product's Sellers – cURL example
# Usage: PRICEBELL_API_KEY=your-key bash sellers.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30/sellers" \
  -H "Authorization: Bearer ${PRICEBELL_API_KEY}"
