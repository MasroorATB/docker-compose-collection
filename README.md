# Docker Compose Collection

Independent self-hosting templates. Docker Compose v2 required. Templates are not runtime-certified; review upstream docs before deployment. All management ports bind to loopback by default; WireGuard UDP is intentionally published.

## Port allocation

All published host port/protocol mappings are coordinated in the [central port registry](docs/ports.md). The registry also documents upstream container ports and secondary ports. Run `python3 scripts/check-ports.py` before deploying to check local overrides, or `python3 scripts/check-ports.py --examples` to check committed defaults. TCP and UDP are separate protocols.

## Catalog (20 stacks)

| Stack | Category | Default primary host port |
|---|---|---|
| [komga](komga/README.md) | Media | 8080 |
| [jellyfin](media/jellyfin/README.md) | Media | 8096 |
| [audiobookshelf](media/audiobookshelf/README.md) | Media | 13378 |
| [navidrome](media/navidrome/README.md) | Media | 4533 |
| [uptime-kuma](monitoring/uptime-kuma/README.md) | Monitoring | 3001 |
| [grafana](monitoring/grafana/README.md) | Monitoring | 3000 |
| [stirling-pdf](productivity/stirling-pdf/README.md) | Productivity | 8082 |
| [syncthing](productivity/syncthing/README.md) | Productivity | 8384 |
| [vaultwarden](security/vaultwarden/README.md) | Security | 8222 |
| [portainer](management/portainer/README.md) | Management | 9443 |
| [dozzle](management/dozzle/README.md) | Management | 9999 |
| [nginx-proxy-manager](networking/nginx-proxy-manager/README.md) | Networking | 8181 |
| [gitea](development/gitea/README.md) | Development | 3005 |
| [it-tools](productivity/it-tools/README.md) | Productivity | 8083 |
| [homepage](productivity/homepage/README.md) | Productivity | 3006 |
| [prometheus](monitoring/prometheus/README.md) | Monitoring | 9090 |
| [redis](development/redis/README.md) | Development | 6379 |
| [adminer](development/adminer/README.md) | Development | 8084 |
| [calibre-web](media/calibre-web/README.md) | Media | 8085 |
| [wg-easy](wg-easy/README.md) | Networking | 51820/udp, 51821/tcp |

## Quick start

Clone with authenticated Git if private. Choose a stack, cd into its directory, copy .env.example to .env, review paths, permissions and image tags, then run docker compose config -q and docker compose up -d. Use an SSH tunnel for loopback services. Do not start all stacks blindly. Review [security](docs/security.md), [backups](docs/backups.md), [Cloudflare](docs/cloudflare.md), [installation](docs/installation.md), and [maintenance](docs/maintenance.md).

Run bash scripts/validate.sh from repository root. Floating image tags are configurable and should be pinned to tested releases or digests before production. No license is granted pending owner choice.
