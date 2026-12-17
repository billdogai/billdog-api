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
    "userId": "example",
    "token": "bd_tok_example",
    "platform": "ios",
    "web_push_keys": {
      "p256dh": "example",
      "auth": "example",
      "vapid": "example"
    }
  }'
}

# POST /unregister-device-token — Deactivate a push token in the key's project
billdog_unregisterdevicetoken() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/unregister-device-token" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "token": "bd_tok_example",
    "platform": "ios"
  }'
}

# POST /revoke-device-key — Kill a copied device key (project secret key only)
billdog_revokedevicekey() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/revoke-device-key" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "device_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000"
  }'
}

# POST /set-device-identifiers — Store advertising identifiers and tracking consent status
billdog_setdeviceidentifiers() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/set-device-identifiers" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "user_id": "00000000-0000-0000-0000-000000000001",
    "platform": "ios",
    "project_id": "00000000-0000-0000-0000-000000000000",
    "idfa": "example",
    "idfv": "example",
    "att_status": "example",
    "advertising_id": "00000000-0000-0000-0000-000000000001",
    "android_id": "00000000-0000-0000-0000-000000000001"
  }'
}
