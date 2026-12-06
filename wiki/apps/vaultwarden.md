# 🔐 Vaultwarden

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Unofficial Bitwarden-compatible password vault server written in Rust.

**Category:** Security  
**Official project:** [Website](https://github.com/dani-garcia/vaultwarden) · [Source code](https://github.com/dani-garcia/vaultwarden)  
**Repository stack:** [Installation README](../../security/vaultwarden/README.md) · [Compose file](../../security/vaultwarden/docker-compose.yml) · [Environment example](../../security/vaultwarden/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8222 | 80 | TCP | primary |

## Before deployment

Configure trusted HTTPS and correct DOMAIN; temporarily enable SIGNUPS_ALLOWED only for provisioning, then disable.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd security/vaultwarden
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Create a test account, sync a non-sensitive vault entry and verify registration closes.

## Troubleshooting

Check DOMAIN, TLS and WebSocket/proxy configuration; back up data securely.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
