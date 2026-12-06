# Maintenance

Review upstream releases and advisories monthly. Pin tested image digests in .env, back up, pull, recreate and smoke test. Roll back only if data schema compatibility is confirmed. Check logs, disk space, TLS expiration, service health and restore tests. Do not automatically update stateful apps without backup. Dependabot proposals must be reviewed; Compose variable-based image references may not be detected.
