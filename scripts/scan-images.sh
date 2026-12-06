#!/usr/bin/env bash
# ==============================================================================
# Scan configured container images for HIGH and CRITICAL vulnerabilities.
# Usage: bash scripts/scan-images.sh
# Requirements: Docker Compose v2 and a trusted local Trivy installation.
# ==============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

# Fail with an actionable message when a required tool is unavailable.
if ! command -v trivy >/dev/null 2>&1; then
    printf 'Error: install Trivy before running this script.\n' >&2
    exit 1
fi

# Continue scanning other images even if one scan reports findings or fails.
# A nonzero final status signals that the complete scan did not pass.
failed=0

while IFS= read -r -d '' compose_file; do
    stack_dir="$(dirname "$compose_file")"

    # Capture Compose output directly so configuration failures are not hidden
    # by a process-substitution pipeline.
    images="$(
        cd "$stack_dir"
        docker compose --env-file .env.example -f docker-compose.yml config --images
    )"

    while IFS= read -r image; do
        [[ -n "$image" ]] || continue

        printf '\n==> Scanning %s (%s)\n' "$image" "$stack_dir"
        if ! trivy image \
            --scanners vuln \
            --severity HIGH,CRITICAL \
            --exit-code 1 \
            "$image"; then
            failed=1
        fi
    done <<< "$images"
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)

if (( failed != 0 )); then
    printf '\nOne or more image scans reported findings or failed.\n' >&2
else
    printf '\nAll configured image scans passed.\n'
fi

exit "$failed"
