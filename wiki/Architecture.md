# Choose services to run together

[Operator handbook](README.md) · [All apps](../README.md#applications)

Each stack can run alone. Add a second service when you know which data or connection it needs.

| Goal | Start with | Add when needed |
|---|---|---|
| A media library | [Jellyfin](../media/jellyfin/README.md) for video or [Komga](../media/komga/README.md) for comics | [Homepage](../productivity/homepage/README.md) can link to both. Use browser-reachable addresses for links. |
| Metrics dashboards | [Prometheus](../monitoring/prometheus/README.md) for collection | [Grafana](../monitoring/grafana/README.md) needs a [network path](Networking.md) and a configured data source. |
| Availability alerts | [Uptime Kuma](../monitoring/uptime-kuma/README.md) with a test endpoint | A separate monitor outside the Docker host can detect a host-wide outage. |
| Private remote access | [SSH forwarding](Remote-Access.md) for a single UI | [WG-Easy](../networking/wg-easy/README.md) can provide VPN access. Check routing to the intended services. Loopback ports still need a reachable proxy or tunnel. |
| SQL administration | [Adminer](../development/adminer/README.md) and an existing SQL server | Use a dedicated database account. This collection’s Redis stack is a separate key-value store. |

Keep dashboards and storage private. Sharing a host does not automatically give two Compose projects a shared network or common authentication.
