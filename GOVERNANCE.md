# BillDog API Contract Governance & Lifecycle Policy

This document describes how BillDog designs, validates, versions, governs, and deprecates its public REST API (`https://api.billdog.io/v1`), OpenAPI contract (`https://billdog.io/openapi.json`), and Governed MCP Server (`https://api.billdog.io/mcp`).

## 1. Contract-First Sources of Truth

- **OpenAPI specification:** Published at `https://billdog.io/openapi.json` and mirrored in `openapi/openapi.yaml` and `openapi/openapi.json`.
- **Spectral governance ruleset:** Enforced via `.spectral.yaml`, requiring HTTPS servers, unique `operationId`s, domain tags, shared `components.schemas.Error` error envelopes, header-only API key transport (`X-BillDog-API-Key`), and provider-authored `x-agentic-access` annotations on every operation.
- **OpenAPI Overlay:** `overlays/agentic-access.overlay.yaml` binds federated discovery URLs (`apis.json`, RFC 9727 `api-catalog`, A2A 1.0.0 `agent-card.json`, RFC 9728 OAuth protected-resource metadata, and MCP server cards).
- **Error envelope:** Non-SCIM JSON error responses conform to `{ success: false, error: { code, message, details? }, meta: { request_id, timestamp, processing_ms? } }` with stable machine-readable `error.code` constants.

## 2. Environment Isolation & Authentication

- **Key-prefix isolation:** BillDog routes requests by key prefix (`bd_public_test_*` / `bd_secret_test_*` for sandbox; `bd_public_live_*` / `bd_secret_live_*` for production). Keys are read from `X-BillDog-API-Key` (never from URL query parameters).
- **Agent authentication (OAuth 2.1):** AI agents connect to `https://api.billdog.io/mcp` via OAuth 2.1 with PKCE (`S256`), Dynamic Client Registration, and Client ID Metadata Documents (`https://auth.billdog.io/.well-known/oauth-authorization-server`). Read-only analytics/assistant keys (`bd_mcp_*`) are limited to read operations.

## 3. Agentic Access Governance (`x-agentic-access`)

Every operation in `openapi.yaml` carries a provider-authored `x-agentic-access` contract classifying:
- **`connected` / `read`** — read-only inspection (`token.max-ttl: 3600`).
- **`acting` / `write`** — additive or configuration mutations (`token.max-ttl: 900`, audited).
- **`acting` / `financial`** — purchase processing, checkout sessions, virtual currency ledgers, or live offering/placement updates (`token.max-ttl: 300`, audited, conditional escalation).
- **`acting` / `safety-critical`** — account deletion, impersonation, SCIM deletion, key revocation, or access restriction (`token.max-ttl: 300`, audited, `human-in-the-loop: required`).

On the BillDog MCP server (`https://api.billdog.io/mcp`), new items default to draft/inactive state, and actions that change what real app users see (publishing paywalls, activating/pausing journeys, starting/stopping experiments, switching live offerings) are server-side gated by the `mcp:publish` scope.

## 4. Versioning, Compatibility & Deprecation

- **Additive evolution:** Within `/v1`, BillDog adds optional request fields, new response properties, new error codes, and new endpoints without breaking existing clients. Clients must ignore unknown JSON fields.
- **Breaking changes:** Breaking schema or behavioral changes are announced in the [BillDog Changelog](https://billdog.io/changelog) before removal and introduced under a new field, endpoint, or major path version.
- **Security disclosures:** Report vulnerabilities per [https://billdog.io/.well-known/security.txt](https://billdog.io/.well-known/security.txt) (`security@billdog.io`).
