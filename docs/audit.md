# Audit status

- Configuration and port registry validation: previous main checks passed.
- Security scanning: scheduled and manual CI workflow added; actual results must be reviewed.
- Runtime smoke tests: manual isolated matrix added; feature tests still required.
- External link checking: scheduled and manual workflow added; links not yet certified.
- Redis authentication and initial account setup: documented.
- Docker socket exposure: privileged access remains necessary for existing management templates; see [socket security](docker-socket.md).
- Image inventory and digest pinning process: see [image versions](image-versions.md). Floating defaults remain until verified pins are available.
- Named volume backup guidance: see [volume backups](backup-volumes.md); no universal database backup is promised.
- Official logos: illustrative icons retained pending asset and licensing review.
- Repository visibility: owner must change manually if integration does not support settings writes.
- Application-specific health checks and full runtime feature tests remain outstanding.

See [runtime testing](runtime-testing.md), [security](security.md), [backups](backups.md), [ports](ports.md).
