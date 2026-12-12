# Pin a tested image

A tag such as `latest`, `lts` or `15` can point to a different build over time. Record the running image **before** you pull a replacement. In a running single-service stack, use the container’s image ID to find its repository digests.

```bash
id=$(docker compose ps -q) &&
image_id=$(docker inspect --format '{{.Image}}' "$id") &&
docker image inspect --format '{{json .RepoDigests}}' "$image_id"
```

Save the complete matching `repository@sha256:…` reference privately with the backup. If the list is empty, locate the correct registry digest and verify it before upgrading. A local image ID cannot substitute for the registry reference.

Test the candidate on an isolated host with the same architecture. Review release notes, scan it, run the app’s first test and confirm you can restore a backup. Put the complete tested reference in the app’s `.env` as `IMAGE=repository@sha256:…`, replacing the entire example value.

Run `docker compose config --images` in that folder to verify the effective reference. The repository inventory script uses `.env.example`, so it cannot confirm your local pin.

[Apply an update or roll back](maintenance.md)
