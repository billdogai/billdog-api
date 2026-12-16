#!/usr/bin/env bash
# BillDog API — Devices (cURL helper functions)
# Usage: source curl/env.sh && source curl/devices.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /register-device-token — Bind an APNs / FCM push token to the proven customer
billdog_registerdevicetoken() {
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
}

# POST /unregister-device-token — Deactivate a push token in the key's project
billdog_unregisterdevicetoken() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/unregister-device-token" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "token": "string",
    "platform": "ios"
  }'
}

# POST /revoke-device-key — Kill a copied device key (project secret key only)
billdog_revokedevicekey() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/revoke-device-key" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "device_id": "string"
  }'
}

# POST /set-device-identifiers — Store advertising identifiers and tracking consent status
billdog_setdeviceidentifiers() {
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
}
