# 🔒 WG-Easy

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Manage a WireGuard VPN server and client configurations through a web interface.

**Category:** Networking  
**Official project:** [Website](https://wg-easy.github.io/wg-easy/) · [Source code](https://github.com/wg-easy/wg-easy)  
**Repository stack:** [Installation README](../../networking/wg-easy/README.md) · [Compose file](../../networking/wg-easy/docker-compose.yml) · [Environment example](../../networking/wg-easy/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 51821 | 51821 | TCP | primary |
| 51820 | 51820 | UDP | VPN |

## Before deployment

Fresh v15 setup; migrate existing data using upstream instructions. Check kernel support, IPv6 and subnet conflicts. Use trusted HTTPS for UI.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd networking/wg-easy
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Complete wizard, create a test client, verify handshake, DNS and routes.

## Troubleshooting

Check UDP forwarding, endpoint DNS-only configuration and routing; protect private keys.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
