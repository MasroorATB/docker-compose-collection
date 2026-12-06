#!/usr/bin/env bash
# ==============================================================================
# Create an offline archive of a stopped stack's directory.
# Usage: bash scripts/backup-bind.sh STACK_DIR /absolute/path/backup.tar.gz
#
# Scope: files under STACK_DIR only. Named volumes, external bind mounts and
# external databases require their own backup procedures.
# WARNING: the archive may contain credentials. Encrypt it and restrict access.
# ==============================================================================
set -euo pipefail

die() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

if (( $# != 2 )); then
    printf 'Usage: %s STACK_DIR ABSOLUTE_BACKUP_PATH.tar.gz\n' "$0" >&2
    exit 2
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
STACK_DIR="$(cd "$1" && pwd -P)" || die "Stack directory does not exist."

# Require an absolute destination and resolve its existing parent directory.
# This also prevents a symlinked parent or '..' path bypassing the repo check.
[[ "$2" == /* ]] || die "Backup destination must be an absolute path."
DEST_PARENT="$(cd "$(dirname "$2")" && pwd -P)" ||
    die "Backup destination directory must already exist."
DESTINATION="$DEST_PARENT/$(basename "$2")"

[[ "$STACK_DIR" == "$REPO_ROOT/"* && -f "$STACK_DIR/docker-compose.yml" ]] ||
    die "Choose a valid stack directory inside the repository."
[[ "$DESTINATION" != "$REPO_ROOT/"* ]] ||
    die "Store backups outside the repository."
[[ ! -e "$DESTINATION" && ! -L "$DESTINATION" ]] ||
    die "Backup destination already exists."

cd "$STACK_DIR"

# A failed Docker query must never be interpreted as an empty container list.
# This check covers the current Compose project, not every possible writer.
running_containers="$(docker compose ps --status running -q)" ||
    die "Unable to determine whether the stack is running."
[[ -z "$running_containers" ]] ||
    die "Stop the stack and any other writers before making a backup."

# Restrict permissions and create the archive in the destination filesystem.
umask 077
temp_archive="$(mktemp "${DESTINATION}.partial.XXXXXX")"
trap 'rm -f -- "$temp_archive"' EXIT

printf '==> Archiving %s\n' "$STACK_DIR"
tar --exclude='./.git' -czf "$temp_archive" .

# A hard link publishes the finished archive without overwriting an existing
# destination, even if another process creates it after our earlier check.
ln -- "$temp_archive" "$DESTINATION" ||
    die "Unable to publish archive without overwriting an existing file."

printf 'Archive created: %s\n' "$DESTINATION"
printf 'Encrypt the archive and test restoration before relying on it.\n'
