# Troubleshooting

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

| Symptom | Check | Action |
|---|---|---|
| Port already allocated | docker ps and ss -lntup | Choose unused host port, update .env and validate registry overrides |
| Container exits | docker compose logs --tail=100 | Review first fatal error, image architecture, required files and permissions |
| UI unreachable remotely | Bind address, firewall, proxy | Loopback is intentional; use SSH tunnel or trusted proxy |
| Permission denied | Host path ownership and image UID | Correct ownership per upstream; avoid chmod 777 |
| Data missing after update | Bind source and named volume identity | Stop writes and inspect old volumes before restoring |
| Proxy returns 502 | Upstream network and target port | Check service DNS and reachability from proxy container |
| TLS warning | Hostname, cert chain and proxy settings | Fix certificate or hostname; do not disable validation permanently |
| Image pull fails | Registry, tag, CPU architecture, DNS | Review upstream tags and authentication; do not substitute unknown images |
| VPN connects but no traffic | Routes, DNS, firewall and subnet conflicts | Check WireGuard logs, allowed IPs and routing; do not disable forwarding blindly |
| Redis refuses startup | Local secrets/redis.conf and permissions | Follow Redis first-run guide; preserve existing credential |

## Diagnostic sequence

```sh
docker compose config -q
docker compose ps -a
docker compose logs --tail=100
docker system df
df -h
```

Run commands in the affected stack. Do not use destructive prune or down -v as a general troubleshooting step. Never include unredacted config or logs in a public issue.

See individual [application guides](Applications.md).
