# BillDog API — cURL Reference & Shell Collection

Base URL: `https://api.billdog.io/v1`

## Quick Start

```bash
cp curl/env.sh.example curl/env.sh
# Edit curl/env.sh with your bd_public_... or bd_secret_... key
source curl/env.sh
source curl/offerings.sh
billdog_list_offerings
```

## Endpoints by Category

- [Auth](#auth) (`curl/auth.sh` — 22 endpoints)
- [Auth Admin](#auth-admin) (`curl/auth-admin.sh` — 5 endpoints)
- [SCIM](#scim) (`curl/scim.sh` — 15 endpoints)
- [Admin](#admin) (`curl/admin.sh` — 4 endpoints)
- [Events](#events) (`curl/events.sh` — 10 endpoints)
- [Paywalls](#paywalls) (`curl/paywalls.sh` — 9 endpoints)
- [Feedback](#feedback) (`curl/feedback.sh` — 1 endpoints)
- [Notifications](#notifications) (`curl/notifications.sh` — 1 endpoints)
- [Billing](#billing) (`curl/billing.sh` — 1 endpoints)
- [Analytics](#analytics) (`curl/analytics.sh` — 1 endpoints)
- [Customer](#customer) (`curl/customer.sh` — 20 endpoints)
- [Experiments](#experiments) (`curl/experiments.sh` — 2 endpoints)
- [Feature Flags](#feature-flags) (`curl/feature-flags.sh` — 1 endpoints)
- [Purchases](#purchases) (`curl/purchases.sh` — 24 endpoints)
- [Offerings](#offerings) (`curl/offerings.sh` — 9 endpoints)
- [Devices](#devices) (`curl/devices.sh` — 4 endpoints)
- [Customers](#customers) (`curl/customers.sh` — 3 endpoints)
- [Surveys](#surveys) (`curl/surveys.sh` — 4 endpoints)
- [Placements](#placements) (`curl/placements.sh` — 1 endpoints)

## Auth

### `POST /auth-config` — What this project requires before a sign-up is accepted

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-config" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{}'
```

### `POST /auth-sign-up` — Begin a sign-up

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sign-up" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "identifier": "string",
  "identifier_kind": "email",
  "password": "string",
  "invitation_token": "string",
  "captcha_token": "string"
}'
```

### `POST /auth-prepare` — Send a one-time code

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-prepare" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "identifier": "string",
  "identifier_kind": "email",
  "purpose": "sign_in"
}'
```

### `POST /auth-attempt` — Submit a factor

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-attempt" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "strategy": "password",
  "identifier": "string",
  "identifier_kind": "email",
  "password": "string",
  "code": "string",
  "mfa_token": "string",
  "jwt_template": "string"
}'
```

### `POST /auth-token` — Refresh a session

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-token" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "refresh_token": "string",
  "jwt_template": "string"
}'
```

### `POST /auth-revoke` — Sign out

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-revoke" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "refresh_token": "string",
  "scope": "this",
  "session_id": "00000000-0000-0000-0000-000000000000"
}'
```

### `POST /auth-sessions` — List a user's sessions

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sessions" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "refresh_token": "string"
}'
```

### `POST /auth-introspect` — Is this token live right now?

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-introspect" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "token": "string"
}'
```

### `GET /auth-jwks` — Public keys for offline verification

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-jwks?project_id=00000000-0000-0000-0000-000000000000"
```

### `POST /auth-set-password` — Set a password — by reset code, or as a signed-in change

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-set-password" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "mode": "reset",
  "identifier": "string",
  "identifier_kind": "email",
  "code": "string",
  "new_password": "string"
}'
```

### `POST /auth-account` — The signed-in user's own account view

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-account" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "refresh_token": "string"
}'
```

### `POST /auth-user-factors` — Manage second factors

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-user-factors" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "action": "list",
  "refresh_token": "string",
  "factor_id": "00000000-0000-0000-0000-000000000000",
  "code": "string",
  "issuer": "string"
}'
```

### `POST /auth-passkey` — WebAuthn registration, sign-in and removal

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-passkey" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "action": "register-begin",
  "refresh_token": "string",
  "credential_id": "string",
  "attestation_object": "string",
  "authenticator_data": "string",
  "client_data_json": "string",
  "signature": "string"
}'
```

### `POST /auth-org` — Organizations, members, invitations and domains

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-org" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "action": "create",
  "refresh_token": "string",
  "organization_id": "00000000-0000-0000-0000-000000000000",
  "name": "string",
  "slug": "string",
  "logo_url": "https://example.com",
  "metadata": {},
  "user_id": "00000000-0000-0000-0000-000000000000"
}'
```

### `POST /auth-oauth-verify` — Exchange a provider token for a session

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-oauth-verify" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "provider": "google",
  "id_token": "string",
  "access_token": "string",
  "invitation_token": "string",
  "jwt_template": "string",
  "given_name": "string",
  "family_name": "string"
}'
```

### `POST /auth-oauth-start` — Begin a redirect sign-in (PKCE)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-oauth-start" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "provider": "google",
  "client_challenge": "string",
  "redirect_uri": "https://example.com",
  "native_return_uri": "string",
  "jwt_template": "string"
}'
```

### `POST /auth-oauth-callback` — Complete a redirect sign-in

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-oauth-callback" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "code": "string",
  "state": "string",
  "client_verifier": "string",
  "invitation_token": "string"
}'
```

### `POST /auth-sso-start` — Route a work email to its enterprise connection

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-start" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "email": "user@example.com",
  "redirect_uri": "https://example.com",
  "jwt_template": "string"
}'
```

### `POST /auth-sso-callback` — Complete an OIDC enterprise sign-in

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-callback" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "code": "string",
  "state": "string"
}'
```

### `POST /auth-sso-acs/{connection_id}` — SAML assertion consumer service

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-acs/00000000-0000-0000-0000-000000000000"
```

### `GET /auth-sso-acs/{connection_id}/metadata` — SP metadata for the IdP

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-acs/00000000-0000-0000-0000-000000000000/metadata"
```

### `POST /auth-account-delete` — Erase the signed-in user's account (Apple 5.1.1(v) & GDPR)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-account-delete" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
```

## Auth Admin

### `POST /manage-auth-settings` — Project auth settings, SSO connections, SCIM tokens and signing keys

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-auth-settings" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
  -d '{
  "project_id": "00000000-0000-0000-0000-000000000000",
  "action": "get",
  "environment": "sandbox",
  "connection_id": "00000000-0000-0000-0000-000000000000",
  "connection": {
    "name": "string",
    "kind": "oidc",
    "id": "00000000-0000-0000-0000-000000000000",
    "enabled": true,
    "allow_idp_initiated": true,
    "organization_id": "00000000-0000-0000-0000-000000000000",
    "sso_return_origin": "string",
    "oidc_issuer": "string"
  },
  "key_id": "00000000-0000-0000-0000-000000000000",
  "hosted_label": "string",
  "force_rename": true
}'
```

### `POST /manage-jwt-templates` — List, upsert, delete or preview the extra claims a session token carries

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-jwt-templates" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_SECRET_KEY}" \
  -d '{
  "action": "list",
  "name": "string",
  "claims": {},
  "ttl_seconds": 1
}'
```

### `POST /auth-provision-keys` — Provision or rotate signing keys

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-provision-keys" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
  -d '{
  "project_id": "00000000-0000-0000-0000-000000000000",
  "action": "provision",
  "environment": "sandbox"
}'
```

### `POST /auth-import` — Import users from Clerk, Auth0 or Firebase

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-import" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
  -d '{
  "action": "begin",
  "project_id": "00000000-0000-0000-0000-000000000000",
  "environment": "sandbox",
  "source": "clerk",
  "job_id": "00000000-0000-0000-0000-000000000000",
  "total_rows": 1,
  "users": [
    {}
  ],
  "hash_config": {}
}'
```

### `POST /auth-impersonate` — Act as a user, for support

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-impersonate" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
  -d '{
  "project_id": "00000000-0000-0000-0000-000000000000",
  "user_id": "00000000-0000-0000-0000-000000000000",
  "reason": "string",
  "environment": "sandbox"
}'
```

## SCIM

### `GET /scim-v2/Users` — List or filter provisioned users

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `POST /scim-v2/Users` — Provision a user

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `GET /scim-v2/Users/{id}` — Read one provisioned user

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `PUT /scim-v2/Users/{id}` — Replace a user

```bash
curl -sS -X PUT "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `PATCH /scim-v2/Users/{id}` — Update or deactivate a user

```bash
curl -sS -X PATCH "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `DELETE /scim-v2/Users/{id}` — Deprovision a user

```bash
curl -sS -X DELETE "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `GET /scim-v2/Groups` — List directory groups

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `POST /scim-v2/Groups` — Mirror a directory group

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `GET /scim-v2/Groups/{id}` — Read one group with its members

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `PUT /scim-v2/Groups/{id}` — Replace a group's name and members

```bash
curl -sS -X PUT "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `PATCH /scim-v2/Groups/{id}` — Rename a group or change its members

```bash
curl -sS -X PATCH "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `DELETE /scim-v2/Groups/{id}` — Remove a group

```bash
curl -sS -X DELETE "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/string" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `GET /scim-v2/ResourceTypes` — The SCIM resource types served (User, Group)

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/ResourceTypes" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `GET /scim-v2/Schemas` — The SCIM schemas served

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Schemas" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

### `GET /scim-v2/ServiceProviderConfig` — Advertised SCIM capabilities

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/ServiceProviderConfig" \
  -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
```

## Admin

### `POST /sdk-config` — Get remote project-level configuration for SDKs

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-config" \
  -H "X-BillDog-API-Key: ${BILLDOG_SECRET_KEY}"
```

### `POST /sdk-renderer-version` — Fetch renderer version info for SDK updates

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-renderer-version" \
  -H "Content-Type: application/json" \
  -d '{
  "platform": "android"
}'
```

### `POST /validate-api-key` — Validate API key

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/validate-api-key" \
  -H "Content-Type: application/json" \
  -d '{}'
```

### `GET /health-check` — Check API health status

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/health-check"
```

## Events

### `POST /ingest-events` — Batch ingest multiple analytics and paywall events

```bash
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
```

### `POST /errors` — Record one captured exception, grouped into an issue

```bash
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
```

### `POST /upload-sourcemap` — Upload a release's source map so error stacks are readable

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/upload-sourcemap" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "release": "string",
  "file_name": "string",
  "sourcemap": "string"
}'
```

### `POST /groups` — Store a group's properties for group (B2B) analytics

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/groups" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "group_type": "string",
  "group_key": "string",
  "properties": {}
}'
```

### `POST /llm/trace` — Record one LLM call (a span of a trace) for LLM observability

```bash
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
```

### `GET /llm/prompts/{name}` — Fetch a prompt template from the dashboard's prompt store

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/llm/prompts/string" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
```

### `POST /record-campaign-event` — Track conversion funnel metrics for marketing campaigns

```bash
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
```

### `POST /record-session-replay` — Ingest session replay events/attachments from clients

```bash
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
```

### `POST /track-paywall-action` — Ingest status logs for paywall user interactions

```bash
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
```

### `POST /trigger-inapp-message` — Check and track trigger states for in-app messaging

```bash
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
```

## Paywalls

### `POST /list-walls` — List active paywalls for a project

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-walls" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{}'
```

### `POST /fetch-wall` — Fetch paywall configuration

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-wall" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "wall_identifier": "string"
}'
```

### `POST /fetch-paywall` — Fetch one named paywall

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-paywall" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "paywall_identifier": "string",
  "paywall_id": "00000000-0000-0000-0000-000000000000",
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "country": "string",
  "platform": "string"
}'
```

### `POST /fetch-paywall-draft` — Fetch a paywall's draft configuration (preview tooling)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/fetch-paywall-draft" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "paywall_identifier": "string",
  "platform": "string"
}'
```

### `POST /list-paywalls` — List the project's active paywalls (metadata only)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-paywalls" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{}'
```

### `GET /get-preview-paywall` — Resolve a paywall preview link (QR code / share link) by its token

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-preview-paywall?token=string"
```

### `POST /get-preview-paywall` — Preview a wall from the dashboard

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-preview-paywall" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
  -d '{
  "wall_id": "string",
  "identifier": "string",
  "platform": "string",
  "draft": true
}'
```

### `POST /check-wall-version` — Check if paywall has updates

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-wall-version" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "paywall_identifier": "string",
  "current_version": 9.99
}'
```

### `POST /execute-paywall-action` — Securely execute server-side tap actions

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/execute-paywall-action" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string",
  "paywall_id": "00000000-0000-0000-0000-000000000000",
  "component_id": "string",
  "action_type": "grant_currency",
  "idempotency_key": "string",
  "metadata": {}
}'
```

## Feedback

### `POST /feedback` — Submit customer feedback or support ticket

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/feedback" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "message": "string",
  "email": "string",
  "category": "general",
  "metadata": {},
  "distinct_id": "string",
  "session_id": "string"
}'
```

## Notifications

### `POST /update-subscription-notification` — Update scheduled, sent, or cancelled local subscription notification status

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/update-subscription-notification" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "subscription_id": "00000000-0000-0000-0000-000000000000",
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "notification_scheduled_at": "string",
  "notification_sent_at": "string",
  "notification_cancelled_at": "string"
}'
```

## Billing

### `POST /create-stripe-portal-session` — Create a Stripe customer billing portal session link

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/create-stripe-portal-session" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "customer_id": "string",
  "return_url": "https://example.com",
  "project_id": "00000000-0000-0000-0000-000000000000"
}'
```

## Analytics

### `POST /public-analytics-api` — Query project analytics via a public BI connector endpoint

```bash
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
      "dim": "string",
      "op": "eq",
      "value": "string",
      "values": [
        {}
      ]
    }
  ],
  "series": [
    {
      "name": "string",
      "aggregation": {
        "type": "total",
        "property": "string",
        "group_type": "string"
      },
      "event_name": "string"
    }
  ],
  "formula": "string"
}'
```

## Customer

### `POST /promote-entitlement` — Manually grant or revoke promotional entitlements

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/promote-entitlement" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string",
  "entitlement_identifier": "string",
  "action": "grant",
  "expires_at": "2026-01-01T00:00:00Z",
  "reason": "string"
}'
```

### `POST /compute-entitlements` — Retrieve consolidated entitlement grants and subscription statuses for customer

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/compute-entitlements" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string"
}'
```

### `POST /set-customer-attributes` — Update core billing database contact details for customer

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/set-customer-attributes" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string",
  "attributes": {
    "email": "string",
    "phoneNumber": "string",
    "displayName": "string",
    "custom": {}
  }
}'
```

### `POST /get-customer-info` — The customer's subscriptions, entitlements, contact fields and attribution

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-customer-info" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string"
}'
```

### `POST /check-entitlement` — Does this customer hold this entitlement

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-entitlement" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "entitlement_identifier": "string",
  "app_user_id": "string"
}'
```

### `POST /check-pending-actions` — Claim the journey actions queued for the caller

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-pending-actions" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string"
}'
```

### `POST /complete-pending-action` — Report the outcome of a queued journey action

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/complete-pending-action" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "action_id": "00000000-0000-0000-0000-000000000000",
  "result": "string",
  "metadata": {},
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string"
}'
```

### `POST /discover-segments` — Discover behavioural segments in the project's customers

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/discover-segments" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "project_id": "00000000-0000-0000-0000-000000000000",
  "force_refresh": false
}'
```

### `POST /virtual-currency` — Virtual currency balances, transactions and adjustments (path-routed)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "currency_id": "string",
  "currency_code": "string",
  "transaction_type": "grant",
  "type": "EARN"
}'
```

### `GET /virtual-currency/currencies` — List the project's currencies

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/currencies" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
```

### `GET /virtual-currency/currencies/{id}` — One currency, with its circulation stats

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/currencies/string" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
```

### `GET /virtual-currency/balances` — A customer's balances (query string)

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/balances" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
```

### `POST /virtual-currency/balances` — A customer's balances (JSON body, as the SDKs send it)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/balances" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "currency_id": "string"
}'
```

### `POST /virtual-currency/transactions` — Grant or spend currency for a customer

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/transactions" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "amount": 1,
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "currency_id": "string",
  "currency_code": "string",
  "type": "EARN",
  "transaction_type": "grant"
}'
```

### `GET /virtual-currency/transactions/history` — A customer's transaction history (query string)

```bash
curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/transactions/history" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
```

### `POST /virtual-currency/transactions/history` — A customer's transaction history (JSON body, as the SDKs send it)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/transactions/history" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "currency_id": "string",
  "limit": 50
}'
```

### `POST /virtual-currency/adjustments` — Move several currencies for one customer, atomically

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/adjustments" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "legs": [
    {
      "currency_id": "string",
      "amount": 1
    }
  ],
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "reason": "string",
  "metadata": {},
  "idempotency_key": "string"
}'
```

### `POST /redeem-with-currency` — Spend virtual currency to grant a package's entitlements

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/redeem-with-currency" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "package_id": "00000000-0000-0000-0000-000000000000",
  "idempotency_key": "string",
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string"
}'
```

### `POST /sync-subscriber` — Set a customer's messaging channel preferences (and, server-side, contact profile)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sync-subscriber" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "external_id": "string",
  "email": "string",
  "phone_number": "string",
  "display_name": "string",
  "tags": [
    "string"
  ],
  "custom_attributes": {},
  "push_subscribed": true
}'
```

### `POST /restrict-user-access` — Restrict a customer's access (dashboard admin action)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/restrict-user-access" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
  -d '{
  "projectId": "00000000-0000-0000-0000-000000000000",
  "reason": "fraud_detected",
  "confirmedNotLegitimate": true,
  "confirmedDeleteMetadata": true,
  "appUserId": "string",
  "customerId": "00000000-0000-0000-0000-000000000000",
  "isSandbox": true,
  "notes": "string"
}'
```

## Experiments

### `POST /experiment-config` — Assign variant allocations and variables for user

```bash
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
```

### `POST /experiment-event` — Track exposure or conversion for experiment

```bash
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
```

## Feature Flags

### `POST /feature-flag-definitions` — Fetch raw flag criteria for local evaluation

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/feature-flag-definitions" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{}'
```

## Purchases

### `POST /redeem-purchase` — Redeem the token of a completed web checkout and grant its entitlements

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/redeem-purchase" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "token": "string",
  "app_user_id": "string",
  "device_id": "string",
  "platform": "string"
}'
```

### `POST /web-checkout-status` — How one web checkout of the proven customer stands

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/web-checkout-status" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "checkout_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "customer_id": "00000000-0000-0000-0000-000000000000"
}'
```

### `POST /generate-offer-signature` — Sign an App Store promotional offer for StoreKit

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/generate-offer-signature" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "product_id": "string",
  "offer_id": "string",
  "application_username": "string"
}'
```

### `POST /sdk-create-test-purchase` — Record a simulated Test Store purchase for a sandbox test user

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-create-test-purchase" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "product_id": "string",
  "scenario": "successful_purchase",
  "test_user_id": "string",
  "custom_attributes": {}
}'
```

### `POST /sdk-advance-time` — Move a sandbox test user's clock forward, renewing or expiring their test purchases

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-advance-time" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "duration_seconds": 9.99,
  "test_user_id": "string"
}'
```

### `POST /sdk-reset-time` — Reset a sandbox test user's clock to real time

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-reset-time" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "test_user_id": "string"
}'
```

### `POST /sdk-get-test-user` — Read a sandbox test user and their Test Store purchases

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-get-test-user" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "test_user_id": "default_test_user"
}'
```

### `POST /sdk-clear-purchases` — Delete a sandbox test user's Test Store purchase rows

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-clear-purchases" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "test_user_id": "default_test_user"
}'
```

### `POST /record-simulated-purchase` — Record a purchase made by the SDK's simulated store as a sandbox purchase

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/record-simulated-purchase" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "product_id": "string",
  "store": "app_store",
  "app_user_id": "string",
  "simulation_id": "00000000-0000-0000-0000-000000000000",
  "country": "string"
}'
```

### `POST /get-subscriptions` — Retrieve active subscriber subscriptions and entitlements

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-subscriptions" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string",
  "include_expired": false
}'
```

### `POST /process-purchase` — Record a store purchase (v1; maps onto the store-evidence ledger)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/process-purchase" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string",
  "platform": "ios",
  "receipt": "string",
  "product_identifier": "string",
  "currency": "string",
  "source": "INTERNAL",
  "app_account_token": "string",
  "presented_offering_id": "string",
  "presented_placement_id": "string"
}'
```

### `POST /record-store-evidence` — Post store purchase evidence (v2 purchase intake, up to 25 items)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/record-store-evidence" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "schema_version": 1,
  "app_user_id": "string",
  "sdk": {
    "platform": "ios",
    "version": "string"
  },
  "items": [
    {
      "client_entry_id": "00000000-0000-0000-0000-000000000000",
      "evidence": {
        "store": {},
        "transaction_id": {},
        "original_transaction_id": {},
        "product_id": {},
        "signed_transaction": {},
        "app_transaction": {},
        "quantity": {}
      },
      "intent": "purchase",
      "source": "INTERNAL",
      "trigger": "purchase",
      "finalization_owner": "billdog",
      "captured_at": "2026-01-01T00:00:00Z",
      "previous_app_user_id": "string",
      "attribution": {
        "presented_offering_id": "string",
        "presented_paywall_id": "string",
        "presented_placement_id": "string",
        "experiment_id": "string",
        "variant_id": "string"
      }
    }
  ]
}'
```

### `POST /restore-purchases` — Re-affirm a customer's grants and return them

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/restore-purchases" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string"
}'
```

### `POST /check-trial-eligibility` — Check customer trial eligibility

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-trial-eligibility" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "product_id": "string",
  "app_user_id": "string"
}'
```

### `POST /check-trial-eligibility-batch` — Check trial eligibility for multiple products

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-trial-eligibility-batch" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "product_ids": [
    "string"
  ],
  "app_user_id": "string"
}'
```

### `POST /check-upgrade-eligibility` — Check upgrade eligibility and preview proration

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-upgrade-eligibility" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "target_product_id": "string",
  "app_user_id": "string"
}'
```

### `POST /create-web-checkout` — Start a Stripe web checkout

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/create-web-checkout" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "source": "app_to_web",
  "product_id": "string",
  "checkout_token": "string",
  "project_id": "string",
  "customer_id": "string",
  "app_user_id": "string",
  "email": "user@example.com",
  "success_url": "string"
}'
```

### `POST /external-purchase-tokens` — Record store external purchase tokens

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/external-purchase-tokens" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "store": "app_store",
  "tokens": [
    "string"
  ],
  "program": "EXTERNAL_CONTENT_LINK",
  "region": "string",
  "customer_id": "string",
  "app_user_id": "string"
}'
```

### `POST /get-customer-subscriptions` — Retrieve a web buyer's purchases from a management link or checkout session

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-customer-subscriptions" \
  -H "Content-Type: application/json" \
  -d '{
  "token": "string",
  "session_id": "string"
}'
```

### `POST /set-customer-attribution` — Set attribution and campaign mapping details for a customer

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/set-customer-attribution" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "app_user_id": "string",
  "attribution": {
    "network": "string",
    "campaign": "string",
    "media_source": "string",
    "mediaSource": "string",
    "adGroup": "string",
    "creative": "string"
  }
}'
```

### `POST /upgrade-subscription` — Change the Stripe price of a customer's active web subscription

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/upgrade-subscription" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "new_price_id": "string",
  "web_purchase_id": "00000000-0000-0000-0000-000000000000",
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "current_price_id": "string",
  "proration_behavior": "create_prorations",
  "billing_cycle_anchor": "unchanged"
}'
```

### `POST /record-external-event` — Record non-revenue custom subscription state changes

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/record-external-event" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "user_id": "string",
  "original_transaction_id": "string",
  "event_type": "refund",
  "project_id": "00000000-0000-0000-0000-000000000000",
  "event_date": "string",
  "grace_period_expires_at": "string",
  "refunded_usd": 9.99
}'
```

### `POST /record-external-purchase` — Record a purchase from the merchant's server

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/record-external-purchase" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "user_id": "string",
  "transaction_id": "string",
  "product_id": "string",
  "purchase_date": "string",
  "project_id": "00000000-0000-0000-0000-000000000000",
  "provider": "string",
  "provider_product_id": "string",
  "transaction_type": "initial_purchase",
  "will_auto_renew": true,
  "grace_period_days": 1
}'
```

### `POST /import-store-subscribers` — Import existing App Store and Google Play subscribers from your server

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/import-store-subscribers" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "subscribers": [
    {
      "app_user_id": "string",
      "store": "app_store",
      "original_transaction_id": "string",
      "transaction_id": "string",
      "purchase_token": "string",
      "order_id": "string",
      "product_id": "string"
    }
  ]
}'
```

## Offerings

### `POST /list-offerings` — List all offerings for a project

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-offerings" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "limit": 20,
  "offset": 0,
  "is_current": true,
  "is_default": true,
  "identifier": "string",
  "expand": "string"
}'
```

### `POST /create-offering` — Create a new offering

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/create-offering" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "identifier": "string",
  "display_name": "string",
  "description": "string",
  "metadata": {},
  "notes": "string",
  "is_current": false,
  "is_default": false,
  "wall_id": "00000000-0000-0000-0000-000000000000"
}'
```

### `POST /update-offering` — Update an existing offering

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/update-offering" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "offering_id": "00000000-0000-0000-0000-000000000000",
  "display_name": "string",
  "description": "string",
  "notes": "string",
  "metadata": {},
  "is_current": true,
  "is_default": true
}'
```

### `POST /delete-offering` — Delete an offering

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/delete-offering" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "offering_id": "00000000-0000-0000-0000-000000000000"
}'
```

### `POST /list-offering-packages` — List packages for an offering

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-offering-packages" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "offering_id": "00000000-0000-0000-0000-000000000000",
  "limit": 20,
  "offset": 0,
  "expand": "string"
}'
```

### `POST /manage-offering-packages` — Add, update, remove or reorder an offering's packages

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-offering-packages" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "offering_id": "00000000-0000-0000-0000-000000000000",
  "action": "add",
  "package_id": "00000000-0000-0000-0000-000000000000",
  "product_id": "00000000-0000-0000-0000-000000000000",
  "package_identifier": "string",
  "position": 9.99,
  "metadata": {},
  "app_store_promo_offer_id": "string"
}'
```

### `POST /check-offering-version` — Check if offering has updates

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-offering-version" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "offering_identifier": "string",
  "current_offering_version": 9.99,
  "current_paywall_version": 9.99
}'
```

### `POST /list-placements` — List all placements for a project

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-placements" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "limit": 20,
  "offset": 0,
  "expand": "offerings"
}'
```

### `POST /manage-placement` — Create, update or delete a placement, or set its offerings

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-placement" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "action": "create",
  "placement_id": "00000000-0000-0000-0000-000000000000",
  "identifier": "string",
  "display_name": "string",
  "description": "string",
  "metadata": {},
  "offering_ids": [
    "00000000-0000-0000-0000-000000000000"
  ]
}'
```

## Devices

### `POST /register-device-token` — Bind an APNs / FCM push token to the proven customer

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/register-device-token" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "userId": "string",
  "token": "string",
  "platform": "ios",
  "web_push_keys": {
    "p256dh": "string",
    "auth": "string",
    "vapid": "string"
  }
}'
```

### `POST /unregister-device-token` — Deactivate a push token in the key's project

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/unregister-device-token" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "token": "string",
  "platform": "ios"
}'
```

### `POST /revoke-device-key` — Kill a copied device key (project secret key only)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/revoke-device-key" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "device_id": "string"
}'
```

### `POST /set-device-identifiers` — Store advertising identifiers and tracking consent status

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/set-device-identifiers" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "user_id": "string",
  "platform": "ios",
  "project_id": "string",
  "idfa": "string",
  "idfv": "string",
  "att_status": "string",
  "advertising_id": "string",
  "android_id": "string"
}'
```

## Customers

### `POST /user-properties` — Apply operations to one person's profile properties

```bash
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
```

### `POST /check-user-access` — Assess user access restriction status

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-user-access" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "appUserId": "string",
  "customer_id": "string"
}'
```

### `POST /feature-flags/evaluate` — Evaluate active feature flags for a user

```bash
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
```

## Surveys

### `POST /bdsurvey-fetch` — Fetch survey config with eligibility targeting

```bash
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
```

### `POST /bdsurvey-submit` — Record user survey response state

```bash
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
```

### `POST /bdsurvey-list` — Retrieve active surveys mapping targeted users

```bash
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
```

### `POST /bdsurvey-manifest` — Retrieve eligible survey IDs for client disk caching

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/bdsurvey-manifest" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "user_id": "string",
  "app_user_id": "string",
  "anonymous_id": "string"
}'
```

## Placements

### `POST /get-wall-for-placement` — The one placement / offering delivery endpoint (hosted and headless)

```bash
curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-wall-for-placement" \
  -H "Content-Type: application/json" \
  -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
  -d '{
  "platform": "ios",
  "placement_identifier": "string",
  "render_mode": "hosted",
  "customer_id": "00000000-0000-0000-0000-000000000000",
  "app_user_id": "string",
  "country": "string",
  "app_version": "string"
}'
```
