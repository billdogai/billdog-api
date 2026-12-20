#!/usr/bin/env bash
# BillDog API — Paywalls (cURL helper functions)
# Usage: source curl/env.sh && source curl/paywalls.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /list-walls — List active paywalls for a project
billdog_listwalls() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-walls" \
    -H "Content-Type: application/json" \
    -d '{
    "api_key": "'"${BILLDOG_API_KEY}"'"
  }'
}

# POST /fetch-wall — Fetch paywall configuration
billdog_fetchwall() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-wall" \
    -H "Content-Type: application/json" \
    -d '{
    "api_key": "bd_public_live_example",
    "wall_identifier": "pro_annual_v2"
  }'
}

# POST /fetch-paywall — Fetch one named paywall
billdog_fetchpaywall() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-paywall" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "paywall_identifier": "onboarding_paywall",
    "paywall_id": "00000000-0000-0000-0000-000000000000",
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "usr_01j9example",
    "country": "US",
    "platform": "ios"
  }'
}

# POST /fetch-paywall-draft — Fetch a paywall's draft configuration (preview tooling)
billdog_fetchpaywalldraft() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-paywall-draft" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "paywall_identifier": "onboarding_paywall",
    "platform": "ios"
  }'
}

# POST /list-paywalls — List the project's active paywalls (metadata only)
billdog_listpaywalls() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-paywalls" \
    -H "Content-Type: application/json" \
    -d '{
    "api_key": "'"${BILLDOG_API_KEY}"'"
  }'
}

# POST /check-wall-version — Check if paywall has updates
billdog_checkpaywallversion() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-wall-version" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "paywall_identifier": "onboarding_paywall",
    "current_version": 9.99
  }'
}

# POST /execute-paywall-action — Securely execute server-side tap actions
billdog_executepaywallaction() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/execute-paywall-action" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "app_user_id": "usr_01j9example",
    "paywall_id": "00000000-0000-0000-0000-000000000000",
    "component_id": "00000000-0000-0000-0000-000000000001",
    "action_type": "grant_currency",
    "idempotency_key": "idem_01j9example",
    "metadata": {}
  }'
}
