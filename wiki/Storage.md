# Persistent storage and permissions

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

Bind mounts store data at explicit host paths; named volumes are Docker-managed. Both can persist after containers are removed. Anonymous volumes and container writable layers are not a suitable backup plan.

Inspect mounts using docker compose config and docker inspect locally (resolved configuration can include secrets; never post it publicly). Create required bind paths before first start. Match ownership to the image's documented UID/GID; not every image supports PUID/PGID. Do not use chmod 777 as a permissions fix. For read-only libraries, keep the read-only mount flag.

Use local filesystems appropriate for databases; network filesystem locking and performance differ. Keep enough free disk for logs, media, image downloads, database migrations and backups.

## Storage checklist

- Separate application configuration, databases, media and backups.
- Record absolute host paths and actual named volume names.
- Verify data survives a controlled restart.
- Preserve permissions and ownership on restore.
- Never delete a named volume or change a bind path without a verified backup.

See [Backup and recovery](Backup-Recovery.md).
