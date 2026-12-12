# Jellyfin

Stream your own movies, TV shows and music to compatible clients.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://jellyfin.org/docs/general/installation/container/) · [Project](https://jellyfin.org/) · [Source](https://github.com/jellyfin/jellyfin)

## Before you start

Create writable `./config` and `./cache` directories. Put a small test video in `./media`. The library is mounted read-only. The template does not pass through a GPU.

| Host path or volume | Container path | Access |
|---|---|---|
| `./config` | `/config` | Read/write |
| `./cache` | `/cache` | Read/write |
| `./media` | `/media` | Read only |

## Start and verify

From `media/jellyfin`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8096`.

Create the administrator, add a library using `/media` and play the test video. Confirm the library remains after restarting.

## Troubleshooting

For an empty library, check read permissions and the path inside the container. For stuttering playback, check the client codec, transcoding logs, CPU load and free cache space.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
