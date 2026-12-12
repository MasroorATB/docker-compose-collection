# Portainer

Web management interface for Docker containers, images, volumes and stacks.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://docs.portainer.io/start/install-ce/server/docker/linux) · [Project](https://www.portainer.io/) · [Source](https://github.com/portainer/portainer)

## Before you start

This stack mounts the [Docker socket](../../docs/docker-socket.md) and stores settings in a [named volume](../../docs/backup-volumes.md). Restrict the interface to trusted administrators. Arrange private access before starting.

| Host path or volume | Container path | Access |
|---|---|---|
| `/var/run/docker.sock` | `/var/run/docker.sock` | Read/write |
| `portainer-data` (named volume) | `/data` | Read/write |

## Start and verify

From `management/portainer`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `https://127.0.0.1:9443`.

Use HTTPS, verify the certificate and create the first administrator promptly. Select the local environment and inspect a disposable container without changing it.

## Troubleshooting

If setup has timed out on a fresh installation, restart the service and open the setup page again. If the environment is unavailable, check the socket mount. Keep the data volume intact.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
