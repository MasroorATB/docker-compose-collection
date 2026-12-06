# Application directory

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

All port assignments are repository defaults; upstream image versions and features may change. Icons are illustrative.

## Media

| Application | Purpose | Host ports |
|---|---|---|
| 📚 [Komga](apps/komga.md) | Digital library server for comics, manga and ebooks, with browser reading and reading-progress tracking. | 8080/tcp |
| 🎬 [Jellyfin](apps/jellyfin.md) | Stream your own movies, TV shows and music to compatible clients. | 8096/tcp |
| 🎧 [Audiobookshelf](apps/audiobookshelf.md) | Organize and stream audiobooks and podcasts, with listening progress. | 13378/tcp |
| 🎵 [Navidrome](apps/navidrome.md) | Personal music streaming server compatible with Subsonic clients. | 4533/tcp |
| 📖 [Calibre-Web](apps/calibre-web.md) | Browse, manage and read an existing Calibre ebook library through a web interface. | 8085/tcp |

## Management

| Application | Purpose | Host ports |
|---|---|---|
| 🐳 [Portainer](apps/portainer.md) | Web management interface for Docker containers, images, volumes and stacks. | 9443/tcp |
| 📋 [Dozzle](apps/dozzle.md) | Lightweight web interface for viewing and searching container logs in real time. | 9999/tcp |

## Monitoring

| Application | Purpose | Host ports |
|---|---|---|
| 💓 [Uptime Kuma](apps/uptime-kuma.md) | Monitor service availability and receive alerts when endpoints fail. | 3001/tcp |
| 📊 [Grafana](apps/grafana.md) | Create dashboards and visualize metrics and other data from connected sources. | 3000/tcp |
| 📈 [Prometheus](apps/prometheus.md) | Collect and query time-series metrics for infrastructure and applications. | 9090/tcp |

## Networking

| Application | Purpose | Host ports |
|---|---|---|
| 🌐 [Nginx Proxy Manager](apps/nginx-proxy-manager.md) | Manage reverse proxy hosts, redirects and TLS certificates through a web UI. | 8181/tcp, 80/tcp, 443/tcp |
| 🔒 [WG-Easy](apps/wg-easy.md) | Manage a WireGuard VPN server and client configurations through a web interface. | 51821/tcp, 51820/udp |

## Productivity

| Application | Purpose | Host ports |
|---|---|---|
| 🏠 [Homepage](apps/homepage.md) | Customizable dashboard for links, service widgets and home-lab status. | 3006/tcp |
| 🔄 [Syncthing](apps/syncthing.md) | Synchronize files directly between trusted devices without central cloud storage. | 8384/tcp, 22000/tcp, 22000/udp |
| 📄 [Stirling PDF](apps/stirling-pdf.md) | Browser-based PDF tools for merging, splitting, converting and editing documents. | 8082/tcp |
| 🧰 [IT-Tools](apps/it-tools.md) | Collection of browser utilities for encoding, formatting, hashing and other technical tasks. | 8083/tcp |

## Security

| Application | Purpose | Host ports |
|---|---|---|
| 🔐 [Vaultwarden](apps/vaultwarden.md) | Unofficial Bitwarden-compatible password vault server written in Rust. | 8222/tcp |

## Development

| Application | Purpose | Host ports |
|---|---|---|
| ☕ [Gitea](apps/gitea.md) | Self-hosted Git repository platform with issues and pull requests. | 3005/tcp |
| 🗃️ [Adminer](apps/adminer.md) | Lightweight web interface for administering supported SQL databases. | 8084/tcp |
| ⚡ [Redis](apps/redis.md) | In-memory data store for caching, data structures and messaging. | 6379/tcp |
