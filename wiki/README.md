# Docker Compose Collection Wiki

A practical handbook for deploying and maintaining the 20 independent self-hosted stacks in this repository. Start with a single application, verify its behavior, and expand gradually. Configuration checks are not runtime certification.

## Start here

| Guide | Purpose |
|---|---|
| [Getting started](Getting-Started.md) | Prerequisites and first deployment |
| [Deployment and Portainer](Deployment.md) | Compose CLI and Portainer workflows |
| [Networking and ports](Networking.md) | Host/container ports and shared networks |
| [Remote access, TLS and Cloudflare](Remote-Access.md) | Safe access from outside the server |
| [Security and privacy](Security.md) | Threat model and hardening |
| [Storage and permissions](Storage.md) | Persistent data and ownership |
| [Backup and disaster recovery](Backup-Recovery.md) | Backup planning, restore and disaster recovery |
| [Updates and rollback](Updates.md) | Controlled upgrades and version pinning |
| [Monitoring and logs](Monitoring.md) | Health, availability and logs |
| [Troubleshooting](Troubleshooting.md) | Diagnose common failures |
| [Testing and CI](Testing.md) | What CI checks and what remains untested |
| [Architecture and stack combinations](Architecture.md) | Combine services without unnecessary exposure |
| [Frequently asked questions](FAQ.md) | Answers to common questions |
| [Contributing and conventions](Contributing.md) | Add and maintain stacks consistently |

## Application directory

[Browse all 20 services](Applications.md), including deployment notes, upstream links, port assignments, storage, first-run checks and troubleshooting.

## Canonical references

- [Repository README](../README.md)
- [Port registry](../docs/ports.md)
- [Current audit status](../docs/audit.md)
- [Security policy](../SECURITY.md)

The wiki is version-controlled with the Compose files. All paths and examples refer to this repository unless explicitly noted. Never put passwords, private keys, real domains or personal server details in documentation.
