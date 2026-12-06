# 💓 Uptime Kuma

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Monitor service availability and receive alerts when endpoints fail.

**Category:** Monitoring  
**Official project:** [Website](https://github.com/louislam/uptime-kuma) · [Source code](https://github.com/louislam/uptime-kuma)  
**Repository stack:** [Installation README](../../monitoring/uptime-kuma/README.md) · [Compose file](../../monitoring/uptime-kuma/docker-compose.yml) · [Environment example](../../monitoring/uptime-kuma/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 3001 | 3001 | TCP | primary |

## Before deployment

Prepare ./data; define reachable monitor targets, not another container's localhost.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd monitoring/uptime-kuma
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create an admin, add a test monitor and verify notification delivery.

## Troubleshooting

Review DNS, network routing and alert credentials.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
