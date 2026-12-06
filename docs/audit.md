# Audit and deployment status

Configuration validation is not runtime certification. The repository uses loopback management bindings, rolling logs and an explicit port registry. Redis requires a locally generated password file. Never publish Redis or Docker socket-based management tools to the public internet.

## Outstanding checks

- Repository visibility: owner must change in GitHub settings if the integration lacks administration writes.
- Pin image versions/digests after successful testing; floating tags remain in templates.
- Run image vulnerability scans and smoke tests on an isolated host before production.
- Portainer and Dozzle retain privileged Docker socket access; read-only mounting does not make Docker API read-only. Restrict access to trusted administrators; consider a separately reviewed socket proxy or isolated host.
- Application-specific health checks require testing against each actual image; Redis is the first explicit check.
- Official logo licensing and external link reachability require independent review.
- Named volume and application-consistent database backup tooling require dedicated procedures.

See [security](security.md), [backups](backups.md), [ports](ports.md).
