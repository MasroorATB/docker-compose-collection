# Docker Compose Collection

Independent self-hosting templates. Docker Compose v2 required. Templates are not runtime-certified; review upstream docs before deployment. All management ports bind to loopback by default; WireGuard UDP is intentionally published.

## Repository navigation

| Directory | Contents |
|---|---|
| [development](development/README.md) | 3 application stacks |
| [management](management/README.md) | 2 application stacks |
| [media](media/README.md) | 5 application stacks |
| [monitoring](monitoring/README.md) | 3 application stacks |
| [networking](networking/README.md) | 2 application stacks |
| [productivity](productivity/README.md) | 4 application stacks |
| [security](security/README.md) | 1 application stacks |
| [wiki](wiki/README.md) | Operator handbook and application guides |
| [docs](docs/README.md) | Technical references and registries |
| [scripts](scripts/README.md) | Validation and maintenance tooling |

See [repository layout and migration](docs/repository-layout.md) for the former Komga and WG-Easy paths.

## Documentation wiki

[Open the wiki](wiki/README.md) for setup guides, networking, security, backups, troubleshooting and individual application handbooks. The wiki is maintained alongside the Compose files.

## Port allocation

All published host port/protocol mappings are coordinated in the [central port registry](docs/ports.md). The registry also documents upstream container ports and secondary ports. Run `python3 scripts/check-ports.py` before deploying to check local overrides, or `python3 scripts/check-ports.py --examples` to check committed defaults. TCP and UDP are separate protocols.

## Application catalog (20 stacks)

Select an application name for local installation instructions. Project links lead to the upstream maintainers. Icons are illustrative, not official trademarks. Host → container ports are shown below; all ports are TCP unless marked UDP.

### Media

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| 📚 **[Komga](media/komga/README.md)** | Digital library server for comics, manga and ebooks, with browser reading and reading-progress tracking. | `8080 → 25600` | [Project](https://komga.org/) · [Source](https://github.com/gotson/komga) |
| 🎬 **[Jellyfin](media/jellyfin/README.md)** | Stream your own movies, TV shows and music to compatible clients. | `8096 → 8096` | [Project](https://jellyfin.org/) · [Source](https://github.com/jellyfin/jellyfin) |
| 🎧 **[Audiobookshelf](media/audiobookshelf/README.md)** | Organize and stream audiobooks and podcasts, with listening progress. | `13378 → 80` | [Project](https://www.audiobookshelf.org/) · [Source](https://github.com/advplyr/audiobookshelf) |
| 🎵 **[Navidrome](media/navidrome/README.md)** | Personal music streaming server compatible with Subsonic clients. | `4533 → 4533` | [Project](https://www.navidrome.org/) · [Source](https://github.com/navidrome/navidrome) |
| 📖 **[Calibre-Web](media/calibre-web/README.md)** | Browse, manage and read an existing Calibre ebook library through a web interface. | `8085 → 8083` | [Project](https://github.com/janeczku/calibre-web) · [Source](https://github.com/janeczku/calibre-web) |

### Management

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| 🐳 **[Portainer](management/portainer/README.md)** | Web management interface for Docker containers, images, volumes and stacks. | `9443 → 9443` | [Project](https://www.portainer.io/) · [Source](https://github.com/portainer/portainer) |
| 📋 **[Dozzle](management/dozzle/README.md)** | Lightweight web interface for viewing and searching container logs in real time. | `9999 → 8080` | [Project](https://dozzle.dev/) · [Source](https://github.com/amir20/dozzle) |

### Monitoring

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| 💓 **[Uptime Kuma](monitoring/uptime-kuma/README.md)** | Monitor service availability and receive alerts when endpoints fail. | `3001 → 3001` | [Project](https://github.com/louislam/uptime-kuma) · [Source](https://github.com/louislam/uptime-kuma) |
| 📊 **[Grafana](monitoring/grafana/README.md)** | Create dashboards and visualize metrics and other data from connected sources. | `3000 → 3000` | [Project](https://grafana.com/oss/grafana/) · [Source](https://github.com/grafana/grafana) |
| 📈 **[Prometheus](monitoring/prometheus/README.md)** | Collect and query time-series metrics for infrastructure and applications. | `9090 → 9090` | [Project](https://prometheus.io/) · [Source](https://github.com/prometheus/prometheus) |

### Networking

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| 🌐 **[Nginx Proxy Manager](networking/nginx-proxy-manager/README.md)** | Manage reverse proxy hosts, redirects and TLS certificates through a web UI. | `8181 → 81`<br>`80 → 80`<br>`443 → 443` | [Project](https://nginxproxymanager.com/) · [Source](https://github.com/NginxProxyManager/nginx-proxy-manager) |
| 🔒 **[WG-Easy](networking/wg-easy/README.md)** | Manage a WireGuard VPN server and client configurations through a web interface. | `51821 → 51821`<br>`51820 → 51820/udp` | [Project](https://wg-easy.github.io/wg-easy/) · [Source](https://github.com/wg-easy/wg-easy) |

### Productivity

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| 🏠 **[Homepage](productivity/homepage/README.md)** | Customizable dashboard for links, service widgets and home-lab status. | `3006 → 3000` | [Project](https://gethomepage.dev/) · [Source](https://github.com/gethomepage/homepage) |
| 🔄 **[Syncthing](productivity/syncthing/README.md)** | Synchronize files directly between trusted devices without central cloud storage. | `8384 → 8384`<br>`22000 → 22000`<br>`22000 → 22000/udp` | [Project](https://syncthing.net/) · [Source](https://github.com/syncthing/syncthing) |
| 📄 **[Stirling PDF](productivity/stirling-pdf/README.md)** | Browser-based PDF tools for merging, splitting, converting and editing documents. | `8082 → 8080` | [Project](https://www.stirlingpdf.com/) · [Source](https://github.com/Stirling-Tools/Stirling-PDF) |
| 🧰 **[IT-Tools](productivity/it-tools/README.md)** | Collection of browser utilities for encoding, formatting, hashing and other technical tasks. | `8083 → 80` | [Project](https://it-tools.tech/) · [Source](https://github.com/CorentinTh/it-tools) |

### Security

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| 🔐 **[Vaultwarden](security/vaultwarden/README.md)** | Unofficial Bitwarden-compatible password vault server written in Rust. | `8222 → 80` | [Project](https://github.com/dani-garcia/vaultwarden) · [Source](https://github.com/dani-garcia/vaultwarden) |

### Development

| Service | What it does | Host → container | Upstream |
|---|---|---|---|
| ☕ **[Gitea](development/gitea/README.md)** | Self-hosted Git repository platform with issues and pull requests. | `3005 → 3000` | [Project](https://about.gitea.com/) · [Source](https://github.com/go-gitea/gitea) |
| 🗃️ **[Adminer](development/adminer/README.md)** | Lightweight web interface for administering supported SQL databases. | `8084 → 8080` | [Project](https://www.adminer.org/) · [Source](https://github.com/vrana/adminer) |
| ⚡ **[Redis](development/redis/README.md)** | In-memory data store for caching, data structures and messaging. | `6379 → 6379` | [Project](https://redis.io/) · [Source](https://github.com/redis/redis) |

## Audit and maintenance

Scheduled security and external-link workflows and a manually triggered isolated smoke-test matrix are available in GitHub Actions. See [runtime testing](docs/runtime-testing.md), [image version management](docs/image-versions.md), [Docker socket security](docs/docker-socket.md) and [named volume backups](docs/backup-volumes.md).

See [audit status](docs/audit.md). Run `bash scripts/validate.sh` for Compose and catalog checks. Optional local image vulnerability scanning: `bash scripts/scan-images.sh` (requires Trivy). Offline bind-directory backup helper: `bash scripts/backup-bind.sh STACK_DIR /absolute/path/outside/repo/archive.tar.gz` (not for named volumes or external databases). Redis requires initial password setup as documented in its README.

## Quick start

Clone with authenticated Git if private. Choose a stack, cd into its directory, copy .env.example to .env, review paths, permissions and image tags, then run docker compose config -q and docker compose up -d. Use an SSH tunnel for loopback services. Do not start all stacks blindly. Review [security](docs/security.md), [backups](docs/backups.md), [Cloudflare](docs/cloudflare.md), [installation](docs/installation.md), and [maintenance](docs/maintenance.md).

Run bash scripts/validate.sh from repository root. Floating image tags are configurable and should be pinned to tested releases or digests before production. No license is granted pending owner choice.
