# Networking and port management

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

A mapping such as 127.0.0.1:8080:25600 means host TCP port 8080 forwards to container port 25600. Internal ports can repeat across independent containers; published host ports must be coordinated.

The [port registry](../docs/ports.md) lists all 25 current mappings. TCP and UDP are distinct protocols; Syncthing intentionally uses 22000 on both. Only WireGuard's UDP listener is intentionally publicly bound by default. Nginx Proxy Manager's web ports default to loopback.

```sh
python3 scripts/check-ports.py --examples
python3 scripts/check-ports.py
ss -lntup
docker ps --format '{{.Names}} {{.Ports}}'
```

Run the Python commands from the repository root. The checker validates configured allocations, not other host processes. Inspect actual listeners before starting. Shell environment overrides .env values in Compose; avoid exporting generic HOST_PORT globally.

## Cross-stack connectivity

Each Compose project normally has its own network. A container's localhost is itself, not the host or another container. For services that must talk, deliberately create a shared external Docker network and attach only the required services using a reviewed Compose override. Use unique service DNS names. Do not attach databases to a general public-facing network.

Avoid host network mode unless specifically required; it bypasses ordinary port mapping assumptions. Check firewall rules externally because Docker can interact with host firewall rules in unexpected ways.

Next: [Remote access](Remote-Access.md).
