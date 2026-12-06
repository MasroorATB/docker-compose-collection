# 🎬 Jellyfin

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Stream your own movies, TV shows and music to compatible clients.

**Category:** Media  
**Official project:** [Website](https://jellyfin.org/) · [Source code](https://github.com/jellyfin/jellyfin)  
**Repository stack:** [Installation README](../../media/jellyfin/README.md) · [Compose file](../../media/jellyfin/docker-compose.yml) · [Environment example](../../media/jellyfin/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8096 | 8096 | TCP | primary |

## Before deployment

Prepare ./config, ./cache and read-only ./media. GPU acceleration is not preconfigured; follow upstream device and driver guidance.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd media/jellyfin
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create an administrator and library; play a test file and check transcoding only if configured.

## Troubleshooting

For playback errors inspect codec support, media permissions and CPU load.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
