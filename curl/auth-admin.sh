#!/usr/bin/env bash
# BillDog API — Auth Admin (cURL helper functions)
# Usage: source curl/env.sh && source curl/auth-admin.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /manage-jwt-templates — List, upsert, delete or preview the extra claims a session token carries
billdog_managejwttemplates() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-jwt-templates" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_SECRET_KEY}" \
    -d '{
    "action": "list",
    "name": "Pro Monthly",
    "claims": {},
    "ttl_seconds": 1
  }'
}
