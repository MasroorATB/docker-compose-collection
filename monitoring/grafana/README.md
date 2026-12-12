# Grafana

Create dashboards and visualize metrics and other data from connected sources.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://grafana.com/docs/grafana/latest/setup-grafana/installation/docker/) · [Project](https://grafana.com/oss/grafana/) · [Source](https://github.com/grafana/grafana)

## Before you start

Settings and dashboards live in a [named volume](../../docs/backup-volumes.md). Choose a data source reachable from Grafana. To use this collection’s Prometheus stack, [connect the two projects](../../wiki/Networking.md) first.

| Host path or volume | Container path | Access |
|---|---|---|
| `grafana-data` (named volume) | `/var/lib/grafana` | Read/write |

## Start and verify

From `monitoring/grafana`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:3000`.

Change the initial administrator password. Add your data source and test it. For Prometheus, graph `up` and save the panel. Confirm the dashboard survives a restart.

## Troubleshooting

A URL that works in your browser may fail inside Grafana. Check DNS and the destination port from the container network. `localhost:9090` would point to Grafana itself.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
