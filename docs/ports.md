# Port registry

Host ports are unique across stacks per protocol, regardless of bind address. Existing host allocations are preserved. Container ports are upstream image defaults, not necessarily the host port used in upstream examples. TCP and UDP may share a number in the same stack. Only published ports are listed; optional upstream ports are not automatically exposed. Review linked upstream documentation when changing versions.

| Stack | Host port | Developer container port | Protocol | Purpose | Upstream reference |
|---|---:|---:|---|---|---|
| media/komga | 8080 | 25600 | tcp | primary | [Docs](https://komga.org/docs/installation/docker/) |
| media/jellyfin | 8096 | 8096 | tcp | primary | [Docs](https://jellyfin.org/docs/general/installation/container/) |
| media/audiobookshelf | 13378 | 80 | tcp | primary | [Docs](https://www.audiobookshelf.org/guides/docker-install/) |
| media/navidrome | 4533 | 4533 | tcp | primary | [Docs](https://www.navidrome.org/docs/installation/docker/) |
| monitoring/uptime-kuma | 3001 | 3001 | tcp | primary | [Docs](https://github.com/louislam/uptime-kuma) |
| monitoring/grafana | 3000 | 3000 | tcp | primary | [Docs](https://grafana.com/docs/grafana/latest/setup-grafana/installation/docker/) |
| productivity/stirling-pdf | 8082 | 8080 | tcp | primary | [Docs](https://docs.stirlingpdf.com/) |
| productivity/syncthing | 8384 | 8384 | tcp | primary | [Docs](https://github.com/syncthing/syncthing) |
| productivity/syncthing | 22000 | 22000 | tcp | sync | [Docs](https://github.com/syncthing/syncthing) |
| productivity/syncthing | 22000 | 22000 | udp | QUIC sync | [Docs](https://github.com/syncthing/syncthing) |
| security/vaultwarden | 8222 | 80 | tcp | primary | [Docs](https://github.com/dani-garcia/vaultwarden/wiki) |
| management/portainer | 9443 | 9443 | tcp | primary | [Docs](https://docs.portainer.io/start/install-ce/server/docker/linux) |
| management/dozzle | 9999 | 8080 | tcp | primary | [Docs](https://dozzle.dev/) |
| networking/nginx-proxy-manager | 8181 | 81 | tcp | primary | [Docs](https://nginxproxymanager.com/setup/) |
| networking/nginx-proxy-manager | 80 | 80 | tcp | HTTP proxy | [Docs](https://nginxproxymanager.com/setup/) |
| networking/nginx-proxy-manager | 443 | 443 | tcp | HTTPS proxy | [Docs](https://nginxproxymanager.com/setup/) |
| development/gitea | 3005 | 3000 | tcp | primary | [Docs](https://docs.gitea.com/installation/install-with-docker) |
| productivity/it-tools | 8083 | 80 | tcp | primary | [Docs](https://github.com/CorentinTh/it-tools) |
| productivity/homepage | 3006 | 3000 | tcp | primary | [Docs](https://gethomepage.dev/installation/docker/) |
| monitoring/prometheus | 9090 | 9090 | tcp | primary | [Docs](https://prometheus.io/docs/prometheus/latest/installation/) |
| development/redis | 6379 | 6379 | tcp | primary | [Docs](https://hub.docker.com/_/redis) |
| development/adminer | 8084 | 8080 | tcp | primary | [Docs](https://hub.docker.com/_/adminer) |
| media/calibre-web | 8085 | 8083 | tcp | primary | [Docs](https://docs.linuxserver.io/images/docker-calibre-web/) |
| networking/wg-easy | 51821 | 51821 | tcp | primary | [Docs](https://wg-easy.github.io/wg-easy/) |
| networking/wg-easy | 51820 | 51820 | udp | VPN | [Docs](https://wg-easy.github.io/wg-easy/) |

Run `python3 scripts/check-ports.py --examples` to validate defaults or `python3 scripts/check-ports.py` to validate local .env overrides before deploying. Existing host services are not checked; inspect with `ss -lntup` on Linux. Do not change loopback bindings without reviewing security.
