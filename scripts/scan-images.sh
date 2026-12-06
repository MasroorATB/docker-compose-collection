#!/usr/bin/env bash
# Requires Docker Compose v2 and a locally installed trusted Trivy binary.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v trivy >/dev/null
while IFS= read -r -d '' file; do
  dir="$(dirname "$file")"
  while IFS= read -r image; do
    [[ -n "$image" ]] || continue
    trivy image --scanners vuln --severity HIGH,CRITICAL --exit-code 1 "$image"
  done < <(cd "$dir" && docker compose --env-file .env.example config --images)
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)
