#!/usr/bin/env bash
# ==============================================================================
# Run a basic startup and TCP connectivity test for one application.
# Usage: bash scripts/smoke-test.sh STACK_DIR
#
# DANGER: cleanup removes the test project's volumes. Run ONLY in a disposable
# GitHub-hosted Actions checkout. Never run this script against production.
# A passing test does not certify application functionality or persistence.
# ==============================================================================
set -euo pipefail

# Keep destructive test cleanup out of normal local and self-hosted execution.
if [[ "${CI:-}" != true || "${GITHUB_ACTIONS:-}" != true ||
      "${RUNNER_ENVIRONMENT:-}" != github-hosted ]]; then
    printf 'Error: use a disposable GitHub-hosted Actions runner.\n' >&2
    exit 2
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

stack_dir="${1:?Usage: smoke-test.sh STACK_DIR}"
MAX_ATTEMPTS=60
RETRY_DELAY=3

# Accept only a known application path from the committed catalog.
python3 - "$stack_dir" <<'PY'
import json
import sys
from pathlib import Path

catalog = json.loads(Path("docs/catalog.json").read_text())
if sys.argv[1] not in {app["path"] for app in catalog}:
    raise SystemExit("Unknown application stack")
PY

cd "$stack_dir"

# Use a unique test project and refuse to overwrite a local environment file.
export COMPOSE_PROJECT_NAME="smoke-${GITHUB_RUN_ID:?}-${GITHUB_RUN_ATTEMPT:?}"
if [[ -e .env || -L .env ]]; then
    printf 'Error: refusing to overwrite an existing .env file.\n' >&2
    exit 2
fi
cp .env.example .env

# Prepare application-specific prerequisites for disposable test data.
case "$stack_dir" in
    development/redis)
        mkdir -p secrets
        (
            umask 077
            set -o noclobber
            printf 'requirepass %s\n' "$(openssl rand -hex 32)" > secrets/redis.conf
        )
        chmod 644 secrets/redis.conf
        ;;
    media/komga)
        mkdir -p config books
        sudo chown -R 1000:1000 config books
        ;;
esac

# Run cleanup on every exit, including startup failures and timeouts.
# Capture the test result before cleanup changes the shell's exit status.
# A cleanup failure must also fail the job.
trap '
    test_status=$?
    trap - EXIT
    if ! docker compose down -v --remove-orphans; then
        printf "Error: disposable stack cleanup failed.\n" >&2
        test_status=1
    fi
    exit "$test_status"
' EXIT

printf '==> Starting disposable stack: %s\n' "$stack_dir"
docker compose pull
docker compose up -d

# Read the first published TCP port from Compose's resolved configuration.
port="$(
    docker compose config --format json |
        python3 -c '
import json
import sys

config = json.load(sys.stdin)
ports = (
    port["published"]
    for service in config["services"].values()
    for port in service.get("ports", [])
    if port.get("protocol", "tcp") == "tcp"
)
print(next(ports))
'
)"

# Wait for a TCP listener, then check that all containers are still running.
# TCP reachability alone is not a complete application health check.
for (( attempt = 1; attempt <= MAX_ATTEMPTS; attempt++ )); do
    if (echo >"/dev/tcp/127.0.0.1/$port") 2>/dev/null; then
        sleep 5
        docker compose ps

        docker compose ps --all --format json |
            python3 -c '
import json
import sys

output = sys.stdin.read().strip()
rows = (
    json.loads(output)
    if output.startswith("[")
    else [json.loads(line) for line in output.splitlines()]
)
if not rows or not all(row.get("State") == "running" for row in rows):
    raise SystemExit("One or more test containers are not running")
'
        printf 'PASS: %s is listening on TCP %s.\n' "$stack_dir" "$port"
        exit 0
    fi

    printf 'Waiting for TCP %s (%d/%d)...\n' "$port" "$attempt" "$MAX_ATTEMPTS"
    sleep "$RETRY_DELAY"
done

printf 'Error: timed out waiting for TCP %s.\n' "$port" >&2
docker compose logs --tail=80
exit 1
