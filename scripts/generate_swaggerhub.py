#!/usr/bin/env python3
"""
Generate modular SwaggerHub OpenAPI 3.1.0 specifications + reusable Domain from
openapi/openapi.yaml:
  - swaggerhub/billdog-common.yaml    (SwaggerHub Domain: reusable components only)
  - swaggerhub/billdog-paywalls.yaml  (Offerings, Paywalls, Placements, Purchases, Billing)
  - swaggerhub/billdog-cep.yaml       (Customer, Devices, Surveys, Notifications, Feedback)
  - swaggerhub/billdog-analytics.yaml (Events, Analytics, Experiments, Feature Flags)
  - swaggerhub/billdog-auth.yaml      (Auth, Auth Admin, SCIM)
  - swaggerhub/billdog-webhooks.yaml  (Signed BillDog Webhooks)
  - swaggerhub/billdog-sdk-admin.yaml (Admin: sdk-config, renderer-version, validate-api-key, health-check)
"""

from __future__ import annotations

import copy
import re
import sys
from pathlib import Path
from typing import Any

import yaml

DEFAULT_ROOT = Path(__file__).resolve().parent.parent

HTTP_METHODS = ("get", "post", "put", "patch", "delete")

SUITES = [
    {
        "slug": "billdog-paywalls",
        "title": "BillDog Paywalls & Monetization API",
        "description": (
            "Hosted and headless paywalls, App Store / Google Play / Stripe web subscriptions, "
            "offerings, packages, placements, sandbox testing, and customer billing portal.\n"
            "Documentation: https://billdog.io/docs/api-reference"
        ),
        "tags": {"Offerings", "Paywalls", "Placements", "Purchases", "Billing"},
    },
    {
        "slug": "billdog-cep",
        "title": "BillDog CEP, Journeys & Customer API",
        "description": (
            "BillDog Customer Engagement Platform (CEP): customer profiles, entitlements, "
            "Journeys queued actions, virtual currencies, push device tokens, targeted in-app surveys, "
            "subscription notifications, and feedback.\n"
            "Documentation: https://billdog.io/customer-engagement"
        ),
        "tags": {"Customer", "Devices", "Surveys", "Notifications", "Feedback"},
    },
    {
        "slug": "billdog-analytics",
        "title": "BillDog Analytics, Experiments, Feature Flags & CortX AI API",
        "description": (
            "Product analytics event ingestion, error tracking, LLM observability traces, sourcemaps, "
            "BI analytics connector, A/B experiments, and server/local feature flag evaluation.\n"
            "Documentation: https://billdog.io/cortx"
        ),
        "tags": {"Events", "Analytics", "Experiments", "Feature Flags"},
    },
    {
        "slug": "billdog-auth",
        "title": "BillDog Auth & SCIM 2.0 API",
        "description": (
            "BillDog Auth (sign-up, sign-in, OTP, passkeys/WebAuthn, MFA/TOTP, OAuth PKCE, "
            "OIDC & SAML enterprise SSO, organizations, JWT templates) and SCIM 2.0 directory provisioning.\n"
            "Documentation: https://billdog.io/docs/auth/api-reference"
        ),
        "tags": {"Auth", "Auth Admin", "SCIM"},
    },
    {
        "slug": "billdog-sdk-admin",
        "title": "BillDog SDK Config & Health API",
        "description": (
            "SDK remote project configuration, paywall renderer version discovery, API key validation, "
            "and API health checks.\n"
            "Documentation: https://billdog.io/docs/api-reference"
        ),
        "tags": {"Admin"},
    },
]


def collect_refs(node: Any, refs: set[tuple[str, str]]) -> None:
    if isinstance(node, dict):
        r = node.get("$ref")
        if isinstance(r, str) and r.startswith("#/components/"):
            parts = r.split("/")
            if len(parts) >= 4:
                refs.add((parts[2], parts[3]))
        for v in node.values():
            collect_refs(v, refs)
    elif isinstance(node, list):
        for v in node:
            collect_refs(v, refs)


def prune_components(full_components: dict, root_nodes: list[Any], sec_names: set[str]) -> dict:
    refs: set[tuple[str, str]] = set()
    for n in root_nodes:
        collect_refs(n, refs)

    # Transitively resolve component -> component $refs
    visited: set[tuple[str, str]] = set()
    queue = list(refs)
    while queue:
        sec, name = queue.pop()
        if (sec, name) in visited:
            continue
        visited.add((sec, name))
        target = full_components.get(sec, {}).get(name)
        if target is not None:
            sub_refs: set[tuple[str, str]] = set()
            collect_refs(target, sub_refs)
            for sr in sub_refs:
                if sr not in visited:
                    queue.append(sr)

    out: dict[str, Any] = {}
    if "securitySchemes" in full_components:
        used_ss = {k: copy.deepcopy(v) for k, v in full_components["securitySchemes"].items() if k in sec_names}
        if used_ss:
            out["securitySchemes"] = used_ss

    for section in ("schemas", "responses", "parameters"):
        if section not in full_components:
            continue
        picked = {
            k: copy.deepcopy(v)
            for k, v in full_components[section].items()
            if (section, k) in visited
        }
        if picked:
            out[section] = picked
    return out


def verify_refs(spec: dict, label: str) -> None:
    refs: set[tuple[str, str]] = set()
    collect_refs(spec, refs)
    comps = spec.get("components", {})
    missing = [f"#/components/{sec}/{name}" for sec, name in refs if name not in comps.get(sec, {})]
    assert not missing, f"{label}: broken refs {missing}"


def generate_swaggerhub(root: Path | None = None) -> None:
    repo_root = (root or DEFAULT_ROOT).resolve()
    src = repo_root / "openapi" / "openapi.yaml"
    out = repo_root / "swaggerhub"
    out.mkdir(parents=True, exist_ok=True)
    full = yaml.safe_load(src.read_text(encoding="utf-8"))
    full_components = full.get("components", {})
    all_tags = {t["name"]: t for t in full.get("tags", [])}

    # 1. SwaggerHub Domain: billdog-common (reusable OpenAPI 3.1 components)
    domain_spec = {
        "openapi": "3.1.0",
        "info": {
            "title": "BillDog Common Components",
            "version": "1.0.0",
            "description": (
                "Reusable OpenAPI 3.1.0 Domain for the BillDog API platform — shared schemas "
                "(Error, Offering, Package, Product, Placement, PaywallConfiguration, CustomerInfoResponse, "
                "AuthEnvelope, SessionClaims), standard authority & HTTP error responses, and security schemes "
                "(X-BillDog-API-Key, X-BillDog-Session, X-BillDog-Device, analyticsApiKey, scimToken)."
            ),
            "contact": copy.deepcopy(full["info"]["contact"]),
            "license": copy.deepcopy(full["info"]["license"]),
        },
        "components": copy.deepcopy(full_components),
    }
    verify_refs(domain_spec, "billdog-common")
    with open(out / "billdog-common.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(domain_spec, f, sort_keys=False, allow_unicode=True, width=120)
    print(f"billdog-common.yaml: Domain ({sum(len(v) for v in full_components.values())} components)")

    # 2. Five path-based modular APIs
    covered_ops = 0
    for suite in SUITES:
        suite_paths: dict[str, Any] = {}
        sec_names: set[str] = set()
        used_tags: set[str] = set()
        op_count = 0

        for path, pi in full.get("paths", {}).items():
            matched_pi: dict[str, Any] = {}
            for m in HTTP_METHODS:
                if m not in pi:
                    continue
                op = pi[m]
                op_tags = set(op.get("tags", []))
                if op_tags & suite["tags"]:
                    matched_pi[m] = copy.deepcopy(op)
                    op_count += 1
                    used_tags.update(op_tags)
                    for req in (op.get("security") or full.get("security") or []):
                        if isinstance(req, dict):
                            sec_names.update(req.keys())
            if matched_pi:
                if "parameters" in pi:
                    matched_pi["parameters"] = copy.deepcopy(pi["parameters"])
                suite_paths[path] = matched_pi

        covered_ops += op_count
        suite_spec = {
            "openapi": "3.1.0",
            "info": {
                "title": suite["title"],
                "version": "1.0.0",
                "description": suite["description"],
                "contact": copy.deepcopy(full["info"]["contact"]),
                "license": copy.deepcopy(full["info"]["license"]),
            },
            "servers": copy.deepcopy(full["servers"]),
            "tags": [copy.deepcopy(tag_obj) for tag_obj in full.get("tags", []) if tag_obj["name"] in used_tags],
            "paths": suite_paths,
            "components": prune_components(full_components, [suite_paths], sec_names),
        }
        verify_refs(suite_spec, suite["slug"])
        with open(out / f"{suite['slug']}.yaml", "w", encoding="utf-8") as f:
            yaml.safe_dump(suite_spec, f, sort_keys=False, allow_unicode=True, width=120)
        print(f"{suite['slug']}.yaml: {len(suite_paths)} paths / {op_count} ops")

    total_ops = sum(
        1
        for pi in full.get("paths", {}).values()
        if isinstance(pi, dict)
        for m in HTTP_METHODS
        if m in pi
    )
    assert covered_ops == total_ops, f"Expected all {total_ops} ops covered, got {covered_ops}"

    # 3. billdog-webhooks (OpenAPI 3.1.0 webhooks spec)
    webhooks = copy.deepcopy(full.get("webhooks", {}))
    webhooks_spec = {
        "openapi": "3.1.0",
        "info": {
            "title": "BillDog Webhooks API",
            "version": "1.0.0",
            "description": (
                "Outbound webhooks delivered by BillDog to your HTTPS endpoint for subscription, "
                "purchase, entitlement, and BillDog Auth events. Every delivery is signed with "
                "HMAC-SHA256 (`X-BillDog-Signature` over `{X-BillDog-Timestamp}.{raw_body}`).\n"
                "Documentation: https://billdog.io/docs/webhooks"
            ),
            "contact": copy.deepcopy(full["info"]["contact"]),
            "license": copy.deepcopy(full["info"]["license"]),
        },
        "webhooks": webhooks,
        "components": prune_components(full_components, [webhooks], set()),
    }
    verify_refs(webhooks_spec, "billdog-webhooks")
    with open(out / "billdog-webhooks.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(webhooks_spec, f, sort_keys=False, allow_unicode=True, width=120)
    print(f"billdog-webhooks.yaml: {len(webhooks)} webhook(s)")


def main() -> None:
    root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else DEFAULT_ROOT
    generate_swaggerhub(root)


if __name__ == "__main__":
    main()
