#!/usr/bin/env python3
"""Resolve Compose ports and reject collisions across all stacks."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys

parser = argparse.ArgumentParser()
parser.add_argument("--examples", action="store_true", help="Validate committed defaults and registry")
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
expected = json.loads((root / "docs/ports.json").read_text())
seen = {}
actual = []
errors = []
for file in sorted(root.rglob("docker-compose.yml")):
    if ".git" in file.parts:
        continue
    stack = str(file.parent.relative_to(root))
    envfile = ".env.example" if args.examples or not (file.parent / ".env").exists() else ".env"
    env = os.environ.copy()
    if args.examples:
        for line in (file.parent / envfile).read_text().splitlines():
            if "=" in line and not line.lstrip().startswith("#"):
                env.pop(line.split("=", 1)[0].strip(), None)
    result = subprocess.run(["docker", "compose", "--env-file", envfile, "-f", file.name, "config", "--format", "json"], cwd=file.parent, env=env, capture_output=True, text=True)
    if result.returncode:
        errors.append(f"{stack}: {result.stderr.strip()}")
        continue
    for service, config in json.loads(result.stdout)["services"].items():
        if config.get("network_mode") == "host":
            errors.append(f"{stack}/{service}: host network cannot be checked")
        for port in config.get("ports", []):
            published = str(port.get("published", ""))
            protocol = port.get("protocol", "tcp")
            if not published.isdecimal() or not 1 <= int(published) <= 65535:
                errors.append(f"{stack}/{service}: unsupported or dynamic port {published}")
                continue
            host = int(published)
            key = (host, protocol)
            owner = f"{stack}/{service}"
            if key in seen:
                errors.append(f"{host}/{protocol}: {seen[key]} conflicts with {owner}")
            seen[key] = owner
            actual.append((stack, host, int(port["target"]), protocol))
if args.examples:
    planned = sorted((p["stack"], p["host"], p["target"], p["protocol"]) for p in expected)
    if sorted(actual) != planned:
        errors.append("Resolved default ports differ from docs/ports.json")
if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print(f"PASS: {len(actual)} published port/protocol mappings; no collisions.")
