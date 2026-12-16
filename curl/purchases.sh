#!/usr/bin/env bash
# BillDog API — Purchases (cURL helper functions)
# Usage: source curl/env.sh && source curl/purchases.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /redeem-purchase — Redeem the token of a completed web checkout and grant its entitlements
billdog_redeempurchase() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/redeem-purchase" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "token": "string",
    "app_user_id": "string",
    "device_id": "string",
    "platform": "string"
  }'
}

# POST /web-checkout-status — How one web checkout of the proven customer stands
billdog_getwebcheckoutstatus() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/web-checkout-status" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "checkout_id": "00000000-0000-0000-0000-000000000000",
    "app_user_id": "string",
    "customer_id": "00000000-0000-0000-0000-000000000000"
  }'
}

# POST /generate-offer-signature — Sign an App Store promotional offer for StoreKit
billdog_generateoffersignature() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/generate-offer-signature" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "product_id": "string",
    "offer_id": "string",
    "application_username": "string"
  }'
}

# POST /sdk-create-test-purchase — Record a simulated Test Store purchase for a sandbox test user
billdog_sdkcreatetestpurchase() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-create-test-purchase" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "product_id": "string",
    "scenario": "successful_purchase",
    "test_user_id": "string",
    "custom_attributes": {}
  }'
}

# POST /sdk-advance-time — Move a sandbox test user's clock forward, renewing or expiring their test purchases
billdog_sdkadvancetime() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-advance-time" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "duration_seconds": 9.99,
    "test_user_id": "string"
  }'
}

# POST /sdk-reset-time — Reset a sandbox test user's clock to real time
billdog_sdkresettime() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-reset-time" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "test_user_id": "string"
  }'
}

# POST /sdk-get-test-user — Read a sandbox test user and their Test Store purchases
billdog_sdkgettestuser() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-get-test-user" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "test_user_id": "default_test_user"
  }'
}

# POST /sdk-clear-purchases — Delete a sandbox test user's Test Store purchase rows
billdog_sdkclearpurchases() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/sdk-clear-purchases" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "test_user_id": "default_test_user"
  }'
}

# POST /record-simulated-purchase — Record a purchase made by the SDK's simulated store as a sandbox purchase
billdog_recordsimulatedpurchase() {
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
}

# POST /get-subscriptions — Retrieve active subscriber subscriptions and entitlements
billdog_getsubscriptions() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-subscriptions" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "app_user_id": "string",
    "include_expired": false
  }'
}

# POST /process-purchase — Record a store purchase (v1; maps onto the store-evidence ledger)
billdog_processpurchase() {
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
}

# POST /record-store-evidence — Post store purchase evidence (v2 purchase intake, up to 25 items)
billdog_recordstoreevidence() {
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
}

# POST /restore-purchases — Re-affirm a customer's grants and return them
billdog_restorepurchases() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/restore-purchases" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "app_user_id": "string"
  }'
}

# POST /check-trial-eligibility — Check customer trial eligibility
billdog_checktrialeligibility() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-trial-eligibility" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "product_id": "string",
    "app_user_id": "string"
  }'
}

# POST /check-trial-eligibility-batch — Check trial eligibility for multiple products
billdog_checktrialeligibilitybatch() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-trial-eligibility-batch" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "product_ids": [
      "string"
    ],
    "app_user_id": "string"
  }'
}

# POST /check-upgrade-eligibility — Check upgrade eligibility and preview proration
billdog_checkupgradeeligibility() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-upgrade-eligibility" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "target_product_id": "string",
    "app_user_id": "string"
  }'
}

# POST /create-web-checkout — Start a Stripe web checkout
billdog_createwebcheckout() {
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
}

# POST /external-purchase-tokens — Record store external purchase tokens
billdog_recordexternalpurchasetokens() {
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
}

# POST /get-customer-subscriptions — Retrieve a web buyer's purchases from a management link or checkout session
billdog_getcustomersubscriptions() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/get-customer-subscriptions" \
    -H "Content-Type: application/json" \
    -d '{
    "token": "string",
    "session_id": "string"
  }'
}

# POST /set-customer-attribution — Set attribution and campaign mapping details for a customer
billdog_setcustomerattribution() {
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
}

# POST /upgrade-subscription — Change the Stripe price of a customer's active web subscription
billdog_upgradesubscription() {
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
}

# POST /record-external-event — Record non-revenue custom subscription state changes
billdog_recordexternalevent() {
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
}

# POST /record-external-purchase — Record a purchase from the merchant's server
billdog_recordexternalpurchase() {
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
}

# POST /import-store-subscribers — Import existing App Store and Google Play subscribers from your server
billdog_importstoresubscribers() {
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
}
