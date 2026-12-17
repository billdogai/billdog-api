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

# POST /feature-flags/evaluate — Evaluate active feature flags for a user
billdog_evaluatefeatureflags() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/feature-flags/evaluate" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "00000000-0000-0000-0000-000000000001",
    "anonymous_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
    "country": "US",
    "platform": "ios",
    "app_version": "2.4.0",
    "sdk_version": "1.1.0"
  }'
}
