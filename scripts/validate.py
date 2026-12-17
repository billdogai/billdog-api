#!/usr/bin/env python3
"""
Validate all generated OpenAPI specifications, API client collections,
IDE `.http` files, gateway configs, and cURL scripts in billdog-api.
"""

from __future__ import annotations

import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

import yaml

ROOT = Path(__file__).resolve().parent.parent
HTTP_METHODS = ("get", "post", "put", "patch", "delete")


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


def verify_internal_refs(spec: dict, label: str) -> None:
    refs: set[tuple[str, str]] = set()
    collect_refs(spec, refs)
    comps = spec.get("components", {})
    missing = [f"#/components/{sec}/{name}" for sec, name in sorted(refs) if name not in comps.get(sec, {})]
    assert not missing, f"{label}: broken $refs: {missing}"


def count_paths_and_ops(spec: dict) -> tuple[int, int]:
    paths = spec.get("paths", {})
    op_count = sum(
        1
        for pi in paths.values()
        if isinstance(pi, dict)
        for m in HTTP_METHODS
        if m in pi
    )
    return len(paths), op_count


def main() -> None:
    # 1. Core OpenAPI 3.1 & 3.0 specs
    oa31_yaml = yaml.safe_load((ROOT / "openapi/openapi.yaml").read_text(encoding="utf-8"))
    oa31_json = json.loads((ROOT / "openapi/openapi.json").read_text(encoding="utf-8"))
    oa30_yaml = yaml.safe_load((ROOT / "openapi/openapi-3.0.yaml").read_text(encoding="utf-8"))
    oa30_json = json.loads((ROOT / "openapi/openapi-3.0.json").read_text(encoding="utf-8"))

    assert oa31_yaml["openapi"] == "3.1.0"
    assert oa30_yaml["openapi"] == "3.0.3"
    assert oa31_yaml == oa31_json, "openapi.yaml and openapi.json diverged"
    assert oa30_yaml == oa30_json, "openapi-3.0.yaml and openapi-3.0.json diverged"

    n_paths, n_ops = count_paths_and_ops(oa31_yaml)
    n_tags = len(oa31_yaml.get("tags", []))
    assert n_paths > 0 and n_ops > 0
    assert count_paths_and_ops(oa30_yaml) == (n_paths, n_ops)

    verify_internal_refs(oa31_yaml, "openapi/openapi.yaml")
    verify_internal_refs(oa30_yaml, "openapi/openapi-3.0.yaml")

    raw_oa31 = (ROOT / "openapi/openapi.yaml").read_text(encoding="utf-8")
    assert "supabase/functions/" not in raw_oa31, "Internal supabase/functions/ path leaked into public spec"

    # 2. Apidog specs match canonical OpenAPI 3.1
    assert (ROOT / "apidog/openapi.yaml").read_text(encoding="utf-8") == raw_oa31
    assert json.loads((ROOT / "apidog/openapi.json").read_text(encoding="utf-8")) == oa31_json

    # 3. APIs.guru spec
    ag = yaml.safe_load((ROOT / "apis-guru/openapi.yaml").read_text(encoding="utf-8"))
    assert ag["openapi"] == "3.0.3"
    assert ag["info"]["x-providerName"] == "billdog.io"
    assert ag["info"]["x-logo"]["url"].startswith("https://")
    assert ag["info"]["x-apisguru-categories"]
    assert count_paths_and_ops(ag) == (n_paths, n_ops)
    verify_internal_refs(ag, "apis-guru/openapi.yaml")

    # 4. SwaggerHub modular specs + common domain
    sh_domain = yaml.safe_load((ROOT / "swaggerhub/billdog-common.yaml").read_text(encoding="utf-8"))
    verify_internal_refs(sh_domain, "swaggerhub/billdog-common.yaml")
    sh_ops_total = 0
    for sh_file in sorted((ROOT / "swaggerhub").glob("*.yaml")):
        sh_spec = yaml.safe_load(sh_file.read_text(encoding="utf-8"))
        assert sh_spec["openapi"] == "3.1.0", f"{sh_file.name}: expected 3.1.0"
        verify_internal_refs(sh_spec, f"swaggerhub/{sh_file.name}")
        if "paths" in sh_spec:
            _, ops = count_paths_and_ops(sh_spec)
            sh_ops_total += ops
    assert sh_ops_total == n_ops, f"SwaggerHub modular ops ({sh_ops_total}) != canonical ops ({n_ops})"

    # 5. Postman Collection v2.1 + environments
    pm = json.loads((ROOT / "postman/billdog-api.postman_collection.json").read_text(encoding="utf-8"))
    assert pm["info"]["schema"] == "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
    pm_ops = sum(len(f["item"]) for f in pm["item"])
    assert len(pm["item"]) == n_tags, f"Postman folders ({len(pm['item'])}) != {n_tags}"
    assert pm_ops == n_ops, f"Postman ops ({pm_ops}) != {n_ops}"
    for env_file in ("billdog-production.postman_environment.json", "billdog-sandbox.postman_environment.json"):
        env = json.loads((ROOT / "postman" / env_file).read_text(encoding="utf-8"))
        assert env["_postman_variable_scope"] == "environment"

    # 6. Bruno collection
    assert json.loads((ROOT / "bruno/bruno.json").read_text(encoding="utf-8"))["type"] == "collection"
    assert (ROOT / "bruno/collection.bru").is_file()
    assert (ROOT / "bruno/environments/Production.bru").is_file()
    assert (ROOT / "bruno/environments/Sandbox.bru").is_file()
    bru_requests = [
        p
        for p in (ROOT / "bruno").rglob("*.bru")
        if p.name not in ("collection.bru", "folder.bru") and p.parent.name != "environments"
    ]
    assert len(bru_requests) == n_ops, f"Bruno requests ({len(bru_requests)}) != {n_ops}"

    # 7. Hoppscotch collection + env
    hopp = json.loads((ROOT / "hoppscotch/billdog-api.hoppscotch.json").read_text(encoding="utf-8"))
    hopp_ops = sum(len(f["requests"]) for f in hopp["folders"])
    assert len(hopp["folders"]) == n_tags
    assert hopp_ops == n_ops
    assert json.loads((ROOT / "hoppscotch/billdog-production.env.json").read_text(encoding="utf-8"))

    # 8. Insomnia export v4
    ins = json.loads((ROOT / "insomnia/billdog-api.insomnia.json").read_text(encoding="utf-8"))
    assert ins["__export_format"] == 4
    ins_reqs = [r for r in ins["resources"] if r.get("_type") == "request"]
    ins_flds = [r for r in ins["resources"] if r.get("_type") == "request_group"]
    assert len(ins_flds) == n_tags
    assert len(ins_reqs) == n_ops

    # 9. IDE .http files
    http_env = json.loads((ROOT / "http/http-client.env.json").read_text(encoding="utf-8"))
    assert {"production", "sandbox"} <= set(http_env.keys())
    http_files = sorted((ROOT / "http").glob("*.http"))
    assert len(http_files) == n_tags
    http_ops = sum(len(re.findall(r"^### ", f.read_text(encoding="utf-8"), re.M)) for f in http_files)
    assert http_ops == n_ops

    # 10. Kong decK & Konnect portal spec
    kong_cfg = yaml.safe_load((ROOT / "kong/kong.yaml").read_text(encoding="utf-8"))
    assert len(kong_cfg["services"][0]["routes"]) == n_paths
    konnect = yaml.safe_load((ROOT / "kong/konnect-portal-spec.yaml").read_text(encoding="utf-8"))
    assert count_paths_and_ops(konnect) == (n_paths, n_ops)

    # 11. cURL scripts syntax check
    sh_files = sorted((ROOT / "curl").glob("*.sh"))
    assert len(sh_files) == n_tags
    for sh in sh_files:
        res = subprocess.run(["bash", "-n", str(sh)], capture_output=True, text=True)
        assert res.returncode == 0, f"bash -n failed for {sh.name}: {res.stderr}"

    print(
        f"OK: validated {n_paths} paths / {n_ops} ops across {n_tags} categories "
        "(OpenAPI 3.1/3.0, Postman, Bruno, Apidog, Hoppscotch, Insomnia, .http, SwaggerHub, APIs.guru, Kong, cURL)"
    )


if __name__ == "__main__":
    try:
        main()
    except AssertionError as exc:
        print(f"VALIDATION FAILED: {exc}", file=sys.stderr)
        sys.exit(1)
