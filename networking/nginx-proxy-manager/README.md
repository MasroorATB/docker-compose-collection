# Nginx Proxy Manager

Manage reverse proxy hosts, redirects and TLS certificates through a web UI.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://nginxproxymanager.com/setup/) · [Project](https://nginxproxymanager.com/) · [Source](https://github.com/NginxProxyManager/nginx-proxy-manager)

## Before you start

Prepare writable `./data` and `./letsencrypt`. Protect both in backups. `BIND_IP` and `HOST_PORT` control the admin page. `PROXY_BIND_IP` independently controls ports 80 and 443. All three start on loopback.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/data` | Read/write |
| `./letsencrypt` | `/etc/letsencrypt` | Read/write |

## Start and verify

From `networking/nginx-proxy-manager`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8181`.

Secure the administrator account. Add a test proxy host for a backend on a [shared network](../../wiki/Networking.md). Verify the intended hostname, certificate and application response from a trusted client.

## Troubleshooting

For a 502, check the backend service name and container port. For certificate failures, check DNS and the requirements of your chosen validation method. Leave the admin port private.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
