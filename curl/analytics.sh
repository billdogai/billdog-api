#!/usr/bin/env bash
# BillDog API — Analytics (cURL helper functions)
# Usage: source curl/env.sh && source curl/analytics.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /public-analytics-api — Query project analytics via a public BI connector endpoint
billdog_querypublicanalytics() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/public-analytics-api" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer ${BILLDOG_ANALYTICS_KEY}" \
    -d '{
    "source": "events",
    "metric": "count",
    "range": {
      "preset": "30d"
    },
    "dims": [
      "event_name"
    ],
    "environment": "live"
  }'
}
