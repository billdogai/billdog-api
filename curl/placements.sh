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
    "platform": "ios",
    "placement_identifier": "example",
    "render_mode": "hosted",
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "usr_01j9example",
    "country": "US",
    "app_version": "2.4.0"
  }'
}
