#!/usr/bin/env bash
# Offline bind-directory backup only. Does not handle named volumes or external databases.
set -euo pipefail
if [[ $# != 2 ]]; then echo "Usage: $0 STACK_DIR ABSOLUTE_BACKUP_PATH.tar.gz" >&2; exit 2; fi
root="$(cd "$(dirname "$0")/.." && pwd)"
stack="$(cd "$1" && pwd)"
dest="$2"
[[ "$stack" == "$root/"* && -f "$stack/docker-compose.yml" && "$dest" == /* && "$dest" != "$root/"* && ! -e "$dest" ]] || { echo "Invalid stack or destination; choose a new archive outside repository" >&2; exit 2; }
cd "$stack"
if [[ -n "$(docker compose ps --status running -q)" ]]; then echo "Stop the stack before backup" >&2; exit 1; fi
umask 077
tmp="$(mktemp "${dest}.partial.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
tar --exclude='./.git' -czf "$tmp" .
mv -n "$tmp" "$dest"
echo "Archive written; protect secrets, encrypt at rest, test restoration: $dest"
