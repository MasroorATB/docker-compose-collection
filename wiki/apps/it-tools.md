# 🧰 IT-Tools

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Collection of browser utilities for encoding, formatting, hashing and other technical tasks.

**Category:** Productivity  
**Official project:** [Website](https://it-tools.tech/) · [Source code](https://github.com/CorentinTh/it-tools)  
**Repository stack:** [Installation README](../../productivity/it-tools/README.md) · [Compose file](../../productivity/it-tools/docker-compose.yml) · [Environment example](../../productivity/it-tools/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8083 | 80 | TCP | primary |

## Before deployment

No persistent volumes in the current template. Review upstream behavior before entering sensitive data.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd productivity/it-tools
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Open the UI and test a harmless formatting operation.

## Troubleshooting

Check proxy path and image compatibility.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
