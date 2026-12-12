# Docker Compose Collection

Choose from 20 self-hosted apps. Run one on its own or combine several on the same Docker host. Each folder has its own Compose project, settings and setup guide. The templates use Docker Compose v2.

[Choose an app](#applications) · [Installation](docs/installation.md) · [Port registry](docs/ports.md) · [Backups](docs/backups.md) · [Troubleshooting](wiki/Troubleshooting.md)

## Try IT-Tools locally

IT-Tools needs no database or storage directories. With Git and Docker running, run these commands in a Bash shell from the directory where you want to clone the repository.

```bash
git clone https://github.com/MasroorATB/docker-compose-collection.git &&
cd docker-compose-collection/productivity/it-tools &&
docker compose config -q &&
docker compose up -d &&
docker compose ps
```

Open `http://127.0.0.1:8083` on the Docker host and try formatting `{"hello":"world"}`. If Docker runs on a server, [forward the port over SSH](wiki/Remote-Access.md). Run `docker compose down` in the same folder when finished.

## Applications

Select an app for its required files, storage paths and first test. The table shows the main **host** port. See [all mappings](docs/ports.md) for container ports and secondary listeners.

> Web interfaces bind to `127.0.0.1` by default. WG-Easy publishes VPN traffic on **UDP 51820** across host interfaces. [Review access](docs/security.md) before starting it.

| Category | App | Use it to | Main port |
|---|---|---|---:|
| [Media](media/README.md) | [Komga](media/komga/README.md) | Read comics, manga and ebooks | 8080 |
| [Media](media/README.md) | [Jellyfin](media/jellyfin/README.md) | Stream video and music | 8096 |
| [Media](media/README.md) | [Audiobookshelf](media/audiobookshelf/README.md) | Stream audiobooks and podcasts | 13378 |
| [Media](media/README.md) | [Navidrome](media/navidrome/README.md) | Stream a music library | 4533 |
| [Media](media/README.md) | [Calibre-Web](media/calibre-web/README.md) | Browse an existing Calibre library | 8085 |
| [Management](management/README.md) | [Portainer](management/portainer/README.md) | Manage Docker resources | 9443 |
| [Management](management/README.md) | [Dozzle](management/dozzle/README.md) | Read container logs | 9999 |
| [Monitoring](monitoring/README.md) | [Uptime Kuma](monitoring/uptime-kuma/README.md) | Check uptime and send alerts | 3001 |
| [Monitoring](monitoring/README.md) | [Grafana](monitoring/grafana/README.md) | Build monitoring dashboards | 3000 |
| [Monitoring](monitoring/README.md) | [Prometheus](monitoring/prometheus/README.md) | Collect and query metrics | 9090 |
| [Networking](networking/README.md) | [Nginx Proxy Manager](networking/nginx-proxy-manager/README.md) | Route web traffic and manage TLS | 8181 |
| [Networking](networking/README.md) | [WG-Easy](networking/wg-easy/README.md) | Manage a WireGuard VPN | 51821 |
| [Productivity](productivity/README.md) | [Homepage](productivity/homepage/README.md) | Organize service links and widgets | 3006 |
| [Productivity](productivity/README.md) | [Syncthing](productivity/syncthing/README.md) | Sync folders between devices | 8384 |
| [Productivity](productivity/README.md) | [Stirling PDF](productivity/stirling-pdf/README.md) | Merge, split and convert PDFs | 8082 |
| [Productivity](productivity/README.md) | [IT-Tools](productivity/it-tools/README.md) | Format, encode and convert text | 8083 |
| [Security](security/README.md) | [Vaultwarden](security/vaultwarden/README.md) | Host a Bitwarden-compatible vault | 8222 |
| [Development](development/README.md) | [Gitea](development/gitea/README.md) | Host Git repositories and issues | 3005 |
| [Development](development/README.md) | [Adminer](development/adminer/README.md) | Inspect SQL databases | 8084 |
| [Development](development/README.md) | [Redis](development/redis/README.md) | Run an authenticated key-value store | 6379 |

## Run and maintain a stack

- [Install on a server](docs/installation.md) or [deploy through Portainer](wiki/Deployment.md). For an older Komga or WG-Easy checkout, [check the migration steps](docs/repository-layout.md) first.
- [Connect services](wiki/Networking.md), [restrict access](docs/security.md) and [monitor uptime](wiki/Monitoring.md).
- [Back up data](docs/backups.md), [pin an image](docs/image-versions.md) and [plan an update or rollback](docs/maintenance.md).
- [Understand the checks](docs/runtime-testing.md) and [review the latest runs](https://github.com/MasroorATB/docker-compose-collection/actions). A listening port alone cannot confirm login, persistence or recovery.

[Technical references](docs/README.md) · [Operator handbook](wiki/README.md) · [Scripts](scripts/README.md) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [Report a security issue](SECURITY.md)

The repository owner has not granted a license for this collection.
