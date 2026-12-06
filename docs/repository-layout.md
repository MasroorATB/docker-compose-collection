# Repository layout and migration

[Home](../README.md) · [Wiki](../wiki/README.md) · [Port registry](ports.md)

All canonical stacks live in one of seven category directories: development, management, media, monitoring, networking, productivity and security. Each stack has a Compose file, environment example and README. The wiki contains operator guides and docs contains technical references and machine-readable metadata. Scripts are shared tooling; .github contains automation.

## Legacy paths

| Previous | Canonical |
|---|---|
| komga | media/komga |
| wg-easy | networking/wg-easy |

Only documentation redirects remain at the previous paths. No duplicate Compose stacks are retained. Default ports, image references and mount definitions remain unchanged.

## Existing deployments

Do not simply start the new path while the old stack is running. Before updating the checkout, record the old Compose project name and resolved mount sources, stop the old stack and make verified backups of all data and secrets. Copy local .env and bind-mounted state to the canonical directory, preserving ownership, or explicitly point the new Compose file at the original absolute host paths. Never commit state or credentials. Keep the original project name via docker compose -p PROJECT when necessary to retain named volume identity. Validate configuration and inspect mounts before starting; verify data and connectivity after startup. Keep the old backup until restore has been tested. Existing deployments using pinned repository revisions may continue independently until ready to migrate.

For new installations, use canonical paths only.