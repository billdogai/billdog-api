#!/usr/bin/env bash
# BillDog API — Customers (cURL helper functions)
# Usage: source curl/env.sh && source curl/customers.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /user-properties — Apply operations to one person's profile properties
billdog_userproperties() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/user-properties" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "distinct_id": "string",
    "operations": [
      {
        "operation": "$set",
        "key": "string",
        "value": "string",
        "keys": [
          "string"
        ]
      }
    ],
    "project_id": "00000000-0000-0000-0000-000000000000"
  }'
}

# POST /check-user-access — Assess user access restriction status
billdog_checkuseraccess() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-user-access" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "appUserId": "string",
    "customer_id": "string"
  }'
}

# POST /feature-flags/evaluate — Evaluate active feature flags for a user
billdog_evaluatefeatureflags() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/feature-flags/evaluate" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "string",
    "anonymous_id": "string",
    "country": "string",
    "platform": "string",
    "app_version": "string",
    "sdk_version": "string"
  }'
}
