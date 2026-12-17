#!/usr/bin/env bash
# BillDog API — SCIM (cURL helper functions)
# Usage: source curl/env.sh && source curl/scim.sh

BILLDOG_BASE_URL="${BILLDOG_BASE_URL:-https://api.billdog.io/v1}"

# GET /scim-v2/Users — List or filter provisioned users
billdog_scimlistusers() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# POST /scim-v2/Users — Provision a user
billdog_scimcreateuser() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# GET /scim-v2/Users/{id} — Read one provisioned user
billdog_scimgetuser() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# PUT /scim-v2/Users/{id} — Replace a user
billdog_scimreplaceuser() {
  curl -sS -X PUT "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# PATCH /scim-v2/Users/{id} — Update or deactivate a user
billdog_scimpatchuser() {
  curl -sS -X PATCH "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# DELETE /scim-v2/Users/{id} — Deprovision a user
billdog_scimdeleteuser() {
  curl -sS -X DELETE "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Users/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# GET /scim-v2/Groups — List directory groups
billdog_scimlistgroups() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# POST /scim-v2/Groups — Mirror a directory group
billdog_scimcreategroup() {
  curl -sS -X POST "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# GET /scim-v2/Groups/{id} — Read one group with its members
billdog_scimgetgroup() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# PUT /scim-v2/Groups/{id} — Replace a group's name and members
billdog_scimreplacegroup() {
  curl -sS -X PUT "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# PATCH /scim-v2/Groups/{id} — Rename a group or change its members
billdog_scimpatchgroup() {
  curl -sS -X PATCH "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# DELETE /scim-v2/Groups/{id} — Remove a group
billdog_scimdeletegroup() {
  curl -sS -X DELETE "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Groups/00000000-0000-0000-0000-000000000001" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# GET /scim-v2/ResourceTypes — The SCIM resource types served (User, Group)
billdog_scimresourcetypes() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/ResourceTypes" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# GET /scim-v2/Schemas — The SCIM schemas served
billdog_scimschemas() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/Schemas" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}

# GET /scim-v2/ServiceProviderConfig — Advertised SCIM capabilities
billdog_scimserviceproviderconfig() {
  curl -sS -X GET "${BILLDOG_BASE_URL:-https://api.billdog.io/v1}/scim-v2/ServiceProviderConfig" \
    -H "Authorization: Bearer ${BILLDOG_SCIM_TOKEN}"
}
