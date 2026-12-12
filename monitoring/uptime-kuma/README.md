# Uptime Kuma

Monitor service availability and receive alerts when endpoints fail.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://github.com/louislam/uptime-kuma)

## Before you start

Prepare writable `./data`. Pick a test URL reachable from inside the container. A service on the host’s loopback address needs a [network path](../../wiki/Networking.md) before Kuma can monitor it.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/app/data` | Read/write |

## Start and verify

From `monitoring/uptime-kuma`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:3001`.

Create the administrator and add an HTTP monitor for a disposable endpoint. Configure a notification, stop that endpoint briefly and verify both outage and recovery messages.

## Troubleshooting

If the monitor fails while your browser works, compare DNS, network access and certificate trust. If status changes but alerts do not arrive, check the notification settings for that monitor.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
