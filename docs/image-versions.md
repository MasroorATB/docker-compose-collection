# Image version management

Existing IMAGE overrides remain supported. Do not treat latest, lts or major tags as immutable. On the target architecture, pull the intended image, review release notes and vulnerabilities, run smoke and feature tests, then record a digest in the local .env IMAGE variable.

```sh
docker compose pull
docker compose config --images
docker image inspect --format '{{json .RepoDigests}}' IMAGE_REFERENCE
```

Use the matching repository digest, not an unrelated image ID. Keep previous versions and application-consistent backups; schema upgrades can prevent rollback. Dependabot's Docker ecosystem does not reliably discover variable-substituted images, so use the generated inventory and upstream release monitoring. Do not blindly auto-update production containers.
