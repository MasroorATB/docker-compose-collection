# Calibre-Web

Browse, manage and read an existing Calibre ebook library through a web interface.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://docs.linuxserver.io/images/docker-calibre-web/) · [Project](https://github.com/janeczku/calibre-web)

## Before you start

Back up your library. Place an existing Calibre library, including its real `metadata.db`, in `./books`. Prepare writable `./config` and set `PUID` and `PGID` to match the intended host account. This template allows writes to the library.

| Host path or volume | Container path | Access |
|---|---|---|
| `./config` | `/config` | Read/write |
| `./books` | `/books` | Read/write |

## Start and verify

From `media/calibre-web`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8085`.

Secure the initial administrator account. Select `/books` as the library folder, search for an existing title and open it.

## Troubleshooting

If the database is missing, confirm `./books/metadata.db` exists and is accessible. An empty database file will not create a Calibre library.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
