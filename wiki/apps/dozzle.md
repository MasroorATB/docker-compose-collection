# 📋 Dozzle

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Lightweight web interface for viewing and searching container logs in real time.

**Category:** Management  
**Official project:** [Website](https://dozzle.dev/) · [Source code](https://github.com/amir20/dozzle)  
**Repository stack:** [Installation README](../../management/dozzle/README.md) · [Compose file](../../management/dozzle/docker-compose.yml) · [Environment example](../../management/dozzle/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 9999 | 8080 | TCP | primary |

## Before deployment

Docker socket is mounted read-only but remains privileged; protect the UI with trusted access.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd management/dozzle
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

View logs of a disposable test container and confirm unauthorized access is blocked by the chosen access layer.

## Troubleshooting

Check socket permissions and upstream authentication options.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
