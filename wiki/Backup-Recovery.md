# Backup and disaster recovery

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

Define recovery point and recovery time targets before selecting a backup schedule. A practical baseline is daily configuration/database backup, separate media backup as needed, encrypted off-host copies and periodic restore drills. Adapt to your data loss tolerance.

## Before backing up

Inventory bind mounts, named volumes, external databases, secrets and the image digest. Stop writers or use application-supported consistent database dumps. A file copy of a running database may be unusable.

The included helper backs up a stopped stack directory only:
```sh
bash scripts/backup-bind.sh media/komga /mnt/backups/komga.tar.gz
```
Run from repository root; destination must be a new absolute path outside the repository. It does not include named volumes or external bind paths/databases. Archives can contain secrets: encrypt them and restrict access.

## Recovery drill

1. Prepare an isolated test host/project.
2. Verify archive checksums and safely inspect contents before extracting.
3. Restore files, ownership and named volumes into new paths/volumes.
4. Restore database using documented tools, select the compatible image digest and start.
5. Test authentication, data integrity, functionality and restart.
6. Record recovery time and gaps before production cutover.

See [backup guide](../docs/backups.md) and [named volumes](../docs/backup-volumes.md).
