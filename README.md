# BillDog API Collections & OpenAPI Specifications

Official API specifications, runnable collections, and gateway configs for the **[BillDog API](https://billdog.io/docs/api-reference)** (`https://api.billdog.io/v1`) — covering **120 paths / 130 public operations** across 18 categories for paywalls, subscriptions, offerings, experiments, analytics, messaging, surveys, virtual currencies, SCIM, and BillDog Auth.

## Quick Open / Import

| Platform | One-Click / Hosted Link | Local Artifact |
| :--- | :--- | :--- |
| **Bruno** (`usebruno.com`) | [![Fetch in Bruno](https://fetch.usebruno.com/button.svg)](https://fetch.usebruno.com?url=https://raw.githubusercontent.com/billdogai/billdog-api/main/openapi/openapi.yaml&type=openapi) | [`bruno/`](./bruno) (native `.bru` collection + environments) |
| **Insomnia** | [![Run in Insomnia](https://insomnia.rest/images/run.svg)](https://insomnia.rest/run/?label=BillDog%20API&uri=https%3A%2F%2Fraw.githubusercontent.com%2Fbilldogai%2Fbilldog-api%2Fmain%2Finsomnia%2Fbilldog-api.insomnia.json) | [`insomnia/billdog-api.insomnia.json`](./insomnia/billdog-api.insomnia.json) |
| **Apidog** | [**Open Live Apidog Docs (`billdog.apidog.io`)**](https://billdog.apidog.io/) *(API Hub submission in review)* | [`apidog/openapi.yaml`](./apidog/openapi.yaml) |
| **Hoppscotch** | [**Open Live Hoppscotch Docs**](https://api-docs.hoppscotch.io/view/b3cd69fe-f6a7-4d57-9f56-820c5c7341f2/1.0.0) | [`hoppscotch/`](./hoppscotch) (collection + environment) |
| **Kong** (`decK` & Konnect) | `deck gateway sync kong/kong.yaml` / Konnect Portal OpenAPI spec | [`kong/kong.yaml`](./kong/kong.yaml), [`kong/konnect-portal-spec.yaml`](./kong/konnect-portal-spec.yaml) |
| **cURL** | [Browse cURL Reference](./curl/README.md) | [`curl/`](./curl) (runnable per-category bash scripts) |
| **OpenAPI 3.1 / 3.0** | [Live JSON Spec](https://billdog.io/openapi.json) | [`openapi/openapi.yaml`](./openapi/openapi.yaml), [`openapi/openapi-3.0.yaml`](./openapi/openapi-3.0.yaml) |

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

## Usage by Client

### 1. Bruno (`usebruno.com`)
- **1-click:** Click the **Fetch in Bruno** button above (imports directly from OpenAPI).
- **Native `.bru` Git collection:**
  ```bash
  git clone https://github.com/billdogai/billdog-api.git
  # Open the `bruno/` folder in Bruno, select the Production or Sandbox environment, and set `apiKey` / `secretKey`.
  ```
- **Also available on the `bruno` branch** (with `bruno.json` at repo root for direct Git-sync):
  `https://fetch.usebruno.com?url=https://github.com/billdogai/billdog-api.git`

### 2. Apidog
- **Live Docs:** **[billdog.apidog.io](https://billdog.apidog.io/)** (interactive Try It, OpenAPI export, MCP, and `llms.txt`).
- **Import manually:** Open [Apidog](https://app.apidog.com) → **Import** → **OpenAPI / Swagger** and upload [`apidog/openapi.yaml`](./apidog/openapi.yaml) or [`apidog/openapi.json`](./apidog/openapi.json).

### 3. Hoppscotch
- **Live Docs:** **[Open BillDog API on Hoppscotch](https://api-docs.hoppscotch.io/view/b3cd69fe-f6a7-4d57-9f56-820c5c7341f2/1.0.0)** (auto-synced with `BillDog Production` environment).
- **Import manually:** Open [hoppscotch.io](https://hoppscotch.io) → **Collections** → **Import** → upload [`hoppscotch/billdog-api.hoppscotch.json`](./hoppscotch/billdog-api.hoppscotch.json) and [`hoppscotch/billdog-production.env.json`](./hoppscotch/billdog-production.env.json).

### 4. Insomnia
- **1-click:** Click the **Run in Insomnia** button above.
- **Manual:** In Insomnia, go to **Import** → **From File** and select [`insomnia/billdog-api.insomnia.json`](./insomnia/billdog-api.insomnia.json), then choose the **Production** or **Sandbox** sub-environment.

### 5. Kong (Gateway / Konnect Developer Portal)
- **Kong Gateway (`decK`):**
  ```bash
  deck file validate -s kong/kong.yaml
  deck gateway diff -s kong/kong.yaml
  deck gateway sync -s kong/kong.yaml
  ```
- **Kong Konnect Developer Portal:** Upload [`kong/konnect-portal-spec.yaml`](./kong/konnect-portal-spec.yaml) (OpenAPI 3.0.3) to your Konnect API Product / Developer Portal.

### 6. cURL
```bash
cp curl/env.sh.example curl/env.sh
# Fill in BILLDOG_API_KEY / BILLDOG_SECRET_KEY in curl/env.sh
source curl/env.sh
source curl/offerings.sh
billdog_listofferings
```
See [`curl/README.md`](./curl/README.md) for all 130 copy-pasteable cURL examples.

---

## Regenerating

All collections are generated deterministically from BillDog's canonical `openapi.yaml`:

```bash
python3 scripts/generate.py /path/to/openapi.yaml .
```

## License

MIT — see [LICENSE](./LICENSE).
