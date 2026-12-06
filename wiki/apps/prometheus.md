# 📈 Prometheus

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Collect and query time-series metrics for infrastructure and applications.

**Category:** Monitoring  
**Official project:** [Website](https://prometheus.io/) · [Source code](https://github.com/prometheus/prometheus)  
**Repository stack:** [Installation README](../../monitoring/prometheus/README.md) · [Compose file](../../monitoring/prometheus/docker-compose.yml) · [Environment example](../../monitoring/prometheus/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 9090 | 9090 | TCP | primary |

## Before deployment

The mounted prometheus.yml currently scrapes Prometheus itself; add explicit targets and review retention.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd monitoring/prometheus
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Check target status and query up.

## Troubleshooting

Validate YAML and target reachability; avoid exposing metrics publicly.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
