#!/usr/bin/env bash
# BillDog API — Billing (cURL helper functions)
# Usage: source curl/env.sh && source curl/billing.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /create-stripe-portal-session — Create a Stripe customer billing portal session link
billdog_createstripeportalsession() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/create-stripe-portal-session" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "00000000-0000-0000-0000-000000000001",
    "return_url": "https://example.com",
    "project_id": "00000000-0000-0000-0000-000000000000"
  }'
}
