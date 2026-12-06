# Architecture and stack combinations

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

The collection is a set of independent Compose projects, not one integrated monolithic deployment. Deploy only what you need.

| Goal | Suggested services | Integration work |
|---|---|---|
| Personal media | Jellyfin, Komga, Audiobookshelf, Navidrome, Calibre-Web | Separate media paths and accounts; add remote access only if needed |
| Home lab dashboard | Homepage, Uptime Kuma, Dozzle | Configure links, monitor targets and privileged access boundaries |
| Metrics platform | Prometheus, Grafana | Configure scrape targets and reachable data source |
| Private access | WG-Easy, Nginx Proxy Manager | Plan VPN routes, DNS, TLS, proxy networks |
| Development | Gitea, Redis, Adminer | Configure application-specific database connectivity; Redis is not SQL |

Keep sensitive workloads on isolated networks or hosts. Portainer and Dozzle's socket access can affect the entire Docker host. Use explicit shared networks only where needed, and do not assume any integration listed above has been preconfigured.

For a staged rollout, deploy one stack, secure it, verify backups and then add monitoring. Review [Networking](Networking.md) and [Security](Security.md).
