# Check access before deployment

## Before first use

- Review the [published ports](ports.md) and use a supported, patched Docker Engine. [Docker documents a loopback exposure issue on versions before 28.0.0](https://docs.docker.com/engine/network/port-publishing/). Verify reachability from another device after applying firewall or proxy changes.
- Keep admin interfaces private. Finish first-run registration, replace initial credentials, enable MFA where available and close unused signup paths before sharing access.
- Check the [image reference](image-versions.md) and scan results. Restrict access to the host and use the least privilege the image supports.
- Keep `.env`, private keys, databases, logs and backups out of Git. Inspect staged files before committing. Encrypt backups and [test a restore](backups.md).

## Stacks needing extra care

| Stack | Decision before starting |
|---|---|
| [Portainer](../management/portainer/README.md) and [Dozzle](../management/dozzle/README.md) | Decide who can be trusted with [Docker API access](docker-socket.md). |
| [WG-Easy](../networking/wg-easy/README.md) | Review elevated capabilities, host networking, public UDP exposure and key storage. |
| [Redis](../development/redis/README.md) | Supply a private configuration and keep unencrypted traffic on a trusted path. |
| [Vaultwarden](../security/vaultwarden/README.md) | Prepare trusted HTTPS, restrict enrollment and protect all vault data. |

## If a secret leaks

Revoke or rotate it immediately. Check where it was used and review access logs. Copies may remain in Git history, forks, archives and logs. For suspected host compromise, isolate the host, preserve evidence and recover from trusted images and verified backups. [Report the issue privately](../SECURITY.md).
