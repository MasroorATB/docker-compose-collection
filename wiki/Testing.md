# Testing and continuous integration

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

| Workflow | What it checks | What it does not establish |
|---|---|---|
| Validate Compose | Resolved configuration, port registry and local links/catalog | Running app functionality |
| Isolated smoke tests | Image pull, container startup, first TCP listener and state | Feature behavior, persistence, TLS and VPN handshake |
| Security audit | Configured Trivy image and secret scans | Absence of all vulnerabilities or secrets |
| External links | Reachability of catalog/upstream URLs | Correctness of every documentation claim |

Run bash scripts/validate.sh from the repository root. Use GitHub Actions to inspect actual workflow results and manually start eligible workflows. A configured workflow is not a successful run.

## Acceptance checklist per service

- Compose config passes and image pulls on target architecture.
- Service stays running and intended endpoint responds.
- Initial setup and authentication work.
- A representative feature works with non-sensitive test data.
- Data survives restart and restores from backup.
- Exposure matches intended firewall/proxy policy.
- Vulnerability findings are reviewed.

The smoke test uses disposable CI storage; do not run cleanup on production volumes. See [runtime testing](../docs/runtime-testing.md) and [audit status](../docs/audit.md).
