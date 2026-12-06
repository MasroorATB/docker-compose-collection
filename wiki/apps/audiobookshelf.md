# 🎧 Audiobookshelf

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Organize and stream audiobooks and podcasts, with listening progress.

**Category:** Media  
**Official project:** [Website](https://www.audiobookshelf.org/) · [Source code](https://github.com/advplyr/audiobookshelf)  
**Repository stack:** [Installation README](../../media/audiobookshelf/README.md) · [Compose file](../../media/audiobookshelf/docker-compose.yml) · [Environment example](../../media/audiobookshelf/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 13378 | 80 | TCP | primary |

## Before deployment

Prepare ./config, ./metadata, ./audiobooks and writable ./podcasts; use correct library types.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd media/audiobookshelf
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create a library, play a test item and resume playback after restart.

## Troubleshooting

Check mount paths and metadata permissions if scans fail.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
