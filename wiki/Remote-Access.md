# Remote access, reverse proxies and TLS

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

## Safest starting point: SSH forwarding

On your client:
```sh
ssh -N -L 8083:127.0.0.1:8083 user@server
```
Then open http://127.0.0.1:8083 locally. Replace user, server and ports with your own values. Use SSH keys and a trusted host.

## Reverse proxy

A host-based proxy can reach loopback-published applications. A container-based proxy must use an intentionally shared network and service DNS name, or an explicitly configured reachable host endpoint. It cannot reach a different container by using its own localhost. Configure each hostname, upstream port, WebSocket support where required and TLS. Verify authentication on the application itself.

## Cloudflare

For suitable HTTP applications, Cloudflare Tunnel can connect outbound without opening incoming HTTP ports. Keep access policies and app authentication enabled. If using ordinary proxied DNS with an origin server, prefer Full (strict) TLS with a valid origin certificate. Check current service terms and limits for media streaming and large uploads. Standard HTTP proxying does not carry WireGuard UDP: use DNS-only for the VPN endpoint and intentionally forward its UDP port.

Never publicly expose Redis, Docker socket APIs or unauthenticated dashboards. For private services consider VPN access instead of a public hostname.

See [Cloudflare notes](../docs/cloudflare.md), [security](Security.md), and [official Cloudflare documentation](https://developers.cloudflare.com/).
