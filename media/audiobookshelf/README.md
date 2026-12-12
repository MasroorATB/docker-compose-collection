# Audiobookshelf

Organize and stream audiobooks and podcasts, with listening progress.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://www.audiobookshelf.org/guides/docker-install/) · [Project](https://www.audiobookshelf.org/) · [Source](https://github.com/advplyr/audiobookshelf)

## Before you start

Prepare writable `./config`, `./metadata` and `./podcasts`. Place a sample book in `./audiobooks`. The app can read that library but cannot edit its files.

| Host path or volume | Container path | Access |
|---|---|---|
| `./config` | `/config` | Read/write |
| `./metadata` | `/metadata` | Read/write |
| `./audiobooks` | `/audiobooks` | Read only |
| `./podcasts` | `/podcasts` | Read/write |

## Start and verify

From `media/audiobookshelf`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:13378`.

Secure the first account. Add an audiobook library at `/audiobooks` and a podcast library at `/podcasts`. Play part of a book and confirm playback resumes after a restart.

## Troubleshooting

For a missing title, check the library type and container path. For failed downloads or missing cover art, check write access to the podcast and metadata directories.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
