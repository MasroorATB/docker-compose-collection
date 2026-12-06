# ⚡ Redis

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

In-memory data store for caching, data structures and messaging.

**Category:** Development  
**Official project:** [Website](https://redis.io/) · [Source code](https://github.com/redis/redis)  
**Repository stack:** [Installation README](../../development/redis/README.md) · [Compose file](../../development/redis/docker-compose.yml) · [Environment example](../../development/redis/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 6379 | 6379 | TCP | primary |

## Before deployment

Generate secrets/redis.conf following the stack README before deployment; keep it private. Redis is not HTTP and has no default TLS.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd development/redis
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Verify unauthenticated PING returns NOAUTH, then test authenticated read/write and persistence using a secure client.

## Troubleshooting

Check secret file mount/readability, data ownership and client authentication.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
