#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
while IFS= read -r -d '' file; do
  dir="$(dirname "$file")"
  printf 'Validating %s\n' "$file"
  (cd "$dir" && docker compose --env-file .env.example -f docker-compose.yml config -q)
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)
