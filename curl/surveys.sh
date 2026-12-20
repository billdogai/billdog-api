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
    "collector_type": "in_app",
    "customer_id": "user_42",
    "platform": "ios",
    "country": "US"
  }'
}

# POST /bdsurvey-submit — Record user survey response state
billdog_bdsurveysubmit() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-submit" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "submit",
    "survey_id": "srv_01JFD8V6Q9N4R2T7K1M3P5W8X0",
    "collector_type": "in_app",
    "respondent_id": "user_42",
    "answers": [
      {
        "question_id": "q_nps",
        "value": 9
      }
    ]
  }'
}

# POST /bdsurvey-list — Retrieve active surveys mapping targeted users
billdog_bdsurveylist() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-list" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "00000000-0000-0000-0000-000000000001",
    "anonymous_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
    "country": "US",
    "platform": "ios",
    "app_version": "2.4.0",
    "sdk_version": "1.1.0"
  }'
}

# POST /bdsurvey-manifest — Retrieve eligible survey IDs for client disk caching
billdog_bdsurveymanifest() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-manifest" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "user_id": "00000000-0000-0000-0000-000000000001",
    "app_user_id": "usr_01j9example",
    "anonymous_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000"
  }'
}
