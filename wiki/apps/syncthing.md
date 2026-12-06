# 🔄 Syncthing

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Synchronize files directly between trusted devices without central cloud storage.

**Category:** Productivity  
**Official project:** [Website](https://syncthing.net/) · [Source code](https://github.com/syncthing/syncthing)  
**Repository stack:** [Installation README](../../productivity/syncthing/README.md) · [Compose file](../../productivity/syncthing/docker-compose.yml) · [Environment example](../../productivity/syncthing/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8384 | 8384 | TCP | primary |
| 22000 | 22000 | TCP | sync |
| 22000 | 22000 | UDP | QUIC sync |

## Before deployment

Prepare ./data and set a GUI password. Sync TCP/UDP bindings default to loopback; plan trusted peer connectivity.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd productivity/syncthing
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Pair a test device and sync a disposable folder both ways.

## Troubleshooting

Review device IDs, folder permissions, discovery and peer addresses.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
