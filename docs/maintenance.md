# Update or roll back one service

## Before the change

- Review the upstream release notes for required intermediate versions and data migrations. Dependabot here tracks GitHub Actions. Check application releases separately.
- Save the current settings and [running image digest](image-versions.md). Take a [tested backup](backups.md) of all storage, including external databases.
- Try the upgrade on an isolated copy first. Confirm the version works with your CPU architecture, permissions and existing data.

## Apply and verify

Set `IMAGE` in the stack’s `.env` to the tested reference. From that folder, confirm the selected image before pulling it.

```bash
docker compose config --images
```

If it matches, apply the update.

```bash
docker compose config -q &&
docker compose pull &&
docker compose up -d &&
docker compose ps -a &&
docker compose logs --tail=100
```

Repeat the [app’s first test](../README.md#applications) with an existing item. Check access, data, monitoring and backup jobs before updating another service.

## If verification fails

Stop writes and save the logs privately. If the previous release supports the current data format, restore its settings and digest, then repeat the deployment commands. If a migration changed the data format or compatibility is unclear, restore the pre-upgrade backup and matching image together in isolation. Verify the restored data before switching traffic back.
