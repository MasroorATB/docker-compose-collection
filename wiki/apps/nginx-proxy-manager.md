# 🌐 Nginx Proxy Manager

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Manage reverse proxy hosts, redirects and TLS certificates through a web UI.

**Category:** Networking  
**Official project:** [Website](https://nginxproxymanager.com/) · [Source code](https://github.com/NginxProxyManager/nginx-proxy-manager)  
**Repository stack:** [Installation README](../../networking/nginx-proxy-manager/README.md) · [Compose file](../../networking/nginx-proxy-manager/docker-compose.yml) · [Environment example](../../networking/nginx-proxy-manager/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8181 | 81 | TCP | primary |
| 80 | 80 | TCP | HTTP proxy |
| 443 | 443 | TCP | HTTPS proxy |

## Before deployment

Prepare ./data and ./letsencrypt; HTTP/HTTPS proxy bindings are loopback by default. Decide how traffic will reach the proxy.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd networking/nginx-proxy-manager
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Secure initial admin, add a test proxy host and verify TLS and upstream reachability.

## Troubleshooting

For 502 errors check upstream DNS/port; for certificate errors review DNS and challenge reachability.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
