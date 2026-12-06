# komga

Category: Media. Upstream: https://komga.org/docs/installation/docker/

## Deploy

From this directory, copy .env.example to .env, review settings, create bind directories with appropriate ownership (do not chmod 777), then run:

```sh
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
docker compose logs --tail=100
```

Local port: 8080. For remote administration, use an SSH tunnel or trusted HTTPS proxy. Existing users: back up your data and review migration notes; the container port is now 25600, host remains 8080. Copy existing config/books to the new paths or edit mounts; the old /komga base path is no longer set. Ensure directories are writable by the configured UID.

## Maintenance

Read upstream release notes, back up all persistent storage and .env securely, then pull and recreate. For database-backed apps use upstream-consistent backup procedures. Restore to a test instance first. Never use down -v unless intentional data deletion is desired. See [security guide](../../docs/security.md).

Template only: runtime deployment has not been tested.
