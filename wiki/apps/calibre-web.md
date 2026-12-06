# 📖 Calibre-Web

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Browse, manage and read an existing Calibre ebook library through a web interface.

**Category:** Media  
**Official project:** [Website](https://github.com/janeczku/calibre-web) · [Source code](https://github.com/janeczku/calibre-web)  
**Repository stack:** [Installation README](../../media/calibre-web/README.md) · [Compose file](../../media/calibre-web/docker-compose.yml) · [Environment example](../../media/calibre-web/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8085 | 8083 | TCP | primary |

## Before deployment

Provide an existing Calibre library with metadata.db in ./books; prepare ./config.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd media/calibre-web
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Configure library location and secure the initial account; read/download a test book.

## Troubleshooting

Check database path, permissions and compatibility; do not create an empty metadata.db.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
