#!/usr/bin/env bash
# BillDog API — Feature Flags (cURL helper functions)
# Usage: source curl/env.sh && source curl/feature-flags.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /feature-flag-definitions — Fetch raw flag criteria for local evaluation
billdog_getfeatureflagdefinitions() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/feature-flag-definitions" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{}'
}
