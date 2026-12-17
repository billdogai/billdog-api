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
    "metric": "totals",
    "range": {
      "start": "2026-01-01T00:00:00Z",
      "end": "2026-01-01T00:00:00Z",
      "granularity": "day",
      "compare_to": "previous_period"
    },
    "dims": [],
    "filters": {},
    "environment": "production",
    "property_filters": [
      {
        "dim": "example",
        "op": "eq",
        "value": "pro",
        "values": [
          {}
        ]
      }
    ],
    "series": [
      {
        "name": "Pro Monthly",
        "aggregation": {
          "type": "total",
          "property": "example",
          "group_type": "organization"
        },
        "event_name": "paywall_viewed"
      }
    ],
    "formula": "example"
  }'
}
