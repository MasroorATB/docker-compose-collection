# Redis

In-memory data store for caching, data structures and messaging.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://hub.docker.com/_/redis) · [Project](https://redis.io/) · [Source](https://github.com/redis/redis)

## Before you start

Use a trusted private host. This service speaks Redis over TCP without TLS. Prepare writable `./data`. The server starts with append-only persistence and needs a **file** at `./secrets/redis.conf` before Compose runs.

For a fresh install, run this once from `development/redis` with OpenSSL installed. If you already have a configuration, keep it and verify the container can read it.

```bash
(
  set -eC
  umask 077
  mkdir -m 700 secrets
  password=$(openssl rand -hex 32)
  printf 'requirepass %s\n' "$password" > secrets/redis.conf
  chmod 644 secrets/redis.conf
)
```

The private directory limits host access while the container reads the single mounted file. If `secrets` exists, the block stops. Inspect it before proceeding. Keep an encrypted copy of the configuration and store the generated password in your password manager. Never paste it into a shell command.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/data` | Read/write |
| `./secrets/redis.conf` | `/run/redis/redis.conf` | Read only |

## Start and verify

From `development/redis`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is Redis TCP at `127.0.0.1:6379`.

Run both commands from this folder. The first should return `NOAUTH`. At the second prompt, enter the generated password and expect `PONG`.

```bash
docker compose exec redis redis-cli ping
docker compose exec redis redis-cli --askpass ping
```

The health check confirms only that Redis rejects unauthenticated clients. In a disposable instance, write a test key with an authenticated client, restart and read it back.

## Troubleshooting

For a startup error, confirm `test -f secrets/redis.conf` succeeds and inspect permissions on the file and `./data`. For client errors, confirm the client uses the same password.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
