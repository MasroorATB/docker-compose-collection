# Development

Adminer needs a separate SQL database. Gitea publishes web access only. Redis needs a password file before it can start.

| App | Main host port | Storage on the host |
|---|---:|---|
| [Gitea](gitea/README.md) | 3005 | `./data` |
| [Adminer](adminer/README.md) | 8084 | No app data mount |
| [Redis](redis/README.md) | 6379 | `./data`, `./secrets/redis.conf` (read only) |

[All apps](../README.md#applications) · [Storage and permissions](../wiki/Storage.md) · [Port registry](../docs/ports.md)
