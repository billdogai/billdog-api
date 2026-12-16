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
        "event_name": "string",
        "name": "string",
        "event_timestamp": "string",
        "timestamp": "string",
        "properties": {},
        "session_id": "string"
      }
    ],
    "meta": {},
    "sent_at": "string",
    "platform": "string",
    "sdk_version": "string",
    "consent": {}
  }'
}

# POST /errors — Record one captured exception, grouped into an issue
billdog_captureerror() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/errors" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "error_name": "string",
    "message": "string",
    "stack_trace": [],
    "release": "",
    "environment": "string",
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
    "release": "string",
    "file_name": "string",
    "sourcemap": "string"
  }'
}

# POST /groups — Store a group's properties for group (B2B) analytics
billdog_setgroup() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/groups" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "group_type": "string",
    "group_key": "string",
    "properties": {}
  }'
}

# POST /llm/trace — Record one LLM call (a span of a trace) for LLM observability
billdog_tracellmcall() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/llm/trace" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "traceId": "string",
    "spanId": "string",
    "model": "string",
    "inputText": "string",
    "outputText": "string",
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
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/llm/prompts/string" \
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
    "customerId": "string",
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
    "session_token": "string",
    "platform": "web",
    "started_at": "string",
    "ended_at": "string",
    "event_count": 1,
    "events": [
      {}
    ],
    "project_id": "string",
    "customer_id": "string",
    "anonymous_id": "string",
    "sdk_version": "string",
    "user_agent": "string",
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
    "action_type": "string",
    "action_config": "string",
    "status": "started",
    "paywall_id": "00000000-0000-0000-0000-000000000000",
    "survey_id": "00000000-0000-0000-0000-000000000000",
    "user_id": "string",
    "error": "string"
  }'
}

# POST /trigger-inapp-message — Check and track trigger states for in-app messaging
billdog_triggerinappmessage() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/trigger-inapp-message" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "check",
    "user_profile_id": "string",
    "trigger_id": "string",
    "event_name": "string",
    "event_properties": {},
    "screen_name": "string",
    "session_id": "string"
  }'
}
