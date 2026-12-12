# Dozzle

Lightweight web interface for viewing and searching container logs in real time.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://dozzle.dev/) · [Source](https://github.com/amir20/dozzle)

## Before you start

Review [Docker socket access](../../docs/docker-socket.md) before starting. The read-only socket mount still gives Dozzle access to the Docker API. Keep the interface private. Logs may contain tokens or personal data.

| Host path or volume | Container path | Access |
|---|---|---|
| `/var/run/docker.sock` | `/var/run/docker.sock` | Read only |

## Start and verify

From `management/dozzle`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:9999`.

Select a disposable container and compare its latest entries with `docker logs --tail=10 CONTAINER`, replacing `CONTAINER` with its name. Verify your access controls block untrusted users.

## Troubleshooting

If no containers appear, check the socket path and Docker permissions. Do not make the socket world-writable.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
