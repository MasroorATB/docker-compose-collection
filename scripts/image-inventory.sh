#!/usr/bin/env bash
# ==============================================================================
# Print the configured container images for every repository stack.
# Usage: bash scripts/image-inventory.sh
# Output: stack directory and image reference(s), separated by a tab.
# ==============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

# Resolve images using Compose rather than parsing YAML with text matching.
# Read the committed environment example; local .env files are not loaded.
while IFS= read -r -d '' compose_file; do
    stack_dir="$(dirname "$compose_file")"

    images="$(
        cd "$stack_dir"
        docker compose --env-file .env.example -f docker-compose.yml config --images
    )"

    printf '%s\t%s\n' "$stack_dir" "$images"
done < <(find . -name docker-compose.yml -not -path './.git/*' -print0)
