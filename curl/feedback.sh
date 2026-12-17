#!/usr/bin/env bash
# BillDog API — Feedback (cURL helper functions)
# Usage: source curl/env.sh && source curl/feedback.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /feedback — Submit customer feedback or support ticket
billdog_submitfeedback() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/feedback" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "message": "Thanks for trying BillDog!",
    "email": "user@example.com",
    "category": "general",
    "metadata": {},
    "distinct_id": "usr_01j9example",
    "session_id": "00000000-0000-0000-0000-000000000002"
  }'
}
