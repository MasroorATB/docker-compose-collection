#!/usr/bin/env bash
# ==============================================================================
# Run repository secret scanning and remote container image vulnerability scans.
# Usage: bash scripts/security-ci.sh
# Intended for CI or an isolated trusted environment.
# Override TRIVY_IMAGE with a reviewed scanner image when needed.
# ==============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

SCANNER_IMAGE="${TRIVY_IMAGE:-aquasec/trivy:0.69.3}"

# The scanner uses registry access, not a mounted Docker socket.
printf '==> Pulling scanner image: %s\n' "$SCANNER_IMAGE"
docker pull "$SCANNER_IMAGE"

failed=0

# Mount the repository read-only. This checks files in the current checkout,
# not every historical commit in Git.
printf '\n==> Scanning repository files for secrets\n'
if ! docker run --rm \
    -v "$REPO_ROOT:/repo:ro" \
    "$SCANNER_IMAGE" fs \
    --scanners secret \
    --exit-code 1 \
    /repo; then
    failed=1
fi

# Resolve the image references from each committed Compose template.
while IFS= read -r -d '' compose_file; do
    stack_dir="$(dirname "$compose_file")"

    images="$(
        cd "$stack_dir"
        docker compose --env-file .env.example -f docker-compose.yml config --images
    )"

    while IFS= read -r image; do
        [[ -n "$image" ]] || continue

        printf '\n==> Scanning %s (%s)\n' "$image" "$stack_dir"

        # Continue after a failed scan to collect findings across the collection.
        if ! docker run --rm \
            "$SCANNER_IMAGE" image \
            --image-src remote \
            --scanners vuln \
            --severity HIGH,CRITICAL \
            --exit-code 1 \
            "$image"; then
            failed=1
        fi
    done <<< "$images"
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)

exit "$failed"
