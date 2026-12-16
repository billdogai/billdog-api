#!/usr/bin/env bash
# BillDog API — Customer (cURL helper functions)
# Usage: source curl/env.sh && source curl/customer.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /promote-entitlement — Manually grant or revoke promotional entitlements
billdog_promoteentitlement() {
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
}

# POST /compute-entitlements — Retrieve consolidated entitlement grants and subscription statuses for customer
billdog_computeentitlements() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/compute-entitlements" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "app_user_id": "string"
  }'
}

# POST /set-customer-attributes — Update core billing database contact details for customer
billdog_setcustomerattributes() {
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
}

# POST /get-customer-info — The customer's subscriptions, entitlements, contact fields and attribution
billdog_getcustomerinfo() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-customer-info" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "app_user_id": "string"
  }'
}

# POST /check-entitlement — Does this customer hold this entitlement
billdog_checkentitlement() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-entitlement" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "entitlement_identifier": "string",
    "app_user_id": "string"
  }'
}

# POST /check-pending-actions — Claim the journey actions queued for the caller
billdog_checkpendingactions() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-pending-actions" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "string"
  }'
}

# POST /complete-pending-action — Report the outcome of a queued journey action
billdog_completependingaction() {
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
}

# POST /user-properties — Apply operations to one person's profile properties
billdog_userproperties() {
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
}

# POST /discover-segments — Discover behavioural segments in the project's customers
billdog_discoversegments() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/discover-segments" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "project_id": "00000000-0000-0000-0000-000000000000",
    "force_refresh": false
  }'
}

# POST /virtual-currency — Virtual currency balances, transactions and adjustments (path-routed)
billdog_virtualcurrency() {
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
}

# GET /virtual-currency/currencies — List the project's currencies
billdog_listvirtualcurrencies() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/currencies" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}

# GET /virtual-currency/currencies/{id} — One currency, with its circulation stats
billdog_getvirtualcurrency() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/currencies/string" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}

# GET /virtual-currency/balances — A customer's balances (query string)
billdog_getvirtualcurrencybalancesquery() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/balances" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}

# POST /virtual-currency/balances — A customer's balances (JSON body, as the SDKs send it)
billdog_getvirtualcurrencybalances() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/balances" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "string",
    "currency_id": "string"
  }'
}

# POST /virtual-currency/transactions — Grant or spend currency for a customer
billdog_recordvirtualcurrencytransaction() {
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
}

# GET /virtual-currency/transactions/history — A customer's transaction history (query string)
billdog_getvirtualcurrencyhistoryquery() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/transactions/history" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}"
}

# POST /virtual-currency/transactions/history — A customer's transaction history (JSON body, as the SDKs send it)
billdog_getvirtualcurrencyhistory() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/virtual-currency/transactions/history" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "string",
    "currency_id": "string",
    "limit": 50
  }'
}

# POST /virtual-currency/adjustments — Move several currencies for one customer, atomically
billdog_applyvirtualcurrencyadjustments() {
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
}

# POST /redeem-with-currency — Spend virtual currency to grant a package's entitlements
billdog_redeemwithcurrency() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/redeem-with-currency" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "package_id": "00000000-0000-0000-0000-000000000000",
    "idempotency_key": "string",
    "customer_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "string"
  }'
}

# POST /check-user-access — Assess user access restriction status
billdog_checkuseraccess() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-user-access" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "appUserId": "string",
    "customer_id": "string"
  }'
}

# POST /sync-subscriber — Set a customer's messaging channel preferences (and, server-side, contact profile)
billdog_syncsubscriber() {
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
}
