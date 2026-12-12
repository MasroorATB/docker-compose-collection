# WG-Easy

Manage a WireGuard VPN server and client configurations through a web interface.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://wg-easy.github.io/wg-easy/latest/getting-started/) · [Source](https://github.com/wg-easy/wg-easy)

## Before you start

**Existing v14 installation?** Save your `wg0.json` and a complete private backup before following the [upstream v15 migration](https://wg-easy.github.io/wg-easy/latest/advanced/migrate/from-14-to-15/). Do not initialize a fresh server over existing keys. See also [moving the old directory](../../docs/repository-layout.md).

For a fresh v15 installation, check Linux WireGuard support, Docker IPv6 networking and access to `/lib/modules`. The container requests `NET_ADMIN` and `SYS_MODULE`. Check for conflicts with `10.42.42.0/24` and `fdcc:ad94:bacf:61a3::/64`. Protect `./wireguard` as private key material.

**UDP 51820 is published on all host interfaces by default.** Check firewall rules before startup. `VPN_PORT` selects the host UDP port. `BIND_IP` and `UI_PORT` apply only to the web UI. Keep `INSECURE` false and arrange a trusted HTTPS proxy for administration.

| Host path or volume | Container path | Access |
|---|---|---|
| `./wireguard` | `/etc/wireguard` | Read/write |
| `/lib/modules` | `/lib/modules` | Read only |

## Start and verify

From `networking/wg-easy`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is HTTPS via your private proxy (UI backend `127.0.0.1:51821`).

Complete setup over HTTPS. Enter the reachable VPN hostname, external UDP port and DNS settings. If behind NAT, forward only the VPN UDP port. Test a client from another network and verify a handshake, name resolution and access to the intended routes.

## Troubleshooting

If there is no handshake, check the endpoint, UDP forwarding and firewall. If a handshake succeeds but traffic fails, check routes, allowed IPs, DNS and subnet overlap. Use [DNS-only for the VPN endpoint](../../docs/cloudflare.md).

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
