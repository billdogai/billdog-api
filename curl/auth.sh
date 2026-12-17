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
    "identifier": "pro_monthly",
    "identifier_kind": "email",
    "password": "CorrectHorseBatteryStaple1!",
    "invitation_token": "bd_inv_example",
    "captcha_token": "03AFcWeA_example_token"
  }'
}

# POST /auth-prepare — Send a one-time code
billdog_authprepare() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-prepare" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "identifier": "pro_monthly",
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
    "identifier": "pro_monthly",
    "identifier_kind": "email",
    "password": "CorrectHorseBatteryStaple1!",
    "code": "123456",
    "mfa_token": "bd_mfa_example",
    "jwt_template": "default"
  }'
}

# POST /auth-token — Refresh a session
billdog_authrefreshtoken() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-token" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "bd_rt_example",
    "jwt_template": "default"
  }'
}

# POST /auth-revoke — Sign out
billdog_authrevoke() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-revoke" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "bd_rt_example",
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
    "refresh_token": "bd_rt_example"
  }'
}

# POST /auth-introspect — Is this token live right now?
billdog_authintrospect() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-introspect" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "token": "bd_tok_example"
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
    "identifier": "pro_monthly",
    "identifier_kind": "email",
    "code": "123456",
    "new_password": "example"
  }'
}

# POST /auth-account — The signed-in user's own account view
billdog_authaccount() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-account" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "refresh_token": "bd_rt_example"
  }'
}

# POST /auth-user-factors — Manage second factors
billdog_authuserfactors() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-user-factors" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "list",
    "refresh_token": "bd_rt_example",
    "factor_id": "00000000-0000-0000-0000-000000000000",
    "code": "123456",
    "issuer": "example"
  }'
}

# POST /auth-passkey — WebAuthn registration, sign-in and removal
billdog_authpasskey() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-passkey" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "register-begin",
    "refresh_token": "bd_rt_example",
    "credential_id": "00000000-0000-0000-0000-000000000001",
    "attestation_object": "example",
    "authenticator_data": "example",
    "client_data_json": "example",
    "signature": "example"
  }'
}

# POST /auth-org — Organizations, members, invitations and domains
billdog_authorganizations() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-org" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "create",
    "refresh_token": "bd_rt_example",
    "organization_id": "00000000-0000-0000-0000-000000000000",
    "name": "Pro Monthly",
    "slug": "example",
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
    "id_token": "bd_tok_example",
    "access_token": "bd_tok_example",
    "invitation_token": "bd_inv_example",
    "jwt_template": "default",
    "given_name": "example",
    "family_name": "example"
  }'
}

# POST /auth-oauth-start — Begin a redirect sign-in (PKCE)
billdog_authoauthstart() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-oauth-start" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "provider": "google",
    "client_challenge": "example",
    "redirect_uri": "https://example.com",
    "native_return_uri": "https://example.com",
    "jwt_template": "default"
  }'
}

# POST /auth-oauth-callback — Complete a redirect sign-in
billdog_authoauthcallback() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-oauth-callback" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "code": "123456",
    "state": "st_01j9example",
    "client_verifier": "example",
    "invitation_token": "bd_inv_example"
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
    "jwt_template": "default"
  }'
}

# POST /auth-sso-callback — Complete an OIDC enterprise sign-in
billdog_authssocallback() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/auth-sso-callback" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "code": "123456",
    "state": "st_01j9example"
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
