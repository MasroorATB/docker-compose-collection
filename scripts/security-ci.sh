#!/usr/bin/env bash
# Trivy runs in a container without Docker socket access.
set -euo pipefail
cd "$(dirname "$0")/.."
scanner="${TRIVY_IMAGE:-aquasec/trivy:0.69.3}"
docker pull "$scanner"
docker run --rm -v "$PWD:/repo:ro" "$scanner" fs --scanners secret --exit-code 1 /repo
failed=0
while IFS= read -r -d '' file; do
  dir="$(dirname "$file")"
  images="$(cd "$dir" && docker compose --env-file .env.example -f docker-compose.yml config --images)" || exit 1
  while IFS= read -r image; do
    [[ -n "$image" ]] || continue
    docker run --rm "$scanner" image --image-src remote --scanners vuln --severity HIGH,CRITICAL --exit-code 1 "$image" || failed=1
  done <<< "$images"
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)
exit "$failed"
