# Prometheus

Collect and query time-series metrics for infrastructure and applications.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://prometheus.io/docs/prometheus/latest/installation/) · [Project](https://prometheus.io/) · [Source](https://github.com/prometheus/prometheus)

## Before you start

Keep [prometheus.yml](prometheus.yml) beside the Compose file. It scrapes only Prometheus itself every 30 seconds. History lives in a [named volume](../../docs/backup-volumes.md). Review retention and disk capacity before adding targets.

| Host path or volume | Container path | Access |
|---|---|---|
| `./prometheus.yml` | `/etc/prometheus/prometheus.yml` | Read only |
| `prometheus-data` (named volume) | `/prometheus` | Read/write |

## Start and verify

From `monitoring/prometheus`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:9090`.

After a scrape interval, check the targets page and run `up{job="prometheus"}`. A value of `1` means the self-scrape succeeded.

## Troubleshooting

If startup fails, check the mounted YAML file and logs. If a new target is down, verify its hostname and metrics path from the Prometheus network. See [monitoring](../../wiki/Monitoring.md).

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
