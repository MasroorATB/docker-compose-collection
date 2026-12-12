# Homepage

Customizable dashboard for links, service widgets and home-lab status.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://gethomepage.dev/installation/docker/) · [Project](https://gethomepage.dev/) · [Source](https://github.com/gethomepage/homepage)

## Before you start

Prepare writable `./config`. The default `HOMEPAGE_ALLOWED_HOSTS` is `localhost:3006`. If you change the browser hostname or port, update this setting to match and recreate the service. Keep widget tokens private.

| Host path or volume | Container path | Access |
|---|---|---|
| `./config` | `/app/config` | Read/write |

## Start and verify

From `productivity/homepage`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://localhost:3006`.

Open the dashboard using `localhost`. Add a service link and confirm it opens from your browser. Test any widget separately from the dashboard container.

## Troubleshooting

For a host validation error, compare the exact hostname and port in the browser with the allowed hosts. For a widget error, check container connectivity and API credentials.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
