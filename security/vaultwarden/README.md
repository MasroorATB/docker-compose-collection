# vaultwarden

Category: Security. Upstream: https://github.com/dani-garcia/vaultwarden/wiki

## Deploy

From this directory, copy .env.example to .env, review settings, create bind directories with appropriate ownership (do not chmod 777), then run:

```sh
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
docker compose logs --tail=100
```

Local port: 8222. For remote administration, use an SSH tunnel or trusted HTTPS proxy. Configure trusted HTTPS and DOMAIN before use; temporarily enable signups only for initial account creation, then disable.

## Maintenance

Read upstream release notes, back up all persistent storage and .env securely, then pull and recreate. For database-backed apps use upstream-consistent backup procedures. Restore to a test instance first. Never use down -v unless intentional data deletion is desired. See [security guide](../../docs/security.md).

Template only: runtime deployment has not been tested.
