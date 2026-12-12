# Monitoring

These projects start independently. See [how to connect Grafana and Prometheus](../wiki/Networking.md) and [test an alert](../wiki/Monitoring.md).

| App | Main host port | Storage on the host |
|---|---:|---|
| [Uptime Kuma](uptime-kuma/README.md) | 3001 | `./data` |
| [Grafana](grafana/README.md) | 3000 | `grafana-data` |
| [Prometheus](prometheus/README.md) | 9090 | `./prometheus.yml` (read only), `prometheus-data` |

[All apps](../README.md#applications) · [Storage and permissions](../wiki/Storage.md) · [Port registry](../docs/ports.md)
