# Security and privacy

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

## Threat model

Assume an exposed web application may be attacked, a compromised container may try to reach other services, and a lost backup may reveal credentials. Use least privilege and layered controls; no template guarantees security.

## Deployment checklist

- Keep management ports on loopback; expose only intentionally required services.
- Use trusted HTTPS, strong unique passwords and MFA where supported.
- Complete initial administrator registration before allowing remote access.
- Keep .env, Redis secrets, WireGuard private keys and backups out of Git.
- Review image provenance, release notes and vulnerability scan results.
- Apply OS patches and restrict Docker access to trusted administrators.
- Back up and test restore before upgrades.
- Disable public signup after provisioning when appropriate.

Portainer and Dozzle access the Docker socket. Even a read-only bind mount of docker.sock does not make API operations read-only. Treat both as privileged and isolate them from untrusted users. WG-Easy needs elevated network capabilities. Redis requires its local password configuration and is not encrypted by default.

## Incident response

If a secret leaks, rotate/revoke it immediately, review affected access and logs, and remove exposed copies where possible. Making a repository private does not erase public history or clones. If compromise is suspected, isolate the host, preserve evidence, rebuild from trusted images and restore verified backups rather than assuming a restart fixes it.

See [Security policy](../SECURITY.md), [Docker socket guidance](../docs/docker-socket.md) and [audit status](../docs/audit.md).
