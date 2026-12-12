# Back up and restore a stack

Start with the storage table in the [app README](../README.md#applications). [Inspect actual mounts](../wiki/Storage.md) if you changed paths or project names. Record the running [image digest](image-versions.md) and any external dependencies.

| Data | What to save |
|---|---|
| Files under the stack folder | The directory helper includes local `.env`, secrets and media inside that tree. Check available space. |
| Bind mounts elsewhere | Back up each source path separately. A symlink alone does not save its target. |
| Grafana, Portainer or Prometheus data | Take a separate [named volume backup](backup-volumes.md). |
| External databases | Use the database’s consistent dump or snapshot procedure and record how to restore it. |

## Example with Komga

Run from the repository root on the Docker host. Use the same project settings you used to deploy it. Stop other writers first. Ensure the destination is outside the repository and supports hard links.

```bash
backup_dir="$HOME/compose-backups"
archive="$backup_dir/komga-$(date -u +%Y%m%dT%H%M%SZ).tar.gz"
mkdir -p -m 700 "$backup_dir" &&
(cd media/komga && docker compose stop) &&
bash scripts/backup-bind.sh media/komga "$archive" &&
tar -tzf "$archive" >/dev/null &&
sha256sum "$archive" > "$archive.sha256"
```

The helper refuses an existing archive and checks that the current project has no running containers. If a command fails, check the error and the service state. **The service stays stopped** until you restart it. After the copy, run `(cd media/komga && docker compose start)` from the root and verify access.

The example uses Linux `sha256sum`. The archive is compressed and can contain credentials. Encrypt it, store a copy off the host and protect the checksum separately.

## Prove you can restore

1. On an isolated test host, verify the checksum with `sha256sum -c "$archive.sha256"` after setting `archive` to its full path. If the archive moved, verify the recorded checksum against the new file path. Inspect the entries with `tar -tzf "$archive"`.
2. Extract a trusted archive into a new, empty directory. Restore ownership, any external data, volumes and database dumps. Check that no paths, destinations or credentials point to production.
3. Start the matching image. Sign in, open a known item and restart the test instance. Confirm the same item remains accessible.
4. Record the recovery time and the newest recovered data. Use those results to set the backup interval and retention period.
