# 🐳 Portainer

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Web management interface for Docker containers, images, volumes and stacks.

**Category:** Management  
**Official project:** [Website](https://www.portainer.io/) · [Source code](https://github.com/portainer/portainer)  
**Repository stack:** [Installation README](../../management/portainer/README.md) · [Compose file](../../management/portainer/docker-compose.yml) · [Environment example](../../management/portainer/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 9443 | 9443 | TCP | primary |

## Before deployment

Uses Docker socket and a named volume; restrict to trusted administrators.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd management/portainer
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Complete initial admin setup over HTTPS and inspect a harmless test container.

## Troubleshooting

Check socket access and initial setup timeout; never publish raw Docker API.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
