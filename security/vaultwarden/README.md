# Vaultwarden

Unofficial Bitwarden-compatible password vault server written in Rust.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://github.com/dani-garcia/vaultwarden/wiki) · [Project](https://github.com/dani-garcia/vaultwarden)

## Before you start

Prepare writable `./data` and a trusted HTTPS proxy. Replace `DOMAIN=https://vault.example.invalid` with the exact HTTPS URL clients will use. The loopback port is the proxy backend. Keep access private during provisioning.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/data` | Read/write |

## Start and verify

From `security/vaultwarden`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is HTTPS at your configured `DOMAIN` (backend `127.0.0.1:8222`).

Registration starts closed. For a fresh instance without invitations, restrict access to yourself, set `SIGNUPS_ALLOWED=true`, run `docker compose up -d` and create your account. Immediately set it back to `false` and run `docker compose up -d` again. Confirm new registrations are blocked before allowing other users. Sync a harmless test item between two clients.

## Troubleshooting

Check the certificate, `DOMAIN` and proxy headers if clients cannot sign in. Check WebSocket forwarding for live sync problems. Protect the entire data directory, including keys, database and attachments.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
