# redis

Category: Development. Upstream: https://hub.docker.com/_/redis

## Deploy

Before starting, generate a private Redis configuration on the host (Linux/macOS shell). Run these commands once from this directory; do not overwrite an existing credential:

```sh
umask 077
mkdir -p secrets
( set -C; printf 'requirepass %s\n' "$(openssl rand -hex 32)" > secrets/redis.conf )
chmod 644 secrets/redis.conf
chmod 700 secrets
```

The file must be readable by the Redis container user; the parent directory restricts host access. Back up the file securely. Existing clients must be updated to authenticate. The healthcheck verifies unauthenticated access is rejected; test authenticated reads and writes separately. Never expose Redis publicly.

From this directory, copy .env.example to .env, review settings, create bind directories with appropriate ownership (do not chmod 777), then run:

```sh
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
docker compose logs --tail=100
```

Local port: 6379. Use an SSH tunnel for remote administration; Redis is not an HTTP service. Authentication is required, but traffic is not encrypted by default. Local trusted development only.

## Maintenance

Read upstream release notes, back up all persistent storage and .env securely, then pull and recreate. For database-backed apps use upstream-consistent backup procedures. Restore to a test instance first. Never use down -v unless intentional data deletion is desired. See [security guide](../../docs/security.md).

Template only: runtime deployment has not been tested.
