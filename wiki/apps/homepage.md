# 🏠 Homepage

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Customizable dashboard for links, service widgets and home-lab status.

**Category:** Productivity  
**Official project:** [Website](https://gethomepage.dev/) · [Source code](https://github.com/gethomepage/homepage)  
**Repository stack:** [Installation README](../../productivity/homepage/README.md) · [Compose file](../../productivity/homepage/docker-compose.yml) · [Environment example](../../productivity/homepage/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 3006 | 3000 | TCP | primary |

## Before deployment

Prepare ./config; set HOMEPAGE_ALLOWED_HOSTS for the actual host and port. Configure services/widgets explicitly.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd productivity/homepage
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Open dashboard and test links and widget reachability.

## Troubleshooting

Check allowed-host errors and service API credentials; do not add Docker socket casually.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
