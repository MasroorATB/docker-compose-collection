#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
while IFS= read -r -d '' file; do
  dir="$(dirname "$file")"
  images="$(cd "$dir" && docker compose --env-file .env.example -f docker-compose.yml config --images)"
  printf '%s\t%s\n' "$dir" "$images"
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)
