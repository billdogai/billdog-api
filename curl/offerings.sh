#!/usr/bin/env bash
# BillDog API — Offerings (cURL helper functions)
# Usage: source curl/env.sh && source curl/offerings.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# POST /list-offerings — List all offerings for a project
billdog_listofferings() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-offerings" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "limit": 20,
    "offset": 0,
    "is_current": true,
    "is_default": true,
    "identifier": "pro_monthly",
    "expand": "packages"
  }'
}

# POST /create-offering — Create a new offering
billdog_createoffering() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/create-offering" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "identifier": "pro_monthly",
    "display_name": "Pro Monthly",
    "description": "Unlock all Pro features",
    "metadata": {},
    "notes": "Internal rollout note",
    "is_current": false,
    "is_default": false,
    "wall_id": "00000000-0000-0000-0000-000000000000"
  }'
}

# POST /update-offering — Update an existing offering
billdog_updateoffering() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/update-offering" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "offering_id": "00000000-0000-0000-0000-000000000000",
    "display_name": "Pro Monthly",
    "description": "Unlock all Pro features",
    "notes": "Internal rollout note",
    "metadata": {},
    "is_current": true,
    "is_default": true
  }'
}

# POST /delete-offering — Delete an offering
billdog_deleteoffering() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/delete-offering" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "offering_id": "00000000-0000-0000-0000-000000000000"
  }'
}

# POST /list-offering-packages — List packages for an offering
billdog_listofferingpackages() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-offering-packages" \
    -H "Content-Type: application/json" \
    -d '{
    "api_key": "'"${BILLDOG_API_KEY}"'",
    "offering_id": "00000000-0000-0000-0000-000000000000",
    "limit": 20,
    "offset": 0,
    "expand": "packages"
  }'
}

# POST /manage-offering-packages — Add, update, remove or reorder an offering's packages
billdog_manageofferingpackages() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-offering-packages" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "offering_id": "00000000-0000-0000-0000-000000000000",
    "action": "add",
    "package_id": "00000000-0000-0000-0000-000000000000",
    "product_id": "00000000-0000-0000-0000-000000000000",
    "package_identifier": "example",
    "position": 9.99,
    "metadata": {},
    "app_store_promo_offer_id": "00000000-0000-0000-0000-000000000001"
  }'
}

# POST /check-offering-version — Check if offering has updates
billdog_checkofferingversion() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/check-offering-version" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "offering_identifier": "example",
    "current_offering_version": 9.99,
    "current_paywall_version": 9.99
  }'
}

# POST /list-placements — List all placements for a project
billdog_listplacements() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/list-placements" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "limit": 20,
    "offset": 0,
    "expand": "offerings"
  }'
}

# POST /manage-placement — Create, update or delete a placement, or set its offerings
billdog_manageplacement() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/manage-placement" \
    -H "Content-Type: application/json" \
    -H "X-BillDog-API-Key: ${BILLDOG_API_KEY}" \
    -d '{
    "action": "create",
    "placement_id": "00000000-0000-0000-0000-000000000000",
    "identifier": "pro_monthly",
    "display_name": "Pro Monthly",
    "description": "Unlock all Pro features",
    "metadata": {},
    "offering_ids": [
      "00000000-0000-0000-0000-000000000000"
    ]
  }'
}
