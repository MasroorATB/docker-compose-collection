# Komga

Digital library server for comics, manga and ebooks, with browser reading and reading-progress tracking.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://komga.org/docs/installation/docker/) · [Project](https://komga.org/) · [Source](https://github.com/gotson/komga)

## Before you start

**Moving an older installation?** Follow the [migration guide](../../docs/repository-layout.md) first. The default host port is still `8080`, the container listens on `25600` and the template no longer sets the old `/komga` prefix.

Create `./config` and `./books`. Match `PUID` and `PGID` to a user who can write configuration and read books. The container mounts books read-only. Check that the default `JAVA_TOOL_OPTIONS=-Xmx2g` leaves enough memory for the rest of the host.

| Host path or volume | Container path | Access |
|---|---|---|
| `./config` | `/config` | Read/write |
| `./books` | `/books` | Read only |

## Start and verify

From `media/komga`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8080`.

Create an administrator, add `/books` as a library and scan a sample comic. Open a few pages, restart the service and check that reading progress remains.

## Troubleshooting

For failed scans, check book formats and directory access. For proxy errors, check the base path and use the [correct port for your network](../../wiki/Networking.md).

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
