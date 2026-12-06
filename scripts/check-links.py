#!/usr/bin/env python3
"""Check catalog and repository-relative Markdown links; no network required."""
import json
import re
from pathlib import Path
root = Path(__file__).resolve().parents[1]
catalog = json.loads((root / "docs/catalog.json").read_text())
registry = json.loads((root / "docs/ports.json").read_text())
stacks = {str(p.parent.relative_to(root)) for p in root.rglob("docker-compose.yml") if ".git" not in p.parts}
errors = []
if {x["path"] for x in catalog} != stacks or len(catalog) != len(stacks):
    errors.append("Catalog does not match Compose stacks")
for app in catalog:
    path = root / app["path"]
    for name in ("README.md", ".env.example", "docker-compose.yml"):
        if not (path / name).is_file():
            errors.append(f"Missing {path/name}")
    expected = [{k:p[k] for k in ("host","target","protocol","purpose")} for p in registry if p["stack"] == app["path"]]
    if app["ports"] != expected:
        errors.append(f"Catalog port mismatch: {app['path']}")
for file in root.rglob("*.md"):
    if ".git" in file.parts:
        continue
    for link in re.findall(r"\]\(([^)\s]+)\)", file.read_text()):
        if "://" in link or link.startswith(("#","mailto:")):
            continue
        target = link.split("#",1)[0]
        if target and not (file.parent / target).exists():
            errors.append(f"{file.relative_to(root)}: missing {target}")
if errors:
    raise SystemExit("\n".join(errors))
print(f"PASS: {len(stacks)} catalog entries and local Markdown links")
