#!/usr/bin/env python3
"""Check upstream project, source and port documentation URLs."""
import json
from pathlib import Path
from urllib.request import Request, urlopen
from concurrent.futures import ThreadPoolExecutor
root = Path(__file__).resolve().parents[1]
catalog = json.loads((root / "docs/catalog.json").read_text())
registry = json.loads((root / "docs/ports.json").read_text())
urls = {a[k] for a in catalog for k in ("project", "source")} | {p["source"] for p in registry}
def check(url):
    try:
        with urlopen(Request(url, headers={"User-Agent": "DockerComposeCollection-LinkCheck/1.0"}), timeout=20) as response:
            return url, response.status, None
    except Exception as error:
        return url, None, str(error)
with ThreadPoolExecutor(max_workers=5) as pool:
    results = list(pool.map(check, sorted(urls)))
for url, status, error in results:
    print(f"{status or 'UNVERIFIED'} {url} {error or ''}")
raise SystemExit(any(error for _, _, error in results))
