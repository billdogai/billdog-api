#!/usr/bin/env bash
# BillDog API — Placements (cURL helper functions)
# Usage: source curl/env.sh && source curl/placements.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /get-wall-for-placement — The one placement / offering delivery endpoint (hosted and headless)
billdog_getwallforplacement() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-wall-for-placement" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "placement_identifier": "onboarding_paywall",
    "app_user_id": "user_42",
    "platform": "ios",
    "country": "US",
    "app_version": "2.4.0"
  }'
}
