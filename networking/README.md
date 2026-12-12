# Networking

Keep both admin pages private. Proxy web traffic and WireGuard UDP use separate listeners. Check [all published ports](../docs/ports.md) before configuring forwarding.

| App | Main host port | Storage on the host |
|---|---:|---|
| [Nginx Proxy Manager](nginx-proxy-manager/README.md) | 8181 | `./data`, `./letsencrypt` |
| [WG-Easy](wg-easy/README.md) | 51821 | `./wireguard` |

[All apps](../README.md#applications) · [Storage and permissions](../wiki/Storage.md) · [Port registry](../docs/ports.md)
