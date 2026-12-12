# Media

Use container paths in library settings. Check which mounts are read-only before pointing a stack at an existing collection.

| App | Main host port | Storage on the host |
|---|---:|---|
| [Komga](komga/README.md) | 8080 | `./config`, `./books` (read only) |
| [Jellyfin](jellyfin/README.md) | 8096 | `./config`, `./cache`, `./media` (read only) |
| [Audiobookshelf](audiobookshelf/README.md) | 13378 | `./config`, `./metadata`, `./audiobooks` (read only), `./podcasts` |
| [Navidrome](navidrome/README.md) | 4533 | `./data`, `./music` (read only) |
| [Calibre-Web](calibre-web/README.md) | 8085 | `./config`, `./books` |

[All apps](../README.md#applications) · [Storage and permissions](../wiki/Storage.md) · [Port registry](../docs/ports.md)
