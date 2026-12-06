# nginx-proxy-manager

Category: Networking. Upstream: https://nginxproxymanager.com/setup/

## Deploy

From this directory, copy .env.example to .env, review settings, create bind directories with appropriate ownership (do not chmod 777), then run:

```sh
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
docker compose logs --tail=100
```

Local port: 8181. For remote administration, use an SSH tunnel or trusted HTTPS proxy. Proxy ports 80/443 are loopback-only; change PROXY_BIND_IP only if intentionally serving traffic. Secure the initial administrator account immediately.

## Maintenance

Read upstream release notes, back up all persistent storage and .env securely, then pull and recreate. For database-backed apps use upstream-consistent backup procedures. Restore to a test instance first. Never use down -v unless intentional data deletion is desired. See [security guide](../../docs/security.md).

Template only: runtime deployment has not been tested.
