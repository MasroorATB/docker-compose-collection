#!/usr/bin/env bash
# Disposable CI checkout only. Never run against production data.
set -euo pipefail
[[ "${CI:-}" == true && "${GITHUB_ACTIONS:-}" == true ]] || { echo "Only run on disposable GitHub Actions runners"; exit 2; }
cd "$(dirname "$0")/.."
stack="${1:?stack path required}"
python3 - "$stack" <<'PY'
import json, sys
from pathlib import Path
assert sys.argv[1] in {a["path"] for a in json.loads(Path("docs/catalog.json").read_text())}
PY
cd "$stack"
cp .env.example .env
if [[ "$stack" == development/redis ]]; then
  mkdir -p secrets
  (umask 077; printf 'requirepass %s\n' "$(openssl rand -hex 32)" > secrets/redis.conf)
  chmod 644 secrets/redis.conf
fi
if [[ "$stack" == media/komga ]]; then
  mkdir -p config books
  sudo chown -R 1000:1000 config books
fi
trap 'docker compose down -v --remove-orphans' EXIT
docker compose pull
docker compose up -d
# Validate container state and listener reachability; not an application feature test.
port="$(docker compose config --format json | python3 -c 'import json,sys; d=json.load(sys.stdin); print(next(p["published"] for s in d["services"].values() for p in s.get("ports",[]) if p.get("protocol","tcp")=="tcp"))')"
for attempt in $(seq 1 60); do
  if (echo >/dev/tcp/127.0.0.1/"$port") 2>/dev/null; then
    sleep 5
    docker compose ps
    docker compose ps --format json | python3 -c 'import json,sys; s=sys.stdin.read().strip(); rows=json.loads(s) if s.startswith("[") else [json.loads(l) for l in s.splitlines()]; assert rows and all(r.get("State")=="running" for r in rows)'
    exit 0
  fi
  sleep 3
done
docker compose logs --tail=80
exit 1
