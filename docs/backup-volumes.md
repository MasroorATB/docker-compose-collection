# Back up Docker-managed volumes

The directory helper cannot see these volumes. Compose usually prefixes the volume key with the project name. Verify the actual volume before taking a snapshot.

| Stack | Volume key | Container path |
|---|---|---|
| [Grafana](../monitoring/grafana/README.md) | `grafana-data` | `/var/lib/grafana` |
| [Portainer](../management/portainer/README.md) | `portainer-data` | `/data` |
| [Prometheus](../monitoring/prometheus/README.md) | `prometheus-data` | `/prometheus` |

## Identify the volume

Run in the deployed stack folder while the container exists. This lists each mount’s type, volume name and destination without printing environment variables.

```bash
docker compose ps -aq | while read -r id; do
  docker inspect --format '{{range .Mounts}}{{println .Type .Name .Destination}}{{end}}' "$id"
done
```

## Capture and restore

1. Match the destination above to the printed volume name. Confirm it with `docker volume inspect NAME`, replacing `NAME` with that exact value.
2. Stop every writer, including other projects that share the volume. Use the application’s backup feature or take a consistent storage snapshot. For a file archive, mount the verified volume read-only in a trusted backup container and preserve numeric ownership and permissions.
3. Save the stack configuration separately, including Prometheus’s `prometheus.yml` when applicable. Restart the original service after the backup and verify it.
4. Restore into a **new empty volume** on an isolated host. Inspect the test container’s mounts again. Confirm the saved dashboard, local environment settings or expected time series are present before relying on the backup.

[Full recovery checklist](backups.md#prove-you-can-restore) · [Docker volume reference](https://docs.docker.com/reference/compose-file/volumes/)
