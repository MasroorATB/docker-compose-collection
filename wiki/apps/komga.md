# 📚 Komga

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Digital library server for comics, manga and ebooks, with browser reading and reading-progress tracking.

**Category:** Media  
**Official project:** [Website](https://komga.org/) · [Source code](https://github.com/gotson/komga)  
**Repository stack:** [Installation README](../../media/komga/README.md) · [Compose file](../../media/komga/docker-compose.yml) · [Environment example](../../media/komga/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8080 | 25600 | TCP | primary |

## Before deployment

Prepare writable ./config and read-only ./books; match configured UID/GID. Existing legacy deployments may use a different base URL and container port.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd media/komga
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Add a small test library, scan it and open a book; confirm progress survives restart.

## Troubleshooting

If scanning fails, inspect file formats, ownership and Java heap settings.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
