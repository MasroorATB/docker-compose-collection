# Cloudflare access options

Choose the path by protocol. Keep application authentication enabled and test access from outside your network.

| Traffic | Approach |
|---|---|
| Private administration | Start with [SSH forwarding](../wiki/Remote-Access.md). If using Cloudflare Access, configure a restrictive policy and verify that direct origin access cannot bypass it. |
| Web app via Cloudflare Tunnel | A host connector can reach a loopback backend. A containerized connector needs a [network path to the service](../wiki/Networking.md). |
| Proxied HTTPS origin | Choose a [supported port](https://developers.cloudflare.com/fundamentals/reference/network-ports/) and use [Full (strict)](https://developers.cloudflare.com/ssl/origin-configuration/ssl-modes/full-strict/) with a valid origin certificate. |
| [WireGuard VPN](../networking/wg-easy/README.md) | Use a DNS-only record for the UDP endpoint. The standard HTTP proxy cannot carry the VPN traffic. A DNS-only record reveals the destination address. Keep the admin UI private. |

For media and file transfers, check service limits and terms before routing traffic through a proxy. Test with a representative file size.
