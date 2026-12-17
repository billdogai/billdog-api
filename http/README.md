# BillDog API — IDE `.http` Files (VS Code & JetBrains)

Base URL: `https://api.billdog.io/v1`

Works directly inside:
- **JetBrains IDEs** (IntelliJ IDEA, WebStorm, PyCharm, GoLand, Rider) — built-in HTTP Client
- **VS Code / Cursor** — [REST Client (`humao.rest-client`)](https://marketplace.visualstudio.com/items?itemName=humao.rest-client)

## Quick Start

### JetBrains HTTP Client
1. Copy `http/http-client.private.env.json.example` to `http/http-client.private.env.json` (gitignored) and add your keys.
2. Open any `.http` file below, pick the `production` or `sandbox` environment, and click the green play icon.

### VS Code / Cursor REST Client
Add the environments from `http/http-client.env.json` to your workspace `.vscode/settings.json` under `rest-client.environmentVariables` (or define `@baseUrl` / `@apiKey` at the top of a file), then click **Send Request** above any endpoint.

## Files by Category

- [Auth](./auth.http) — 22 endpoints
- [Auth Admin](./auth-admin.http) — 1 endpoints
- [SCIM](./scim.http) — 15 endpoints
- [Admin](./admin.http) — 4 endpoints
- [Events](./events.http) — 10 endpoints
- [Paywalls](./paywalls.http) — 7 endpoints
- [Feedback](./feedback.http) — 1 endpoints
- [Notifications](./notifications.http) — 1 endpoints
- [Billing](./billing.http) — 1 endpoints
- [Analytics](./analytics.http) — 1 endpoints
- [Customer](./customer.http) — 21 endpoints
- [Experiments](./experiments.http) — 2 endpoints
- [Feature Flags](./feature-flags.http) — 2 endpoints
- [Purchases](./purchases.http) — 24 endpoints
- [Offerings](./offerings.http) — 9 endpoints
- [Devices](./devices.http) — 4 endpoints
- [Surveys](./surveys.http) — 4 endpoints
- [Placements](./placements.http) — 1 endpoints
