# Updates and rollback

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

Never blindly update every stateful service at once. Floating image tags can change without a repository edit.

1. Review upstream release notes and migration steps.
2. Record the existing image digest and effective configuration privately.
3. Create a consistent backup and verify restore.
4. Test the intended new version in an isolated environment.
5. Set IMAGE in .env to a tested tag or repository digest.
6. Run docker compose pull and docker compose up -d.
7. Inspect logs and test core features, permissions and data persistence.

A downgrade can fail after a database schema migration. Roll back by restoring a compatible pre-upgrade backup and image together when required, not just changing IMAGE.

Use the inventory script from repository root:
```sh
bash scripts/image-inventory.sh
```

The repository uses Dependabot for GitHub Actions dependencies; container image updates are not universally automated. Review [image version management](../docs/image-versions.md).
