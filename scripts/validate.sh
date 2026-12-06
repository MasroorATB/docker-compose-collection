#!/usr/bin/env bash
# ==============================================================================
# Validate the repository's default Compose configuration and documentation.
# Usage: bash scripts/validate.sh
# ==============================================================================
set -euo pipefail

# Resolve the repository root independently of the caller's working directory.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

# Validate resolved ports first, then check the application catalog and links.
printf '\n==> Validating Docker Compose configurations and ports\n'
python3 scripts/check-ports.py --examples

printf '\n==> Validating application catalog and documentation links\n'
python3 scripts/check-links.py

printf '\nValidation completed successfully.\n'
