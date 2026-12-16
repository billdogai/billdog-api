#!/usr/bin/env bash
# BillDog API — Paywalls (cURL helper functions)
# Usage: source curl/env.sh && source curl/paywalls.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /list-walls — List active paywalls for a project
billdog_listwalls() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-walls" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{}'
}

# POST /fetch-wall — Fetch paywall configuration
billdog_fetchwall() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-wall" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "wall_identifier": "string"
  }'
}

# POST /fetch-paywall — Fetch one named paywall
billdog_fetchpaywall() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-paywall" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "paywall_identifier": "string",
    "paywall_id": "00000000-0000-0000-0000-000000000000",
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "string",
    "country": "string",
    "platform": "string"
  }'
}

# POST /fetch-paywall-draft — Fetch a paywall's draft configuration (preview tooling)
billdog_fetchpaywalldraft() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-paywall-draft" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "paywall_identifier": "string",
    "platform": "string"
  }'
}

# POST /list-paywalls — List the project's active paywalls (metadata only)
billdog_listpaywalls() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-paywalls" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{}'
}

# GET /get-preview-paywall — Resolve a paywall preview link (QR code / share link) by its token
billdog_getpreviewpaywallbytoken() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-preview-paywall?token=string"
}

# POST /get-preview-paywall — Preview a wall from the dashboard
billdog_getpreviewpaywallfordashboard() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-preview-paywall" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
    -d '{
    "wall_id": "string",
    "identifier": "string",
    "platform": "string",
    "draft": true
  }'
}

# POST /check-wall-version — Check if paywall has updates
billdog_checkpaywallversion() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-wall-version" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "paywall_identifier": "string",
    "current_version": 9.99
  }'
}

# POST /execute-paywall-action — Securely execute server-side tap actions
billdog_executepaywallaction() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/execute-paywall-action" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "app_user_id": "string",
    "paywall_id": "00000000-0000-0000-0000-000000000000",
    "component_id": "string",
    "action_type": "grant_currency",
    "idempotency_key": "string",
    "metadata": {}
  }'
}
