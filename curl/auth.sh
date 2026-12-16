#!/usr/bin/env bash
# BillDog API — Auth (cURL helper functions)
# Usage: source curl/env.sh && source curl/auth.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /auth-config — What this project requires before a sign-up is accepted
billdog_authconfig() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-config" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{}'
}

# POST /auth-sign-up — Begin a sign-up
billdog_authsignup() {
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
}

# POST /auth-prepare — Send a one-time code
billdog_authprepare() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-prepare" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "identifier": "string",
    "identifier_kind": "email",
    "purpose": "sign_in"
  }'
}

# POST /auth-attempt — Submit a factor
billdog_authattempt() {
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
}

# POST /auth-token — Refresh a session
billdog_authrefreshtoken() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-token" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "string",
    "jwt_template": "string"
  }'
}

# POST /auth-revoke — Sign out
billdog_authrevoke() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-revoke" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "string",
    "scope": "this",
    "session_id": "00000000-0000-0000-0000-000000000000"
  }'
}

# POST /auth-sessions — List a user's sessions
billdog_authlistsessions() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sessions" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "string"
  }'
}

# POST /auth-introspect — Is this token live right now?
billdog_authintrospect() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-introspect" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "token": "string"
  }'
}

# GET /auth-jwks — Public keys for offline verification
billdog_authjwks() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-jwks?project_id=00000000-0000-0000-0000-000000000000"
}

# POST /auth-set-password — Set a password — by reset code, or as a signed-in change
billdog_authsetpassword() {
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
}

# POST /auth-account — The signed-in user's own account view
billdog_authaccount() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-account" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "string"
  }'
}

# POST /auth-user-factors — Manage second factors
billdog_authuserfactors() {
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
}

# POST /auth-passkey — WebAuthn registration, sign-in and removal
billdog_authpasskey() {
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
}

# POST /auth-org — Organizations, members, invitations and domains
billdog_authorganizations() {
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
}

# POST /auth-oauth-verify — Exchange a provider token for a session
billdog_authoauthverify() {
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
}

# POST /auth-oauth-start — Begin a redirect sign-in (PKCE)
billdog_authoauthstart() {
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
}

# POST /auth-oauth-callback — Complete a redirect sign-in
billdog_authoauthcallback() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-oauth-callback" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "code": "string",
    "state": "string",
    "client_verifier": "string",
    "invitation_token": "string"
  }'
}

# POST /auth-sso-start — Route a work email to its enterprise connection
billdog_authssostart() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-start" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "email": "user@example.com",
    "redirect_uri": "https://example.com",
    "jwt_template": "string"
  }'
}

# POST /auth-sso-callback — Complete an OIDC enterprise sign-in
billdog_authssocallback() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-callback" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "code": "string",
    "state": "string"
  }'
}

# POST /auth-sso-acs/{connection_id} — SAML assertion consumer service
billdog_authsamlacs() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-acs/00000000-0000-0000-0000-000000000000"
}

# GET /auth-sso-acs/{connection_id}/metadata — SP metadata for the IdP
billdog_authsamlmetadata() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-acs/00000000-0000-0000-0000-000000000000/metadata"
}

# POST /auth-account-delete — Erase the signed-in user's account (Apple 5.1.1(v) & GDPR)
billdog_authaccountdelete() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-account-delete" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}
