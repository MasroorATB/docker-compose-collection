# Port registry

Use the **host** port from a browser on the Docker machine. On a shared Docker network, use the **container** port with the service name. For example, Komga uses `127.0.0.1:8080` on the host and `komga:25600` on a shared network.

## Default mappings

All rows bind to `127.0.0.1` except the WG-Easy VPN listener, which publishes UDP on all host interfaces. Host port numbers must be unique within each protocol in this collection.

| App | Host | Container | Protocol | Purpose | Host port setting |
|---|---:|---:|---|---|---|
| [Nginx Proxy Manager](../networking/nginx-proxy-manager/README.md) | 80 | 80 | TCP | HTTP proxy | Fixed in Compose |
| [Nginx Proxy Manager](../networking/nginx-proxy-manager/README.md) | 443 | 443 | TCP | HTTPS proxy | Fixed in Compose |
| [Grafana](../monitoring/grafana/README.md) | 3000 | 3000 | TCP | Web UI | `HOST_PORT` |
| [Uptime Kuma](../monitoring/uptime-kuma/README.md) | 3001 | 3001 | TCP | Web UI | `HOST_PORT` |
| [Gitea](../development/gitea/README.md) | 3005 | 3000 | TCP | Web UI | `HOST_PORT` |
| [Homepage](../productivity/homepage/README.md) | 3006 | 3000 | TCP | Web UI | `HOST_PORT` |
| [Navidrome](../media/navidrome/README.md) | 4533 | 4533 | TCP | Web UI | `HOST_PORT` |
| [Redis](../development/redis/README.md) | 6379 | 6379 | TCP | Redis | `HOST_PORT` |
| [Komga](../media/komga/README.md) | 8080 | 25600 | TCP | Web UI | `HOST_PORT` |
| [Stirling PDF](../productivity/stirling-pdf/README.md) | 8082 | 8080 | TCP | Web UI | `HOST_PORT` |
| [IT-Tools](../productivity/it-tools/README.md) | 8083 | 80 | TCP | Web UI | `HOST_PORT` |
| [Adminer](../development/adminer/README.md) | 8084 | 8080 | TCP | Web UI | `HOST_PORT` |
| [Calibre-Web](../media/calibre-web/README.md) | 8085 | 8083 | TCP | Web UI | `HOST_PORT` |
| [Jellyfin](../media/jellyfin/README.md) | 8096 | 8096 | TCP | Web UI | `HOST_PORT` |
| [Nginx Proxy Manager](../networking/nginx-proxy-manager/README.md) | 8181 | 81 | TCP | Admin UI | `HOST_PORT` |
| [Vaultwarden](../security/vaultwarden/README.md) | 8222 | 80 | TCP | HTTP backend | `HOST_PORT` |
| [Syncthing](../productivity/syncthing/README.md) | 8384 | 8384 | TCP | Admin UI | `HOST_PORT` |
| [Prometheus](../monitoring/prometheus/README.md) | 9090 | 9090 | TCP | Web UI | `HOST_PORT` |
| [Portainer](../management/portainer/README.md) | 9443 | 9443 | TCP | HTTPS admin | `HOST_PORT` |
| [Dozzle](../management/dozzle/README.md) | 9999 | 8080 | TCP | Web UI | `HOST_PORT` |
| [Audiobookshelf](../media/audiobookshelf/README.md) | 13378 | 80 | TCP | Web UI | `HOST_PORT` |
| [Syncthing](../productivity/syncthing/README.md) | 22000 | 22000 | TCP | sync | Fixed in Compose |
| [Syncthing](../productivity/syncthing/README.md) | 22000 | 22000 | UDP | QUIC sync | Fixed in Compose |
| [WG-Easy](../networking/wg-easy/README.md) | 51820 | 51820 | UDP | VPN | `VPN_PORT` |
| [WG-Easy](../networking/wg-easy/README.md) | 51821 | 51821 | TCP | Admin UI | `UI_PORT` |

## Change a port

Edit the setting in the stack’s `.env`. For example, `HOST_PORT=18080` moves Komga to `127.0.0.1:18080` and leaves its container port at `25600`. Update any SSH forwards, allowed hosts, monitors and host-based proxies that use the old port.

`BIND_IP` controls the main TCP listener. Nginx Proxy Manager uses `PROXY_BIND_IP` for web traffic and Syncthing uses `SYNC_BIND_IP` for peers. Neither setting changes a port number.

From the repository root, check the example files against the [registry](ports.json), then check local settings for conflicts.

```bash
python3 scripts/check-ports.py --examples
python3 scripts/check-ports.py
```

The checker reads each base Compose file. It cannot see additional override files, unrelated containers or other host processes. On Linux, inspect `ss -lntup` and `docker ps` as well. From the app folder, apply the change with `docker compose up -d` and verify with `docker compose ps`.
