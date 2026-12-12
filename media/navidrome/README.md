# Navidrome

Personal music streaming server compatible with Subsonic clients.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://www.navidrome.org/docs/installation/docker/) · [Project](https://www.navidrome.org/) · [Source](https://github.com/navidrome/navidrome)

## Before you start

Prepare writable `./data` for the index and account settings. Place a tagged sample album in `./music`. The container has read-only access to the music files.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/data` | Read/write |
| `./music` | `/music` | Read only |

## Start and verify

From `media/navidrome`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:4533`.

Create the administrator, wait for the scan and play a track. Check that the album and artist match the tags.

## Troubleshooting

If music is missing, check that Navidrome can read the files at `/music`. Review tags, file formats and scan messages before changing permissions.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
