# 📊 Grafana

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Create dashboards and visualize metrics and other data from connected sources.

**Category:** Monitoring  
**Official project:** [Website](https://grafana.com/oss/grafana/) · [Source code](https://github.com/grafana/grafana)  
**Repository stack:** [Installation README](../../monitoring/grafana/README.md) · [Compose file](../../monitoring/grafana/docker-compose.yml) · [Environment example](../../monitoring/grafana/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 3000 | 3000 | TCP | primary |

## Before deployment

Uses a named data volume; configure a reachable data source and change initial credentials.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd monitoring/grafana
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create a dashboard and query a known metric.

## Troubleshooting

Check data source URL from Grafana's network and credentials.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
