#!/usr/bin/env bash
# BillDog API — Events (cURL helper functions)
# Usage: source curl/env.sh && source curl/events.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /ingest-events — Batch ingest multiple analytics and paywall events
billdog_ingestevents() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/ingest-events" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "events": [
      {
        "event_name": "paywall_viewed",
        "name": "Pro Monthly",
        "event_timestamp": "example",
        "timestamp": "example",
        "properties": {},
        "session_id": "00000000-0000-0000-0000-000000000002"
      }
    ],
    "meta": {},
    "sent_at": "example",
    "platform": "ios",
    "sdk_version": "1.1.0",
    "consent": {}
  }'
}

# POST /errors — Record one captured exception, grouped into an issue
billdog_captureerror() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/errors" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "error_name": "example",
    "message": "Thanks for trying BillDog!",
    "stack_trace": [],
    "release": "",
    "environment": "example",
    "properties": {},
    "device_info": {},
    "timestamp": "2026-01-01T00:00:00Z"
  }'
}

# POST /upload-sourcemap — Upload a release's source map so error stacks are readable
billdog_uploadsourcemap() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/upload-sourcemap" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "release": "example",
    "file_name": "example",
    "sourcemap": "example"
  }'
}

# POST /groups — Store a group's properties for group (B2B) analytics
billdog_setgroup() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/groups" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "group_type": "organization",
    "group_key": "example",
    "properties": {}
  }'
}

# POST /llm/trace — Record one LLM call (a span of a trace) for LLM observability
billdog_tracellmcall() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/llm/trace" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "traceId": "example",
    "spanId": "example",
    "model": "example",
    "inputText": "example",
    "outputText": "example",
    "parentSpanId": "",
    "promptTokens": 0,
    "completionTokens": 0,
    "durationMs": 0,
    "costUsd": 0,
    "properties": {}
  }'
}

# GET /llm/prompts/{name} — Fetch a prompt template from the dashboard's prompt store
billdog_getllmprompt() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/llm/prompts/Pro Monthly" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}

# POST /record-campaign-event — Track conversion funnel metrics for marketing campaigns
billdog_recordcampaignevent() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/record-campaign-event" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "campaignId": "00000000-0000-0000-0000-000000000000",
    "eventType": "impression",
    "customerId": "example",
    "revenueUsd": 9.99,
    "metadata": {}
  }'
}

# POST /record-session-replay — Ingest session replay events/attachments from clients
billdog_recordsessionreplay() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/record-session-replay" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "session_token": "bd_tok_example",
    "platform": "web",
    "started_at": "example",
    "ended_at": "example",
    "event_count": 1,
    "events": [
      {}
    ],
    "project_id": "00000000-0000-0000-0000-000000000000",
    "customer_id": "00000000-0000-0000-0000-000000000001",
    "anonymous_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
    "sdk_version": "1.1.0",
    "user_agent": "example",
    "chunk_index": 1
  }'
}

# POST /track-paywall-action — Ingest status logs for paywall user interactions
billdog_trackpaywallaction() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/track-paywall-action" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "project_id": "00000000-0000-0000-0000-000000000000",
    "action_type": "example",
    "action_config": "example",
    "status": "started",
    "paywall_id": "00000000-0000-0000-0000-000000000000",
    "survey_id": "00000000-0000-0000-0000-000000000000",
    "user_id": "00000000-0000-0000-0000-000000000001",
    "error": "example"
  }'
}

# POST /trigger-inapp-message — Check and track trigger states for in-app messaging
billdog_triggerinappmessage() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/trigger-inapp-message" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "check",
    "user_profile_id": "00000000-0000-0000-0000-000000000001",
    "trigger_id": "00000000-0000-0000-0000-000000000001",
    "event_name": "paywall_viewed",
    "event_properties": {},
    "screen_name": "example",
    "session_id": "00000000-0000-0000-0000-000000000002"
  }'
}
