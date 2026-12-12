# Reach a service from another computer

[Operator handbook](README.md) · [Security checklist](../docs/security.md)

## Forward one port over SSH

For IT-Tools running on a server, run this on your **laptop**. Replace `user@server` with your SSH destination and verify the server’s host key.

```bash
ssh -N -o ExitOnForwardFailure=yes -L 127.0.0.1:18083:127.0.0.1:8083 user@server
```

Leave the session open and visit `http://127.0.0.1:18083` on the laptop. The first port is local to the laptop. The last port is the published port on the server. Press Ctrl+C to close the tunnel.

For another app, use its [host port](../docs/ports.md) and the scheme and hostname required by its guide. If forwarding succeeds but the page fails, verify the service on the server first.

## Use a reverse proxy

A proxy on the host can forward to the loopback port. A proxy in another container needs [shared networking](Networking.md) or a reachable host address. Point it at the service name and container port when sharing a network.

Configure the correct hostname, TLS certificate, access policy and WebSocket support where required. Test login and verify private endpoints are inaccessible without authorization. For Cloudflare or WireGuard, [choose the correct protocol](../docs/cloudflare.md).
