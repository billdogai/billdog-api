#!/usr/bin/env bash
# BillDog API — Notifications (cURL helper functions)
# Usage: source curl/env.sh && source curl/notifications.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /update-subscription-notification — Update scheduled, sent, or cancelled local subscription notification status
billdog_updatesubscriptionnotification() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/update-subscription-notification" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "subscription_id": "00000000-0000-0000-0000-000000000000",
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "notification_scheduled_at": "example",
    "notification_sent_at": "example",
    "notification_cancelled_at": "example"
  }'
}
