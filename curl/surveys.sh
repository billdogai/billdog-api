#!/usr/bin/env bash
# BillDog API — Surveys (cURL helper functions)
# Usage: source curl/env.sh && source curl/surveys.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /bdsurvey-fetch — Fetch survey config with eligibility targeting
billdog_bdsurveyfetch() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-fetch" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "survey_id": "00000000-0000-0000-0000-000000000000",
    "collector_id": "00000000-0000-0000-0000-000000000000",
    "collector_type": "string",
    "customer_id": "string",
    "anonymous_id": "string",
    "country": "string"
  }'
}

# POST /bdsurvey-submit — Record user survey response state
billdog_bdsurveysubmit() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-submit" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "survey_id": "00000000-0000-0000-0000-000000000000",
    "action": "submit",
    "collector_id": "00000000-0000-0000-0000-000000000000",
    "collector_type": "string",
    "respondent_id": "00000000-0000-0000-0000-000000000000",
    "answers": [
      {
        "question_id": "00000000-0000-0000-0000-000000000000",
        "choice_id": "00000000-0000-0000-0000-000000000000",
        "answer_text": "string",
        "answer_number": 9.99,
        "answer_json": "string"
      }
    ],
    "context": {}
  }'
}

# POST /bdsurvey-list — Retrieve active surveys mapping targeted users
billdog_bdsurveylist() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-list" \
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

# POST /bdsurvey-manifest — Retrieve eligible survey IDs for client disk caching
billdog_bdsurveymanifest() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-manifest" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "user_id": "string",
    "app_user_id": "string",
    "anonymous_id": "string"
  }'
}
