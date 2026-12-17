#!/usr/bin/env python3
"""
Generate all public BillDog API client collections & specifications from openapi.yaml:
  - openapi/    : Clean OpenAPI 3.1.0 and 3.0.3 (YAML + JSON), public edge only
  - postman/    : Native Postman Collection v2.1 + Production & Sandbox environments
  - bruno/      : Native Bruno (.bru) collection + environments
  - apidog/     : Apidog-ready OpenAPI 3.1.0 spec
  - hoppscotch/ : Native Hoppscotch Collection JSON (v11) + Environment JSON
  - insomnia/   : Native Insomnia Export v4 JSON (workspace, envs, folders, requests)
  - http/       : IDE `.http` files (VS Code REST Client & JetBrains HTTP Client) + env JSON
  - swaggerhub/ : Modular OpenAPI 3.1.0 APIs + billdog-common Domain
  - apis-guru/  : APIs.guru OpenAPI Directory 3.0.3 spec with x-apisguru metadata
  - kong/       : Kong decK declarative config (kong.yaml) + Konnect portal spec
  - curl/       : Complete cURL API reference (README.md) + runnable per-tag bash scripts
"""

from __future__ import annotations

import copy
import hashlib
import json
import os
import re
import shutil
import sys
import uuid
from pathlib import Path
from typing import Any

import yaml

from generate_swaggerhub import generate_swaggerhub

PUBLIC_SERVER_URL = "https://api.billdog.io/v1"
PUBLIC_SERVER_DESC = "BillDog Production API (public edge)"

HTTP_METHODS = ("get", "post", "put", "patch", "delete")

# Verified dashboard-only endpoints (require internal Supabase JWT / service_role, not BillDog API keys)
DASHBOARD_ONLY_PATHS = {
    "/manage-auth-settings",
    "/auth-provision-keys",
    "/auth-import",
    "/auth-impersonate",
    "/get-preview-paywall",
    "/restrict-user-access",
}

# Verified exact 5 endpoints whose handlers read api_key from JSON body ONLY (not X-BillDog-API-Key header)
BODY_ONLY_API_KEY_PATHS = {
    "/list-walls",
    "/fetch-wall",
    "/validate-api-key",
    "/list-offering-packages",
    "/list-paywalls",
}

# Verified genuinely unused component schemas (keep ReauthRequired as it documents REAUTH_REQUIRED)
UNUSED_PUBLIC_SCHEMAS = {"CustomEvent", "PaywallEvent", "UserContext"}

# Realistic domain fallbacks for string properties without an explicit OpenAPI example
EXAMPLE_BY_FIELD: dict[str, str] = {
    "app_user_id": "usr_01j9example",
    "distinct_id": "usr_01j9example",
    "anonymous_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
    "device_id": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
    "customer_id": "00000000-0000-0000-0000-000000000001",
    "user_id": "00000000-0000-0000-0000-000000000001",
    "test_user_id": "test_usr_01j9example",
    "project_id": "00000000-0000-0000-0000-000000000000",
    "session_id": "00000000-0000-0000-0000-000000000002",
    "identifier": "pro_monthly",
    "product_id": "com.example.app.pro_monthly",
    "offering_id": "default",
    "presented_offering_id": "default",
    "paywall_identifier": "onboarding_paywall",
    "placement_id": "onboarding",
    "presented_placement_id": "onboarding",
    "entitlement_identifier": "pro",
    "currency_id": "credits",
    "currency_code": "USD",
    "currency": "USD",
    "country": "US",
    "country_code": "US",
    "locale": "en-US",
    "language": "en",
    "timezone": "America/New_York",
    "platform": "ios",
    "sdk_version": "1.1.0",
    "app_version": "2.4.0",
    "event_name": "paywall_viewed",
    "name": "Pro Monthly",
    "display_name": "Pro Monthly",
    "description": "Unlock all Pro features",
    "notes": "Internal rollout note",
    "message": "Thanks for trying BillDog!",
    "reason": "too_expensive",
    "email": "user@example.com",
    "password": "CorrectHorseBatteryStaple1!",
    "code": "123456",
    "token": "bd_tok_example",
    "refresh_token": "bd_rt_example",
    "invitation_token": "bd_inv_example",
    "mfa_token": "bd_mfa_example",
    "captcha_token": "03AFcWeA_example_token",
    "jwt_template": "default",
    "idempotency_key": "idem_01j9example",
    "original_transaction_id": "2000000123456789",
    "transaction_id": "2000000123456789",
    "group_type": "organization",
    "collector_type": "in_app",
    "expand": "packages",
    "filter": 'userName eq "user@example.com"',
    "state": "st_01j9example",
    "value": "pro",
    "id": "00000000-0000-0000-0000-000000000001",
}


def fallback_string_example(prop_name: str | None) -> str:
    if not prop_name:
        return "example"
    key = prop_name.strip().lower()
    if key in EXAMPLE_BY_FIELD:
        return EXAMPLE_BY_FIELD[key]
    if key.endswith("_url") or key == "url" or key.endswith("_uri"):
        return "https://example.com"
    if key.endswith("_email"):
        return "user@example.com"
    if key.endswith("_token"):
        return "bd_tok_example"
    if key.endswith("_id"):
        return "00000000-0000-0000-0000-000000000001"
    return "example"


def slugify(text: str) -> str:
    s = re.sub(r"[^a-zA-Z0-9]+", "-", text.strip().lower()).strip("-")
    return s or "item"


def safe_filename(text: str) -> str:
    s = re.sub(r'[<>:"/\\|?*]+', " ", text.strip())
    s = re.sub(r"\s+", " ", s).strip()
    return s[:90] or "request"


def stable_id(prefix: str, key: str) -> str:
    h = hashlib.sha256(key.encode("utf-8")).hexdigest()[:24]
    return f"{prefix}_{h}"


def stable_uuid(key: str) -> str:
    return str(uuid.uuid5(uuid.NAMESPACE_URL, f"https://api.billdog.io/{key}"))


def clean_public_text(text: str) -> str:
    """Strip internal repo file paths and internal-only code citations from public descriptions."""
    if not text:
        return text
    s = text
    # Remove leading "Source: `supabase/functions/...`." or "Source: supabase/functions/...."
    s = re.sub(r"Source:\s*`?supabase/functions/[^`\n.]+(?:\.[a-z]+)?`?\.?\s*", "", s)
    # Remove parenthetical citations to internal repo files like (`supabase/functions/...`) or (`_shared/...`)
    s = re.sub(r"\s*\([^)]*(?:supabase/functions/|_shared/|workers/|native-sdks/|packages/)[^)]*\)", "", s)
    # Remove remaining inline backticked internal file paths
    s = re.sub(r"`(?:supabase/functions/|supabase/migrations/|_shared/)[^`]+`", "the server handler", s)
    s = re.sub(r"(?:supabase/functions/|supabase/migrations/|_shared/)[A-Za-z0-9_./:-]+", "the server handler", s)
    # Remove stray empty parens / extra spaces left by stripping
    s = re.sub(r"\(\s*\)", "", s)
    s = re.sub(r"[ \t]{2,}", " ", s)
    s = re.sub(r"\n{3,}", "\n\n", s)
    return s.strip()


def sanitize_public_descriptions(node: Any) -> Any:
    if isinstance(node, list):
        return [sanitize_public_descriptions(x) for x in node]
    if isinstance(node, dict):
        out = {}
        for k, v in node.items():
            if k == "description" and isinstance(v, str):
                out[k] = clean_public_text(v)
            else:
                out[k] = sanitize_public_descriptions(v)
        return out
    return node


def build_public_spec(source_spec: dict) -> dict:
    """Produce a clean public OpenAPI 3.1.0 spec for external developers & API hubs."""
    spec = copy.deepcopy(source_spec)

    # Sole public edge server
    spec["servers"] = [{"url": PUBLIC_SERVER_URL, "description": PUBLIC_SERVER_DESC}]

    # Remove bearerAuth (Supabase dashboard JWT) from top-level security & schemes
    spec["security"] = [{"apiKey": []}]
    sec_schemes = spec.get("components", {}).get("securitySchemes", {})
    sec_schemes.pop("bearerAuth", None)

    # Remove 3 unused legacy schemas
    schemas = spec.get("components", {}).get("schemas", {})
    for name in UNUSED_PUBLIC_SCHEMAS:
        schemas.pop(name, None)

    # Filter out dashboard-only paths & strip bearerAuth alternatives from remaining ops
    new_paths = {}
    used_tags: set[str] = set()
    for path, path_item in spec.get("paths", {}).items():
        if path in DASHBOARD_ONLY_PATHS:
            continue
        pi = copy.deepcopy(path_item)
        for method in HTTP_METHODS:
            if method not in pi or not isinstance(pi[method], dict):
                continue
            op = pi[method]
            if "security" in op and isinstance(op["security"], list):
                filtered_sec = [req for req in op["security"] if not (isinstance(req, dict) and "bearerAuth" in req)]
                if filtered_sec:
                    op["security"] = filtered_sec
            for t in op.get("tags", []):
                used_tags.add(t)
        new_paths[path] = pi
    spec["paths"] = new_paths

    # Keep only tags that have at least one public operation
    if "tags" in spec and isinstance(spec["tags"], list):
        spec["tags"] = [t for t in spec["tags"] if t.get("name") in used_tags]

    # Strip internal repo file paths from public descriptions
    spec = sanitize_public_descriptions(spec)
    return spec


def resolve_ref(spec: dict, obj: Any, seen: set[str] | None = None) -> Any:
    if seen is None:
        seen = set()
    if not isinstance(obj, dict):
        return obj
    if "$ref" in obj:
        ref = obj["$ref"]
        if ref in seen or not ref.startswith("#/"):
            return {}
        seen = seen | {ref}
        cur: Any = spec
        for part in ref[2:].split("/"):
            part = part.replace("~1", "/").replace("~0", "~")
            if isinstance(cur, dict) and part in cur:
                cur = cur[part]
            else:
                return {}
        merged = copy.deepcopy(cur) if isinstance(cur, dict) else cur
        if isinstance(merged, dict):
            for k, v in obj.items():
                if k != "$ref" and k not in merged:
                    merged[k] = v
        return resolve_ref(spec, merged, seen)
    return obj


def synthesize_example(
    spec: dict,
    schema: Any,
    depth: int = 0,
    seen: set[str] | None = None,
    keep_body_api_key: bool = False,
    prop_name: str | None = None,
) -> Any:
    if depth > 4:
        return {}
    if seen is None:
        seen = set()
    if not isinstance(schema, dict):
        return None
    if "$ref" in schema:
        ref = schema["$ref"]
        if ref in seen:
            return {}
        schema = resolve_ref(spec, schema, seen)
        seen = seen | {ref}

    if "example" in schema:
        return schema["example"]
    if "examples" in schema and isinstance(schema["examples"], list) and schema["examples"]:
        return schema["examples"][0]
    if "default" in schema:
        return schema["default"]
    if "enum" in schema and isinstance(schema["enum"], list) and schema["enum"]:
        return schema["enum"][0]

    if "allOf" in schema and isinstance(schema["allOf"], list):
        merged: dict[str, Any] = {}
        for part in schema["allOf"]:
            val = synthesize_example(
                spec, part, depth + 1, seen, keep_body_api_key=keep_body_api_key, prop_name=prop_name
            )
            if isinstance(val, dict):
                merged.update(val)
        return merged

    for combiner in ("oneOf", "anyOf"):
        if combiner in schema and isinstance(schema[combiner], list) and schema[combiner]:
            non_null_opts = [o for o in schema[combiner] if not (isinstance(o, dict) and o.get("type") == "null")]
            chosen = non_null_opts[0] if non_null_opts else schema[combiner][0]
            return synthesize_example(
                spec, chosen, depth + 1, seen, keep_body_api_key=keep_body_api_key, prop_name=prop_name
            )

    t = schema.get("type")
    if isinstance(t, list):
        non_null = [x for x in t if x != "null"]
        t = non_null[0] if non_null else "string"

    if t == "object" or "properties" in schema:
        props = schema.get("properties", {})
        required = set(schema.get("required", []))
        out: dict[str, Any] = {}
        if keep_body_api_key and depth == 0:
            out["api_key"] = "{{apiKey}}"
        optional_added = 0
        for p_name, prop_schema in props.items():
            if p_name == "api_key":
                continue
            if p_name in required:
                out[p_name] = synthesize_example(spec, prop_schema, depth + 1, seen, prop_name=p_name)
        for p_name, prop_schema in props.items():
            if p_name == "api_key" or p_name in out:
                continue
            if optional_added >= 6:
                break
            out[p_name] = synthesize_example(spec, prop_schema, depth + 1, seen, prop_name=p_name)
            optional_added += 1
        return out

    if t == "array":
        items = schema.get("items", {})
        return [synthesize_example(spec, items, depth + 1, seen, prop_name=prop_name)]

    if t == "boolean":
        return True
    if t == "integer":
        return 1
    if t == "number":
        return 9.99

    fmt = schema.get("format", "")
    if fmt == "email":
        return "user@example.com"
    if fmt == "uuid":
        return "00000000-0000-0000-0000-000000000000"
    if fmt == "uri" or fmt == "url":
        return "https://example.com"
    if fmt == "date-time":
        return "2026-01-01T00:00:00Z"
    if fmt == "date":
        return "2026-01-01"
    return fallback_string_example(prop_name)


def downgrade_31_to_30(node: Any) -> Any:
    """Convert OpenAPI 3.1.0 schema constructs into strict OpenAPI 3.0.3."""
    if isinstance(node, list):
        return [downgrade_31_to_30(x) for x in node]
    if not isinstance(node, dict):
        return node

    # Handle oneOf: [$ref, {type: 'null'}] -> allOf: [$ref], nullable: true
    if "oneOf" in node and isinstance(node["oneOf"], list) and len(node["oneOf"]) == 2:
        null_items = [x for x in node["oneOf"] if isinstance(x, dict) and x.get("type") == "null"]
        non_null_items = [x for x in node["oneOf"] if not (isinstance(x, dict) and x.get("type") == "null")]
        if len(null_items) == 1 and len(non_null_items) == 1 and "$ref" in non_null_items[0]:
            out = {k: downgrade_31_to_30(v) for k, v in node.items() if k != "oneOf"}
            out["nullable"] = True
            out["allOf"] = [non_null_items[0]]
            return out

    out: dict[str, Any] = {}
    for k, v in node.items():
        if k == "openapi":
            out[k] = "3.0.3"
            continue
        if k == "type" and isinstance(v, list):
            non_null = [t for t in v if t != "null"]
            if len(non_null) == 1:
                out["type"] = non_null[0]
                if "null" in v:
                    out["nullable"] = True
            elif len(non_null) > 1:
                out["oneOf"] = [{"type": t} for t in non_null]
                if "null" in v:
                    out["nullable"] = True
            else:
                out["type"] = "string"
                out["nullable"] = True
            continue
        if k == "type" and v == "null":
            out["type"] = "object"
            out["nullable"] = True
            continue
        if k == "examples" and isinstance(v, list) and v and "example" not in node:
            out["example"] = downgrade_31_to_30(v[0])
            continue
        if k == "exclusiveMinimum" and isinstance(v, (int, float)):
            out["minimum"] = v
            out["exclusiveMinimum"] = True
            continue
        if k == "exclusiveMaximum" and isinstance(v, (int, float)):
            out["maximum"] = v
            out["exclusiveMaximum"] = True
            continue
        if k == "const":
            out["enum"] = [v]
            continue
        out[k] = downgrade_31_to_30(v)
    return out


def extract_operations(spec: dict) -> list[dict[str, Any]]:
    ops: list[dict[str, Any]] = []
    default_security = spec.get("security", [{"apiKey": []}])

    for path, path_item in spec.get("paths", {}).items():
        if not isinstance(path_item, dict):
            continue
        path_params = path_item.get("parameters", [])
        body_only_key = path in BODY_ONLY_API_KEY_PATHS

        for method in HTTP_METHODS:
            if method not in path_item:
                continue
            op = path_item[method]
            if not isinstance(op, dict):
                continue
            tags = op.get("tags") or ["General"]
            tag = tags[0]
            op_id = op.get("operationId") or f"{method}_{slugify(path)}"
            summary = (op.get("summary") or op_id).strip()
            description = (op.get("description") or "").strip()

            all_params = [resolve_ref(spec, p) for p in (path_params + op.get("parameters", []))]
            query_params = []
            path_vars = []
            header_params = []
            for p in all_params:
                if not isinstance(p, dict) or not p.get("name"):
                    continue
                p_in = p.get("in")
                p_schema = resolve_ref(spec, p.get("schema", {}))
                p_example = p.get("example")
                if p_example is None:
                    p_example = synthesize_example(spec, p_schema, prop_name=p["name"])
                item = {
                    "name": p["name"],
                    "required": bool(p.get("required", False)),
                    "description": (p.get("description") or "").strip(),
                    "example": str(p_example) if p_example is not None else "",
                }
                if p_in == "query":
                    query_params.append(item)
                elif p_in == "path":
                    path_vars.append(item)
                elif p_in == "header":
                    header_params.append(item)

            op_security = op.get("security")
            if op_security is None:
                op_security = default_security
            sec_names: set[str] = set()
            for req in op_security:
                if isinstance(req, dict):
                    sec_names.update(req.keys())

            headers: list[dict[str, Any]] = []
            has_body = False
            body_json: Any = None
            req_body = resolve_ref(spec, op.get("requestBody")) if op.get("requestBody") else None
            if isinstance(req_body, dict):
                content = req_body.get("content", {})
                if "application/json" in content:
                    has_body = True
                    media = content["application/json"]
                    if "example" in media:
                        body_json = copy.deepcopy(media["example"])
                    elif "examples" in media and isinstance(media["examples"], dict) and media["examples"]:
                        first_ex = next(iter(media["examples"].values()))
                        first_ex = resolve_ref(spec, first_ex)
                        body_json = copy.deepcopy(first_ex.get("value")) if isinstance(first_ex, dict) else None
                    if body_json is None:
                        body_json = synthesize_example(spec, media.get("schema", {}), keep_body_api_key=body_only_key)
                    elif body_only_key and isinstance(body_json, dict) and "api_key" not in body_json:
                        body_json = {"api_key": "{{apiKey}}", **body_json}

            if has_body:
                headers.append({"name": "Content-Type", "value": "application/json", "enabled": True})

            if "analyticsApiKey" in sec_names:
                headers.append({"name": "Authorization", "value": "Bearer {{analyticsKey}}", "enabled": True, "env_var": "BILLDOG_ANALYTICS_KEY", "bearer": True})
            elif "scimToken" in sec_names:
                headers.append({"name": "Authorization", "value": "Bearer {{scimToken}}", "enabled": True, "env_var": "BILLDOG_SCIM_TOKEN", "bearer": True})
            elif ("apiKey" in sec_names or "billdogApiKey" in sec_names) and not body_only_key:
                is_admin = tag in ("Auth Admin",)
                var = "{{secretKey}}" if is_admin else "{{apiKey}}"
                env_var = "BILLDOG_SECRET_KEY" if is_admin else "BILLDOG_API_KEY"
                headers.append({"name": "X-BillDog-API-Key", "value": var, "enabled": True, "env_var": env_var})

            if "billdogSession" in sec_names:
                headers.append({"name": "X-BillDog-Session", "value": "{{sessionToken}}", "enabled": False, "env_var": "BILLDOG_SESSION_TOKEN"})
            if "billdogDevice" in sec_names:
                headers.append({"name": "X-BillDog-Device", "value": "{{deviceId}}", "enabled": False, "env_var": "BILLDOG_DEVICE_ID"})
                headers.append({"name": "X-BillDog-Device-Key", "value": "{{deviceKey}}", "enabled": False, "env_var": "BILLDOG_DEVICE_KEY"})

            existing_h = {h["name"].lower() for h in headers}
            for hp in header_params:
                if hp["name"].lower() not in existing_h:
                    headers.append({"name": hp["name"], "value": hp["example"], "enabled": hp["required"]})

            ops.append({
                "tag": tag,
                "path": path,
                "method": method.upper(),
                "operationId": op_id,
                "summary": summary,
                "description": description,
                "query_params": query_params,
                "path_vars": path_vars,
                "headers": headers,
                "has_body": has_body,
                "body_json": body_json,
                "body_only_key": body_only_key,
                "security": sorted(sec_names),
            })
    return ops


def generate_openapi(source_spec: dict, out_dir: Path) -> tuple[dict, dict]:
    spec_31 = build_public_spec(source_spec)
    spec_30 = downgrade_31_to_30(spec_31)

    for folder in (out_dir / "openapi", out_dir / "apidog"):
        folder.mkdir(parents=True, exist_ok=True)

    with open(out_dir / "openapi" / "openapi.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(spec_31, f, sort_keys=False, allow_unicode=True, width=120)
    with open(out_dir / "openapi" / "openapi.json", "w", encoding="utf-8") as f:
        json.dump(spec_31, f, indent=2, ensure_ascii=False)
        f.write("\n")
    with open(out_dir / "openapi" / "openapi-3.0.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(spec_30, f, sort_keys=False, allow_unicode=True, width=120)
    with open(out_dir / "openapi" / "openapi-3.0.json", "w", encoding="utf-8") as f:
        json.dump(spec_30, f, indent=2, ensure_ascii=False)
        f.write("\n")

    shutil.copyfile(out_dir / "openapi" / "openapi.yaml", out_dir / "apidog" / "openapi.yaml")
    shutil.copyfile(out_dir / "openapi" / "openapi.json", out_dir / "apidog" / "openapi.json")

    return spec_31, spec_30


def escape_bru_block(text: str) -> str:
    return "\n".join("  " + line if line else "" for line in text.splitlines())


def generate_bruno(ops: list[dict], out_dir: Path) -> None:
    bruno_dir = out_dir / "bruno"
    if bruno_dir.exists():
        shutil.rmtree(bruno_dir)
    (bruno_dir / "environments").mkdir(parents=True, exist_ok=True)

    bruno_json = {
        "version": "1",
        "name": "BillDog API",
        "type": "collection",
        "ignore": ["node_modules", ".git"],
    }
    (bruno_dir / "bruno.json").write_text(json.dumps(bruno_json, indent=2) + "\n", encoding="utf-8")

    collection_bru = """headers {
  X-BillDog-API-Key: {{apiKey}}
}

docs {
  # BillDog API Collection

  Official Bruno collection for the BillDog REST API (`https://api.billdog.io/v1`).

  ## Authentication
  Select either the **Production** or **Sandbox** environment and fill in your key:
  - `apiKey`: Project public key (`bd_public_live_...` or `bd_public_test_...`)
  - `secretKey`: Project secret key (`bd_secret_live_...` or `bd_secret_test_...`) for server/admin endpoints
  - `sessionToken`: BillDog Auth session JWT (`X-BillDog-Session`)
  - `deviceId` / `deviceKey`: Anonymous device proof headers
  - `analyticsKey`: MCP / Analytics key (`bd_mcp_...`) for `/public-analytics-api`
  - `scimToken`: SCIM bearer token for `/scim-v2`
}
"""
    (bruno_dir / "collection.bru").write_text(collection_bru, encoding="utf-8")

    prod_env = """vars {
  baseUrl: https://api.billdog.io/v1
  deviceId: $BillDogAnonymousID:00000000-0000-0000-0000-000000000000
}
vars:secret [
  apiKey,
  secretKey,
  sessionToken,
  deviceKey,
  analyticsKey,
  scimToken
]
"""
    (bruno_dir / "environments" / "Production.bru").write_text(prod_env, encoding="utf-8")
    (bruno_dir / "environments" / "Sandbox.bru").write_text(prod_env, encoding="utf-8")

    by_tag: dict[str, list[dict]] = {}
    for op in ops:
        by_tag.setdefault(op["tag"], []).append(op)

    for tag_idx, (tag, tag_ops) in enumerate(by_tag.items(), start=1):
        tag_dir = bruno_dir / safe_filename(tag)
        tag_dir.mkdir(parents=True, exist_ok=True)
        (tag_dir / "folder.bru").write_text(f"meta {{\n  name: {tag}\n  seq: {tag_idx}\n}}\n", encoding="utf-8")

        used_names: set[str] = set()
        for seq, op in enumerate(tag_ops, start=1):
            base_name = safe_filename(op["summary"])
            fname = base_name
            suffix = 2
            while fname.lower() in used_names:
                fname = f"{base_name} ({suffix})"
                suffix += 1
            used_names.add(fname.lower())

            bru_path = re.sub(r"\{([^}]+)\}", r":\1", op["path"])
            method_l = op["method"].lower()
            body_type = "json" if op["has_body"] else "none"

            lines = [
                "meta {",
                f"  name: {op['summary']}",
                "  type: http",
                f"  seq: {seq}",
                "}",
                "",
                f"{method_l} {{",
                f"  url: {{{{baseUrl}}}}{bru_path}",
                f"  body: {body_type}",
                "  auth: none",
                "}",
            ]

            if op["query_params"]:
                lines += ["", "params:query {"]
                for qp in op["query_params"]:
                    prefix = "" if qp["required"] else "~"
                    lines.append(f"  {prefix}{qp['name']}: {qp['example']}")
                lines.append("}")

            if op["path_vars"]:
                lines += ["", "params:path {"]
                for pv in op["path_vars"]:
                    lines.append(f"  {pv['name']}: {pv['example']}")
                lines.append("}")

            if op["headers"]:
                lines += ["", "headers {"]
                for h in op["headers"]:
                    prefix = "" if h["enabled"] else "~"
                    lines.append(f"  {prefix}{h['name']}: {h['value']}")
                lines.append("}")

            if op["has_body"]:
                pretty = json.dumps(op["body_json"] if op["body_json"] is not None else {}, indent=2, ensure_ascii=False)
                lines += ["", "body:json {", escape_bru_block(pretty), "}"]

            if op["description"]:
                safe_doc = op["description"].replace("\n}", "\n }")
                lines += ["", "docs {", escape_bru_block(safe_doc), "}"]

            (tag_dir / f"{fname}.bru").write_text("\n".join(lines) + "\n", encoding="utf-8")


def replace_body_vars(body_obj: Any, replacer) -> Any:
    if isinstance(body_obj, str):
        return replacer(body_obj)
    if isinstance(body_obj, list):
        return [replace_body_vars(x, replacer) for x in body_obj]
    if isinstance(body_obj, dict):
        return {k: replace_body_vars(v, replacer) for k, v in body_obj.items()}
    return body_obj


def generate_hoppscotch(ops: list[dict], out_dir: Path) -> None:
    hopp_dir = out_dir / "hoppscotch"
    hopp_dir.mkdir(parents=True, exist_ok=True)

    by_tag: dict[str, list[dict]] = {}
    for op in ops:
        by_tag.setdefault(op["tag"], []).append(op)

    def hopp_var(val: str) -> str:
        return val.replace("{{", "<<").replace("}}", ">>")

    folders = []
    for tag, tag_ops in by_tag.items():
        reqs = []
        for op in tag_ops:
            endpoint = f"<<baseUrl>>{op['path']}"
            headers = [
                {
                    "key": h["name"],
                    "value": hopp_var(h["value"]),
                    "active": bool(h["enabled"]),
                    "description": "",
                }
                for h in op["headers"]
            ]
            params = [
                {
                    "key": qp["name"],
                    "value": qp["example"],
                    "active": bool(qp["required"]),
                    "description": qp["description"],
                }
                for qp in op["query_params"]
            ]
            if op["has_body"]:
                b_obj = replace_body_vars(op["body_json"] if op["body_json"] is not None else {}, hopp_var)
                body = {
                    "contentType": "application/json",
                    "body": json.dumps(b_obj, indent=2, ensure_ascii=False),
                }
            else:
                body = {"contentType": None, "body": None}

            reqs.append({
                "v": "15",
                "name": op["summary"],
                "method": op["method"],
                "endpoint": endpoint,
                "params": params,
                "headers": headers,
                "preRequestScript": "",
                "testScript": "",
                "auth": {"authType": "inherit", "authActive": True},
                "body": body,
                "requestVariables": [
                    {"key": pv["name"], "value": pv["example"], "active": True}
                    for pv in op["path_vars"]
                ],
                "responses": {},
                "description": op["description"] or None,
            })

        folders.append({
            "v": 11,
            "name": tag,
            "folders": [],
            "requests": reqs,
            "auth": {"authType": "inherit", "authActive": True},
            "headers": [],
            "variables": [],
            "description": None,
        })

    collection = {
        "v": 11,
        "name": "BillDog API",
        "folders": folders,
        "requests": [],
        "auth": {"authType": "none", "authActive": True},
        "headers": [
            {"key": "X-BillDog-API-Key", "value": "<<apiKey>>", "active": True, "description": "BillDog project API key"}
        ],
        "variables": [
            {"key": "baseUrl", "initialValue": PUBLIC_SERVER_URL, "currentValue": PUBLIC_SERVER_URL, "secret": False},
            {"key": "apiKey", "initialValue": "bd_public_test_your_key_here", "currentValue": "", "secret": True},
            {"key": "secretKey", "initialValue": "bd_secret_test_your_key_here", "currentValue": "", "secret": True},
            {"key": "sessionToken", "initialValue": "", "currentValue": "", "secret": True},
            {"key": "deviceId", "initialValue": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000", "currentValue": "", "secret": False},
            {"key": "deviceKey", "initialValue": "", "currentValue": "", "secret": True},
            {"key": "analyticsKey", "initialValue": "bd_mcp_your_key_here", "currentValue": "", "secret": True},
            {"key": "scimToken", "initialValue": "", "currentValue": "", "secret": True},
        ],
        "description": "Official BillDog REST API collection (https://api.billdog.io/v1) for paywalls, subscriptions, offerings, experiments, analytics, messaging, surveys, and BillDog Auth.",
    }

    (hopp_dir / "billdog-api.hoppscotch.json").write_text(
        json.dumps(collection, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    env = [
        {
            "v": 2,
            "id": "billdog-production",
            "name": "BillDog Production",
            "variables": [
                {"key": "baseUrl", "initialValue": PUBLIC_SERVER_URL, "currentValue": PUBLIC_SERVER_URL, "secret": False},
                {"key": "apiKey", "initialValue": "bd_public_live_your_key_here", "currentValue": "", "secret": True},
                {"key": "secretKey", "initialValue": "bd_secret_live_your_key_here", "currentValue": "", "secret": True},
                {"key": "sessionToken", "initialValue": "", "currentValue": "", "secret": True},
                {"key": "deviceId", "initialValue": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000", "currentValue": "", "secret": False},
                {"key": "deviceKey", "initialValue": "", "currentValue": "", "secret": True},
                {"key": "analyticsKey", "initialValue": "bd_mcp_your_key_here", "currentValue": "", "secret": True},
                {"key": "scimToken", "initialValue": "", "currentValue": "", "secret": True},
            ],
        }
    ]
    (hopp_dir / "billdog-production.env.json").write_text(
        json.dumps(env, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )


def generate_insomnia(ops: list[dict], out_dir: Path) -> None:
    ins_dir = out_dir / "insomnia"
    ins_dir.mkdir(parents=True, exist_ok=True)

    wrk_id = stable_id("wrk", "billdog-api-workspace")
    env_base_id = stable_id("env", "billdog-base-env")
    env_prod_id = stable_id("env", "billdog-prod-env")
    env_sand_id = stable_id("env", "billdog-sandbox-env")

    resources: list[dict[str, Any]] = [
        {
            "_id": wrk_id,
            "parentId": None,
            "name": "BillDog API",
            "description": "Official BillDog REST API collection (https://api.billdog.io/v1).",
            "scope": "collection",
            "_type": "workspace",
        },
        {
            "_id": env_base_id,
            "parentId": wrk_id,
            "name": "Base Environment",
            "data": {
                "baseUrl": PUBLIC_SERVER_URL,
                "apiKey": "bd_public_test_your_key_here",
                "secretKey": "bd_secret_test_your_key_here",
                "sessionToken": "",
                "deviceId": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
                "deviceKey": "",
                "analyticsKey": "bd_mcp_your_key_here",
                "scimToken": "",
            },
            "isPrivate": False,
            "_type": "environment",
        },
        {
            "_id": env_prod_id,
            "parentId": env_base_id,
            "name": "Production",
            "data": {
                "baseUrl": PUBLIC_SERVER_URL,
                "apiKey": "bd_public_live_your_key_here",
                "secretKey": "bd_secret_live_your_key_here",
            },
            "isPrivate": False,
            "_type": "environment",
        },
        {
            "_id": env_sand_id,
            "parentId": env_base_id,
            "name": "Sandbox",
            "data": {
                "baseUrl": PUBLIC_SERVER_URL,
                "apiKey": "bd_public_test_your_key_here",
                "secretKey": "bd_secret_test_your_key_here",
            },
            "isPrivate": False,
            "_type": "environment",
        },
    ]

    by_tag: dict[str, list[dict]] = {}
    for op in ops:
        by_tag.setdefault(op["tag"], []).append(op)

    def ins_var(val: str) -> str:
        return re.sub(r"\{\{(\w+)\}\}", r"{{ _.\1 }}", val)

    for tag_idx, (tag, tag_ops) in enumerate(by_tag.items()):
        fld_id = stable_id("fld", f"tag:{tag}")
        resources.append({
            "_id": fld_id,
            "parentId": wrk_id,
            "name": tag,
            "description": "",
            "environment": {},
            "metaSortKey": tag_idx * 1000,
            "_type": "request_group",
        })
        for op_idx, op in enumerate(tag_ops):
            req_id = stable_id("req", f"{op['method']}:{op['path']}")
            url = f"{{{{ _.baseUrl }}}}{op['path']}"
            headers = [
                {
                    "name": h["name"],
                    "value": ins_var(h["value"]),
                    "disabled": not bool(h["enabled"]),
                }
                for h in op["headers"]
            ]
            params = [
                {
                    "name": qp["name"],
                    "value": qp["example"],
                    "description": qp["description"],
                    "disabled": not bool(qp["required"]),
                }
                for qp in op["query_params"]
            ]
            body: dict[str, Any] = {}
            if op["has_body"]:
                b_obj = replace_body_vars(op["body_json"] if op["body_json"] is not None else {}, ins_var)
                body = {
                    "mimeType": "application/json",
                    "text": json.dumps(b_obj, indent=2, ensure_ascii=False),
                }
            resources.append({
                "_id": req_id,
                "parentId": fld_id,
                "url": url,
                "name": op["summary"],
                "description": op["description"],
                "method": op["method"],
                "body": body,
                "parameters": params,
                "headers": headers,
                "authentication": {},
                "metaSortKey": op_idx * 100,
                "settingStoreCookies": True,
                "settingSendCookies": True,
                "settingFollowRedirects": "global",
                "_type": "request",
            })

    export = {
        "_type": "export",
        "__export_format": 4,
        "__export_source": "billdog-api-generator:1.0.0",
        "resources": resources,
    }
    (ins_dir / "billdog-api.insomnia.json").write_text(
        json.dumps(export, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )


def generate_kong(spec_30: dict, ops: list[dict], out_dir: Path) -> None:
    kong_dir = out_dir / "kong"
    kong_dir.mkdir(parents=True, exist_ok=True)

    by_path: dict[str, dict[str, Any]] = {}
    for op in ops:
        entry = by_path.setdefault(op["path"], {"methods": [], "tags": set()})
        if op["method"] not in entry["methods"]:
            entry["methods"].append(op["method"])
        entry["tags"].add(slugify(op["tag"]))

    routes = []
    for path, info in by_path.items():
        if "{" in path:
            regex_path = "~^" + re.sub(r"\{[^}]+\}", "[^/]+", path) + "$"
            kong_paths = [regex_path]
        else:
            kong_paths = [path]
        routes.append({
            "name": f"billdog-{slugify(path)}",
            "methods": info["methods"],
            "paths": kong_paths,
            "strip_path": False,
            "tags": ["billdog"] + sorted(info["tags"]),
        })

    kong_config = {
        "_format_version": "3.0",
        "_info": {"select_tags": ["billdog"]},
        "services": [
            {
                "name": "billdog-api",
                "url": PUBLIC_SERVER_URL,
                "tags": ["billdog", "public-edge"],
                "routes": routes,
            }
        ],
    }
    with open(kong_dir / "kong.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(kong_config, f, sort_keys=False, allow_unicode=True, width=120)

    with open(kong_dir / "konnect-portal-spec.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(spec_30, f, sort_keys=False, allow_unicode=True, width=120)


def format_curl_command(op: dict) -> str:
    url_path = op["path"]
    for pv in op["path_vars"]:
        url_path = url_path.replace("{" + pv["name"] + "}", pv["example"])
    req_q = [qp for qp in op["query_params"] if qp["required"]]
    qs = ""
    if req_q:
        qs = "?" + "&".join(f"{qp['name']}={qp['example']}" for qp in req_q)

    lines = [f'curl -sS -X {op["method"]} "${{BILLDOG_BASE_URL:-{PUBLIC_SERVER_URL}}}{url_path}{qs}" \\']
    for h in op["headers"]:
        if not h["enabled"]:
            continue
        if h.get("env_var"):
            val = f'Bearer ${{{h["env_var"]}}}' if h.get("bearer") else f'${{{h["env_var"]}}}'
            lines.append(f'  -H "{h["name"]}: {val}" \\')
        else:
            lines.append(f'  -H "{h["name"]}: {h["value"]}" \\')

    if op["has_body"]:
        body_obj = op["body_json"] if op["body_json"] is not None else {}
        body_str = json.dumps(body_obj, indent=2, ensure_ascii=False)
        if op["body_only_key"] and "{{apiKey}}" in body_str:
            # Interpolate $BILLDOG_API_KEY cleanly in bash
            body_str = body_str.replace("'", "'\"'\"'").replace("{{apiKey}}", "'\"${BILLDOG_API_KEY}\"'")
        else:
            body_str = body_str.replace("'", "'\"'\"'")
        lines.append(f"  -d '{body_str}'")
    else:
        lines[-1] = lines[-1].rstrip(" \\")
    return "\n".join(lines)


def generate_curl(ops: list[dict], out_dir: Path) -> None:
    curl_dir = out_dir / "curl"
    if curl_dir.exists():
        shutil.rmtree(curl_dir)
    curl_dir.mkdir(parents=True, exist_ok=True)

    env_example = f"""# Copy to curl/env.sh and fill in your BillDog API keys
export BILLDOG_BASE_URL="{PUBLIC_SERVER_URL}"
export BILLDOG_API_KEY="bd_public_test_your_key_here"
export BILLDOG_SECRET_KEY="bd_secret_test_your_key_here"
export BILLDOG_SESSION_TOKEN=""
export BILLDOG_DEVICE_ID="$BillDogAnonymousID:00000000-0000-0000-0000-000000000000"
export BILLDOG_DEVICE_KEY=""
export BILLDOG_ANALYTICS_KEY="bd_mcp_your_key_here"
export BILLDOG_SCIM_TOKEN=""
"""
    (curl_dir / "env.sh.example").write_text(env_example, encoding="utf-8")

    by_tag: dict[str, list[dict]] = {}
    for op in ops:
        by_tag.setdefault(op["tag"], []).append(op)

    md_lines = [
        "# BillDog API — cURL Reference & Shell Collection",
        "",
        f"Base URL: `{PUBLIC_SERVER_URL}`",
        "",
        "## Quick Start",
        "",
        "```bash",
        "cp curl/env.sh.example curl/env.sh",
        "# Edit curl/env.sh with your bd_public_... or bd_secret_... key",
        "source curl/env.sh",
        "source curl/offerings.sh",
        "billdog_listofferings",
        "```",
        "",
        "## Endpoints by Category",
        "",
    ]
    for tag in by_tag:
        anchor = slugify(tag)
        md_lines.append(f"- [{tag}](#{anchor}) (`curl/{anchor}.sh` — {len(by_tag[tag])} endpoints)")
    md_lines.append("")

    for tag, tag_ops in by_tag.items():
        tag_slug = slugify(tag)
        md_lines += [f"## {tag}", ""]

        sh_lines = [
            "#!/usr/bin/env bash",
            f"# BillDog API — {tag} (cURL helper functions)",
            "# Usage: source curl/env.sh && source curl/" + f"{tag_slug}.sh",
            "",
            f'BILLDOG_BASE_URL="${{BILLDOG_BASE_URL:-{PUBLIC_SERVER_URL}}}"',
            "",
        ]

        used_funcs: set[str] = set()
        for op in tag_ops:
            cmd = format_curl_command(op)
            fn_base = "billdog_" + re.sub(r"[^a-zA-Z0-9]+", "_", op["operationId"].lower()).strip("_")
            fn_name = fn_base
            i = 2
            while fn_name in used_funcs:
                fn_name = f"{fn_base}_{i}"
                i += 1
            used_funcs.add(fn_name)

            md_lines += [
                f"### `{op['method']} {op['path']}` — {op['summary']}",
                "",
                "```bash",
                cmd,
                "```",
                "",
            ]

            sh_lines += [
                f"# {op['method']} {op['path']} — {op['summary']}",
                f"{fn_name}() {{",
                "\n".join("  " + line for line in cmd.splitlines()),
                "}",
                "",
            ]

        sh_path = curl_dir / f"{tag_slug}.sh"
        sh_path.write_text("\n".join(sh_lines), encoding="utf-8")
        os.chmod(sh_path, 0o755)

    (curl_dir / "README.md").write_text("\n".join(md_lines), encoding="utf-8")


def generate_postman(ops: list[dict], out_dir: Path) -> None:
    pm_dir = out_dir / "postman"
    pm_dir.mkdir(parents=True, exist_ok=True)

    by_tag: dict[str, list[dict]] = {}
    for op in ops:
        by_tag.setdefault(op["tag"], []).append(op)

    folders = []
    for tag, tag_ops in by_tag.items():
        items = []
        for op in tag_ops:
            pm_path = re.sub(r"\{([^}]+)\}", r":\1", op["path"])
            path_segments = [seg for seg in pm_path.lstrip("/").split("/") if seg]

            req_q = [qp for qp in op["query_params"] if qp["required"]]
            raw_qs = ""
            if req_q:
                raw_qs = "?" + "&".join(f"{qp['name']}={qp['example']}" for qp in req_q)
            raw_url = f"{{{{baseUrl}}}}{pm_path}{raw_qs}"

            url_obj: dict[str, Any] = {
                "raw": raw_url,
                "host": ["{{baseUrl}}"],
                "path": path_segments,
            }
            if op["query_params"]:
                url_obj["query"] = [
                    {
                        "key": qp["name"],
                        "value": qp["example"],
                        "description": qp["description"],
                        "disabled": not bool(qp["required"]),
                    }
                    for qp in op["query_params"]
                ]
            if op["path_vars"]:
                url_obj["variable"] = [
                    {
                        "key": pv["name"],
                        "value": pv["example"],
                        "description": pv["description"],
                    }
                    for pv in op["path_vars"]
                ]

            headers = [
                {
                    "key": h["name"],
                    "value": h["value"],
                    "type": "text",
                    "disabled": not bool(h["enabled"]),
                }
                for h in op["headers"]
            ]

            req_obj: dict[str, Any] = {
                "method": op["method"],
                "header": headers,
                "url": url_obj,
                "description": op["description"],
            }
            if op["has_body"]:
                body_obj = op["body_json"] if op["body_json"] is not None else {}
                req_obj["body"] = {
                    "mode": "raw",
                    "raw": json.dumps(body_obj, indent=2, ensure_ascii=False),
                    "options": {"raw": {"language": "json"}},
                }

            items.append({
                "name": op["summary"],
                "request": req_obj,
                "response": [],
            })

        folders.append({
            "name": tag,
            "item": items,
        })

    collection = {
        "info": {
            "_postman_id": stable_uuid("postman-collection:billdog-api"),
            "name": "BillDog API",
            "description": (
                "Official Postman Collection v2.1 for the BillDog REST API (`https://api.billdog.io/v1`) — "
                "covering paywalls, subscriptions, offerings, placements, experiments, analytics, messaging, "
                "surveys, virtual currencies, SCIM 2.0, and BillDog Auth.\n\n"
                "Full documentation: https://billdog.io/docs/api-reference"
            ),
            "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json",
        },
        "item": folders,
        "variable": [
            {"key": "baseUrl", "value": PUBLIC_SERVER_URL, "type": "string"},
            {"key": "apiKey", "value": "bd_public_test_your_key_here", "type": "string"},
            {"key": "secretKey", "value": "bd_secret_test_your_key_here", "type": "string"},
            {"key": "sessionToken", "value": "", "type": "string"},
            {"key": "deviceId", "value": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000", "type": "string"},
            {"key": "deviceKey", "value": "", "type": "string"},
            {"key": "analyticsKey", "value": "bd_mcp_your_key_here", "type": "string"},
            {"key": "scimToken", "value": "", "type": "string"},
        ],
    }

    (pm_dir / "billdog-api.postman_collection.json").write_text(
        json.dumps(collection, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    for env_slug, env_name, pub_placeholder, sec_placeholder in (
        ("production", "BillDog Production", "bd_public_live_your_key_here", "bd_secret_live_your_key_here"),
        ("sandbox", "BillDog Sandbox", "bd_public_test_your_key_here", "bd_secret_test_your_key_here"),
    ):
        pm_env = {
            "id": stable_uuid(f"postman-env:{env_slug}"),
            "name": env_name,
            "values": [
                {"key": "baseUrl", "value": PUBLIC_SERVER_URL, "type": "default", "enabled": True},
                {"key": "apiKey", "value": pub_placeholder, "type": "secret", "enabled": True},
                {"key": "secretKey", "value": sec_placeholder, "type": "secret", "enabled": True},
                {"key": "sessionToken", "value": "", "type": "secret", "enabled": True},
                {"key": "deviceId", "value": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000", "type": "default", "enabled": True},
                {"key": "deviceKey", "value": "", "type": "secret", "enabled": True},
                {"key": "analyticsKey", "value": "bd_mcp_your_key_here", "type": "secret", "enabled": True},
                {"key": "scimToken", "value": "", "type": "secret", "enabled": True},
            ],
            "_postman_variable_scope": "environment",
        }
        (pm_dir / f"billdog-{env_slug}.postman_environment.json").write_text(
            json.dumps(pm_env, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )


def generate_http(ops: list[dict], out_dir: Path) -> None:
    """Generate VS Code REST Client & JetBrains HTTP Client `.http` files + env JSON."""
    http_dir = out_dir / "http"
    if http_dir.exists():
        shutil.rmtree(http_dir)
    http_dir.mkdir(parents=True, exist_ok=True)

    env_json = {
        "production": {
            "baseUrl": PUBLIC_SERVER_URL,
            "apiKey": "bd_public_live_your_key_here",
            "secretKey": "bd_secret_live_your_key_here",
            "sessionToken": "",
            "deviceId": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
            "deviceKey": "",
            "analyticsKey": "bd_mcp_your_key_here",
            "scimToken": "",
        },
        "sandbox": {
            "baseUrl": PUBLIC_SERVER_URL,
            "apiKey": "bd_public_test_your_key_here",
            "secretKey": "bd_secret_test_your_key_here",
            "sessionToken": "",
            "deviceId": "$BillDogAnonymousID:00000000-0000-0000-0000-000000000000",
            "deviceKey": "",
            "analyticsKey": "bd_mcp_your_key_here",
            "scimToken": "",
        },
    }
    (http_dir / "http-client.env.json").write_text(
        json.dumps(env_json, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    (http_dir / "http-client.private.env.json.example").write_text(
        json.dumps(
            {
                "production": {
                    "apiKey": "bd_public_live_your_key_here",
                    "secretKey": "bd_secret_live_your_key_here",
                    "analyticsKey": "bd_mcp_your_key_here",
                },
                "sandbox": {
                    "apiKey": "bd_public_test_your_key_here",
                    "secretKey": "bd_secret_test_your_key_here",
                    "analyticsKey": "bd_mcp_your_key_here",
                },
            },
            indent=2,
            ensure_ascii=False,
        )
        + "\n",
        encoding="utf-8",
    )

    by_tag: dict[str, list[dict]] = {}
    for op in ops:
        by_tag.setdefault(op["tag"], []).append(op)

    readme_lines = [
        "# BillDog API — IDE `.http` Files (VS Code & JetBrains)",
        "",
        f"Base URL: `{PUBLIC_SERVER_URL}`",
        "",
        "Works directly inside:",
        "- **JetBrains IDEs** (IntelliJ IDEA, WebStorm, PyCharm, GoLand, Rider) — built-in HTTP Client",
        "- **VS Code / Cursor** — [REST Client (`humao.rest-client`)](https://marketplace.visualstudio.com/items?itemName=humao.rest-client)",
        "",
        "## Quick Start",
        "",
        "### JetBrains HTTP Client",
        "1. Copy `http/http-client.private.env.json.example` to `http/http-client.private.env.json` (gitignored) and add your keys.",
        "2. Open any `.http` file below, pick the `production` or `sandbox` environment, and click the green play icon.",
        "",
        "### VS Code / Cursor REST Client",
        "Add the environments from `http/http-client.env.json` to your workspace `.vscode/settings.json` under `rest-client.environmentVariables` (or define `@baseUrl` / `@apiKey` at the top of a file), then click **Send Request** above any endpoint.",
        "",
        "## Files by Category",
        "",
    ]

    for tag, tag_ops in by_tag.items():
        tag_slug = slugify(tag)
        readme_lines.append(f"- [{tag}](./{tag_slug}.http) — {len(tag_ops)} endpoints")

        file_lines = [
            f"# BillDog API — {tag}",
            "# Compatible with JetBrains HTTP Client & VS Code REST Client (humao.rest-client)",
            "# Environments: http/http-client.env.json (override secrets in http/http-client.private.env.json)",
            "",
        ]
        for op in tag_ops:
            url_path = op["path"]
            for pv in op["path_vars"]:
                url_path = url_path.replace("{" + pv["name"] + "}", pv["example"])
            req_q = [qp for qp in op["query_params"] if qp["required"]]
            qs = ""
            if req_q:
                qs = "?" + "&".join(f"{qp['name']}={qp['example']}" for qp in req_q)

            file_lines.append(f"### {op['summary']}")
            file_lines.append(f"# {op['method']} {op['path']} ({op['operationId']})")
            if op["path_vars"]:
                pv_desc = ", ".join(f"{pv['name']}={pv['example']}" for pv in op["path_vars"])
                file_lines.append(f"# Path params: {pv_desc}")
            opt_q = [qp for qp in op["query_params"] if not qp["required"]]
            if opt_q:
                opt_desc = ", ".join(f"{qp['name']}={qp['example']}" for qp in opt_q)
                file_lines.append(f"# Optional query params: {opt_desc}")

            file_lines.append(f"{op['method']} {{{{baseUrl}}}}{url_path}{qs}")
            for h in op["headers"]:
                prefix = "" if h["enabled"] else "# "
                file_lines.append(f"{prefix}{h['name']}: {h['value']}")

            if op["has_body"]:
                body_obj = op["body_json"] if op["body_json"] is not None else {}
                file_lines.append("")
                file_lines.append(json.dumps(body_obj, indent=2, ensure_ascii=False))
            file_lines.append("")

        (http_dir / f"{tag_slug}.http").write_text("\n".join(file_lines), encoding="utf-8")

    (http_dir / "README.md").write_text("\n".join(readme_lines) + "\n", encoding="utf-8")


def generate_apis_guru(spec_30: dict, out_dir: Path) -> None:
    """Generate an APIs.guru OpenAPI Directory-ready OpenAPI 3.0.3 spec."""
    ag_dir = out_dir / "apis-guru"
    ag_dir.mkdir(parents=True, exist_ok=True)

    ag_spec = copy.deepcopy(spec_30)
    info = ag_spec.setdefault("info", {})
    info["x-apisguru-categories"] = ["payment", "analytics", "developer_tools"]
    info["x-logo"] = {
        "url": "https://billdog.io/billdog-logo.png",
        "backgroundColor": "#FFFFFF",
    }
    info["x-origin"] = [
        {
            "format": "openapi",
            "url": "https://raw.githubusercontent.com/billdogai/billdog-api/main/openapi/openapi-3.0.yaml",
            "version": "3.0",
        }
    ]
    info["x-providerName"] = "billdog.io"

    with open(ag_dir / "openapi.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(ag_spec, f, sort_keys=False, allow_unicode=True, width=120)

    version = info.get("version", "1.0.0")
    ag_readme = f"""# BillDog API — APIs.guru OpenAPI Directory Spec

This directory contains a clean OpenAPI 3.0.3 specification annotated with `x-apisguru-categories`, `x-logo`, `x-origin`, and `x-providerName` metadata for inclusion in [`APIs-guru/openapi-directory`](https://github.com/APIs-guru/openapi-directory).

## Submitting / Updating on APIs.guru

1. Fork and clone `https://github.com/APIs-guru/openapi-directory`.
2. Copy [`openapi.yaml`](./openapi.yaml) to:
   ```text
   APIs/billdog.io/{version}/openapi.yaml
   ```
3. Run the directory validator and open a Pull Request, or submit via the [APIs.guru Add API form](https://apis.guru/add-api/) pointing to:
   ```text
   https://raw.githubusercontent.com/billdogai/billdog-api/main/apis-guru/openapi.yaml
   ```
"""
    (ag_dir / "README.md").write_text(ag_readme, encoding="utf-8")


def main() -> None:
    if len(sys.argv) < 3:
        print("Usage: generate.py <source_openapi.yaml> <output_repo_dir>")
        sys.exit(1)

    source_path = Path(sys.argv[1]).resolve()
    out_dir = Path(sys.argv[2]).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    with open(source_path, "r", encoding="utf-8") as f:
        source_spec = yaml.safe_load(f)

    spec_31, spec_30 = generate_openapi(source_spec, out_dir)
    ops = extract_operations(spec_31)

    generate_postman(ops, out_dir)
    generate_bruno(ops, out_dir)
    generate_hoppscotch(ops, out_dir)
    generate_insomnia(ops, out_dir)
    generate_http(ops, out_dir)
    generate_kong(spec_30, ops, out_dir)
    generate_curl(ops, out_dir)
    generate_apis_guru(spec_30, out_dir)
    generate_swaggerhub(out_dir)

    print(f"Generated all public API client packages & specs for {len(ops)} operations across {len(spec_31.get('paths', {}))} paths in {out_dir}")


if __name__ == "__main__":
    main()
