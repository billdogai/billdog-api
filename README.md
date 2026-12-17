# BillDog API Collections & OpenAPI Specifications

[![Validate Specs & Sync Bruno Branch](https://github.com/billdogai/billdog-api/actions/workflows/ci.yml/badge.svg)](https://github.com/billdogai/billdog-api/actions/workflows/ci.yml)

Official API specifications, runnable collections, IDE `.http` files, gateway configs, and registry bundles for the **[BillDog API](https://billdog.io/docs/api-reference)** (`https://api.billdog.io/v1`) — covering **120 paths / 130 public operations** across 18 categories for paywalls, subscriptions, offerings, experiments, analytics, messaging, surveys, virtual currencies, SCIM, and BillDog Auth.

> **Using an AI coding assistant (Claude, Cursor, Windsurf, Codex, ChatGPT)?** Connect the remote **[BillDog MCP Server](https://github.com/billdogai/billdog-mcp)** (`https://api.billdog.io/mcp`), or point agents and gateways at **[`billdog.io/llms.txt`](https://billdog.io/llms.txt)** and the RFC 9727 API Catalog at **[`billdog.io/.well-known/api-catalog`](https://billdog.io/.well-known/api-catalog)**.

## Quick Open / Import

| Platform | One-Click / Hosted Link | Local Artifact |
| :--- | :--- | :--- |
| **Postman** | [**Import Collection v2.1 URL**](https://raw.githubusercontent.com/billdogai/billdog-api/main/postman/billdog-api.postman_collection.json) *(Postman → Import → paste link)* | [`postman/`](./postman) (Collection v2.1 + Production & Sandbox envs) |
| **Bruno** (`usebruno.com`) | [![Fetch in Bruno](https://fetch.usebruno.com/button.svg)](https://fetch.usebruno.com?url=https://raw.githubusercontent.com/billdogai/billdog-api/main/openapi/openapi.yaml&type=openapi) | [`bruno/`](./bruno) (native `.bru` collection + environments) |
| **Insomnia** | [![Run in Insomnia](https://insomnia.rest/images/run.svg)](https://insomnia.rest/run/?label=BillDog%20API&uri=https%3A%2F%2Fraw.githubusercontent.com%2Fbilldogai%2Fbilldog-api%2Fmain%2Finsomnia%2Fbilldog-api.insomnia.json) | [`insomnia/billdog-api.insomnia.json`](./insomnia/billdog-api.insomnia.json) |
| **Apidog** | [**Open Live Apidog Docs (`billdog.apidog.io`)**](https://billdog.apidog.io/) *(API Hub submission in review)* | [`apidog/openapi.yaml`](./apidog/openapi.yaml) |
| **Hoppscotch** | [**Open Live Hoppscotch Docs**](https://api-docs.hoppscotch.io/view/b3cd69fe-f6a7-4d57-9f56-820c5c7341f2/1.0.0) | [`hoppscotch/`](./hoppscotch) (collection + environment) |
| **VS Code / JetBrains `.http`** | [Browse `.http` Reference](./http/README.md) | [`http/`](./http) (18 per-category `.http` files + `http-client.env.json`) |
| **SwaggerHub** | [Browse Modular OpenAPI 3.1 Specs](./swaggerhub) | [`swaggerhub/`](./swaggerhub) (6 modular APIs + `billdog-common.yaml` Domain) |
| **Kong** (`decK` & Konnect) | `deck gateway sync kong/kong.yaml` / Konnect Portal OpenAPI spec | [`kong/kong.yaml`](./kong/kong.yaml), [`kong/konnect-portal-spec.yaml`](./kong/konnect-portal-spec.yaml) |
| **cURL** | [Browse cURL Reference](./curl/README.md) | [`curl/`](./curl) (runnable per-category bash scripts) |
| **OpenAPI 3.1 / 3.0** | [Live JSON Spec](https://billdog.io/openapi.json) | [`openapi/openapi.yaml`](./openapi/openapi.yaml), [`openapi/openapi-3.0.yaml`](./openapi/openapi-3.0.yaml) |
| **APIs.guru Directory** | [APIs.guru Submission Spec](./apis-guru/README.md) | [`apis-guru/openapi.yaml`](./apis-guru/openapi.yaml) (OpenAPI 3.0.3 + `x-apisguru` metadata) |
| **MCP Server & Agent Discovery** | [**`billdogai/billdog-mcp`**](https://github.com/billdogai/billdog-mcp) (`https://api.billdog.io/mcp`) | [`llms.txt`](https://billdog.io/llms.txt) · [RFC 9727 API Catalog](https://billdog.io/.well-known/api-catalog) |

---

## Base URL & Authentication

- **Base URL:** `https://api.billdog.io/v1`
- **API Key Header (preferred):** `X-BillDog-API-Key: <your-key>`
  - Public keys (`bd_public_live_…` / `bd_public_test_…`) — client apps & read/event endpoints
  - Secret keys (`bd_secret_live_…` / `bd_secret_test_…`) — server-side writes & admin endpoints
- **Customer Proof Headers:**
  - BillDog Auth session: `X-BillDog-Session: <jwt>`
  - Anonymous device proof: `X-BillDog-Device: $BillDogAnonymousID:…` + `X-BillDog-Device-Key: bdk_…`
- **Analytics / MCP Key:** `Authorization: Bearer bd_mcp_…` (`/public-analytics-api`)
- **SCIM Provisioning Token:** `Authorization: Bearer <scim_token>` (`/scim-v2`)

Full documentation: **[billdog.io/docs/api-reference](https://billdog.io/docs/api-reference)** · **[billdog.io/docs/auth/api-reference](https://billdog.io/docs/auth/api-reference)**

---

## Usage by Client & Platform

### 1. Postman
- **Import via URL:** In Postman, click **Import**, paste the raw collection URL:
  ```text
  https://raw.githubusercontent.com/billdogai/billdog-api/main/postman/billdog-api.postman_collection.json
  ```
- **Environments:** Also import [`postman/billdog-production.postman_environment.json`](./postman/billdog-production.postman_environment.json) and/or [`postman/billdog-sandbox.postman_environment.json`](./postman/billdog-sandbox.postman_environment.json), select the active environment, and set `apiKey` / `secretKey`.

### 2. Bruno (`usebruno.com`)
- **1-click:** Click the **Fetch in Bruno** button above (imports directly from OpenAPI).
- **Native `.bru` Git collection:**
  ```bash
  git clone https://github.com/billdogai/billdog-api.git
  # Open the `bruno/` folder in Bruno, select the Production or Sandbox environment, and set `apiKey` / `secretKey`.
  ```
- **Also available on the `bruno` branch** (with `bruno.json` at repo root for direct Git-sync):
  `https://fetch.usebruno.com?url=https://github.com/billdogai/billdog-api.git`

### 3. Apidog
- **Live Docs:** **[billdog.apidog.io](https://billdog.apidog.io/)** (interactive Try It, OpenAPI export, MCP, and `llms.txt`).
- **Import manually:** Open [Apidog](https://app.apidog.com) → **Import** → **OpenAPI / Swagger** and upload [`apidog/openapi.yaml`](./apidog/openapi.yaml) or [`apidog/openapi.json`](./apidog/openapi.json).

### 4. Hoppscotch
- **Live Docs:** **[Open BillDog API on Hoppscotch](https://api-docs.hoppscotch.io/view/b3cd69fe-f6a7-4d57-9f56-820c5c7341f2/1.0.0)** (auto-synced with `BillDog Production` environment).
- **Import manually:** Open [hoppscotch.io](https://hoppscotch.io) → **Collections** → **Import** → upload [`hoppscotch/billdog-api.hoppscotch.json`](./hoppscotch/billdog-api.hoppscotch.json) and [`hoppscotch/billdog-production.env.json`](./hoppscotch/billdog-production.env.json).

### 5. Insomnia
- **1-click:** Click the **Run in Insomnia** button above.
- **Manual:** In Insomnia, go to **Import** → **From File** and select [`insomnia/billdog-api.insomnia.json`](./insomnia/billdog-api.insomnia.json), then choose the **Production** or **Sandbox** sub-environment.

### 6. VS Code / Cursor / JetBrains `.http` Files
- **JetBrains HTTP Client** (IntelliJ IDEA, WebStorm, PyCharm, GoLand, Rider):
  ```bash
  cp http/http-client.private.env.json.example http/http-client.private.env.json
  # Fill in your keys in http/http-client.private.env.json (gitignored)
  ```
  Open any file in [`http/`](./http) (e.g. `http/offerings.http`), select `production` or `sandbox`, and run individual requests inline.
- **VS Code / Cursor:** Install [REST Client (`humao.rest-client`)](https://marketplace.visualstudio.com/items?itemName=humao.rest-client), copy the variables from `http/http-client.env.json` into `.vscode/settings.json` (`rest-client.environmentVariables`), and click **Send Request**. See [`http/README.md`](./http/README.md).

### 7. SwaggerHub (Modular OpenAPI 3.1 Suites & Domain)
[`swaggerhub/`](./swaggerhub) splits the full API into 6 focused OpenAPI 3.1.0 specifications plus a shared Domain:
- [`billdog-common.yaml`](./swaggerhub/billdog-common.yaml) — reusable Domain (shared schemas, error responses, security schemes)
- [`billdog-paywalls.yaml`](./swaggerhub/billdog-paywalls.yaml) — Offerings, Paywalls, Placements, Purchases, Billing
- [`billdog-cep.yaml`](./swaggerhub/billdog-cep.yaml) — Customer, Devices, Surveys, Notifications, Feedback
- [`billdog-analytics.yaml`](./swaggerhub/billdog-analytics.yaml) — Events, Analytics, Experiments, Feature Flags
- [`billdog-auth.yaml`](./swaggerhub/billdog-auth.yaml) — BillDog Auth, Auth Admin, SCIM 2.0
- [`billdog-sdk-admin.yaml`](./swaggerhub/billdog-sdk-admin.yaml) — SDK Config, Renderer Version, API Key Validation, Health
- [`billdog-webhooks.yaml`](./swaggerhub/billdog-webhooks.yaml) — Signed outbound webhooks (`X-BillDog-Signature`)

### 8. Kong (Gateway / Konnect Developer Portal)
- **Kong Gateway (`decK`):**
  ```bash
  deck file validate -s kong/kong.yaml
  deck gateway diff -s kong/kong.yaml
  deck gateway sync -s kong/kong.yaml
  ```
- **Kong Konnect Developer Portal:** Upload [`kong/konnect-portal-spec.yaml`](./kong/konnect-portal-spec.yaml) (OpenAPI 3.0.3) to your Konnect API Product / Developer Portal.

### 9. cURL
```bash
cp curl/env.sh.example curl/env.sh
# Fill in BILLDOG_API_KEY / BILLDOG_SECRET_KEY in curl/env.sh
source curl/env.sh
source curl/offerings.sh
billdog_listofferings
```
See [`curl/README.md`](./curl/README.md) for all 130 copy-pasteable cURL examples.

### 10. APIs.guru OpenAPI Directory
[`apis-guru/openapi.yaml`](./apis-guru/openapi.yaml) is an OpenAPI 3.0.3 spec pre-annotated with `x-apisguru-categories`, `x-logo`, `x-origin`, and `x-providerName` for [`APIs-guru/openapi-directory`](https://github.com/APIs-guru/openapi-directory). See [`apis-guru/README.md`](./apis-guru/README.md) for submission steps.

### 11. MCP Server & Machine-Readable Discovery
- **Remote MCP Endpoint:** `https://api.billdog.io/mcp`
- **Repository & client setup (Claude, Cursor, Codex, ChatGPT, Windsurf):** **[github.com/billdogai/billdog-mcp](https://github.com/billdogai/billdog-mcp)**
- **RFC 9727 API Catalog:** [`https://billdog.io/.well-known/api-catalog`](https://billdog.io/.well-known/api-catalog)
- **LLM Documentation Index:** [`https://billdog.io/llms.txt`](https://billdog.io/llms.txt)

---

## Official SDKs vs. Typed Codegen

If you are integrating BillDog into an app or backend, prefer an official SDK — it handles caching, StoreKit / Google Play receipts, device proof headers, and paywall rendering for you:

- **Mobile & Web SDKs:** [iOS (Swift)](https://billdog.io/docs/ios) · [Android (Kotlin)](https://billdog.io/docs/android) · [React Native (TypeScript)](https://billdog.io/docs/react-native) · [Flutter (Dart)](https://billdog.io/docs/flutter) · [Web (JavaScript)](https://billdog.io/docs/web)
- **Server SDKs & Tooling:** See **[github.com/billdogai](https://github.com/billdogai)** (including Go, Python, Rust, and MCP)

For languages or internal services where you want generated HTTP types directly from the OpenAPI spec:

```bash
# TypeScript types from OpenAPI 3.1
npx openapi-typescript https://raw.githubusercontent.com/billdogai/billdog-api/main/openapi/openapi.yaml -o billdog-api.d.ts

# Any language via OpenAPI Generator (uses OpenAPI 3.0.3 for broadest generator support)
npx @openapitools/openapi-generator-cli generate \
  -i https://raw.githubusercontent.com/billdogai/billdog-api/main/openapi/openapi-3.0.yaml \
  -g python -o ./billdog-client
```

---

## Regenerating & Validating

All collections, IDE `.http` files, SwaggerHub modular specs, and APIs.guru metadata are generated deterministically from BillDog's canonical `openapi.yaml` and validated in CI:

```bash
python3 scripts/generate.py /path/to/openapi.yaml .
python3 scripts/validate.py
```

## License

MIT — see [LICENSE](./LICENSE).
