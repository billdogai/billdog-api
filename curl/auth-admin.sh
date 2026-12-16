#!/usr/bin/env bash
# BillDog API — Auth Admin (cURL helper functions)
# Usage: source curl/env.sh && source curl/auth-admin.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /manage-auth-settings — Project auth settings, SSO connections, SCIM tokens and signing keys
billdog_manageauthsettings() {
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
}

# POST /manage-jwt-templates — List, upsert, delete or preview the extra claims a session token carries
billdog_managejwttemplates() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-jwt-templates" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_SECRET_KEY}" \
    -d '{
    "action": "list",
    "name": "string",
    "claims": {},
    "ttl_seconds": 1
  }'
}

# POST /auth-provision-keys — Provision or rotate signing keys
billdog_authprovisionkeys() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-provision-keys" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
    -d '{
    "project_id": "00000000-0000-0000-0000-000000000000",
    "action": "provision",
    "environment": "sandbox"
  }'
}

# POST /auth-import — Import users from Clerk, Auth0 or Firebase
billdog_authimport() {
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
}

# POST /auth-impersonate — Act as a user, for support
billdog_authimpersonate() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-impersonate" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer ${BILLDOG_BEARER_TOKEN}" \
    -d '{
    "project_id": "00000000-0000-0000-0000-000000000000",
    "user_id": "00000000-0000-0000-0000-000000000000",
    "reason": "string",
    "environment": "sandbox"
  }'
}
