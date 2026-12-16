#!/usr/bin/env bash
# BillDog API — Experiments (cURL helper functions)
# Usage: source curl/env.sh && source curl/experiments.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /experiment-config — Assign variant allocations and variables for user
billdog_getexperimentconfig() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/experiment-config" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "user_id": "string",
    "attributes": {},
    "groups": {},
    "country": "string",
    "platform": "string",
    "app_version": "string",
    "sdk_version": "string"
  }'
}

# POST /experiment-event — Track exposure or conversion for experiment
billdog_recordexperimentevent() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/experiment-event" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "experiment_id": "00000000-0000-0000-0000-000000000000",
    "variant_id": "00000000-0000-0000-0000-000000000000",
    "user_id": "string",
    "event_type": "impression",
    "value": 9.99,
    "metadata": {}
  }'
}
