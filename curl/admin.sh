#!/usr/bin/env bash
# BillDog API — Admin (cURL helper functions)
# Usage: source curl/env.sh && source curl/admin.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /sdk-config — Get remote project-level configuration for SDKs
billdog_sdkconfig() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-config" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}

# POST /sdk-renderer-version — Fetch renderer version info for SDK updates
billdog_sdkrendererversion() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-renderer-version" \
    -H "Content-Type: application/json" \
    -d '{
    "platform": "android"
  }'
}

# POST /validate-api-key — Validate API key
billdog_validateapikey() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/validate-api-key" \
    -H "Content-Type: application/json" \
    -d '{
    "api_key": "'"${BILLDOG_API_KEY}"'"
  }'
}

# GET /health-check — Check API health status
billdog_healthcheck() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/health-check"
}
