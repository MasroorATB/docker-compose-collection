# 🎵 Navidrome

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Personal music streaming server compatible with Subsonic clients.

**Category:** Media  
**Official project:** [Website](https://www.navidrome.org/) · [Source code](https://github.com/navidrome/navidrome)  
**Repository stack:** [Installation README](../../media/navidrome/README.md) · [Compose file](../../media/navidrome/docker-compose.yml) · [Environment example](../../media/navidrome/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 4533 | 4533 | TCP | primary |

## Before deployment

Provide read-only ./music and writable ./data.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd media/navidrome
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create the initial administrator, scan a sample album and play a track.

## Troubleshooting

Check tags, formats and permissions if music is missing.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
