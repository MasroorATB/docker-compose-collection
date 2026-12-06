# ☕ Gitea

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Self-hosted Git repository platform with issues and pull requests.

**Category:** Development  
**Official project:** [Website](https://about.gitea.com/) · [Source code](https://github.com/go-gitea/gitea)  
**Repository stack:** [Installation README](../../development/gitea/README.md) · [Compose file](../../development/gitea/docker-compose.yml) · [Environment example](../../development/gitea/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 3005 | 3000 | TCP | primary |

## Before deployment

Prepare ./data, complete first-run database setup and configure correct public URL. SSH port is not published by this template.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd development/gitea
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create a test repository and clone/push over configured HTTP(S).

## Troubleshooting

Check root URL, permissions and database connection; configure SSH deliberately if needed.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
