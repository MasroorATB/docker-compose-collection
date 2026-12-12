# Troubleshooting

[Operator handbook](README.md) · [App-specific checks](../README.md#applications)

If an existing service opens an empty setup wizard, **stop writes first**. Check the original data paths and project name before creating a new account or database.

## Collect the first error

In the affected stack folder, using the same project settings as deployment, run these read-only checks.

```bash
docker compose config -q
docker compose ps -a
docker compose logs --tail=100
docker system df
df -h
```

Resolve configuration errors before restarting. Review logs locally and redact secrets before sharing. Avoid pruning resources or removing volumes while diagnosing a failure.

## Match the symptom

| Symptom | Next step |
|---|---|
| Port already allocated | Check `docker ps` and `ss -lntup` on Linux. [Change the host port](../docs/ports.md#change-a-port) and apply the configuration again. |
| App exits repeatedly | Find the first fatal log entry. Check required files, image architecture, available disk and [directory permissions](Storage.md). |
| Image will not pull | Check `docker compose config --images`, the registry login, tag and host architecture. |
| Settings appear unchanged | Check exported shell variables, then apply changes with `docker compose up -d`. A restart alone keeps the old configuration. |
| Empty dashboard or missing library | Compare [resolved mount sources](Storage.md) and [volume names](../docs/backup-volumes.md) with your backup records. |
| Works on the server only | A loopback binding is expected. [Forward the host port](Remote-Access.md) to the client. |
| Proxy returns 502 | Test the backend from the proxy’s network. Check [service DNS and container port](Networking.md). |
| Certificate warning | Verify the requested hostname, expiry and certificate chain before signing in. |
| VPN handshake but no traffic | Check [WG-Easy routes, DNS and subnet overlap](../networking/wg-easy/README.md). |
| Redis refuses startup | Verify the [password file](../development/redis/README.md) exists as a readable file, not a directory. |
