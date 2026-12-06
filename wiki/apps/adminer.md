# 🗃️ Adminer

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Lightweight web interface for administering supported SQL databases.

**Category:** Development  
**Official project:** [Website](https://www.adminer.org/) · [Source code](https://github.com/vrana/adminer)  
**Repository stack:** [Installation README](../../development/adminer/README.md) · [Compose file](../../development/adminer/docker-compose.yml) · [Environment example](../../development/adminer/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8084 | 8080 | TCP | primary |

## Before deployment

Requires a reachable supported SQL database; no database is included. Restrict access to trusted administrators.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd development/adminer
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Connect to a test database using least-privilege credentials and inspect a table.

## Troubleshooting

Check database hostname from the container network, port and credentials.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
