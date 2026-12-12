# Find the data behind a container

[Operator handbook](README.md) · [Backup procedure](../docs/backups.md)

From the deployed stack folder, inspect the existing containers, including stopped ones. Use the same project name and Compose files you used to start the service.

```bash
docker compose ps -aq | while read -r id; do
  docker inspect --format '{{range .Mounts}}{{println .Type .Source .Destination .RW}}{{end}}' "$id"
done
```

Each line shows the mount type, resolved source, destination inside the container and whether writes are allowed. If the command prints nothing, check the project and container state before creating directories.

| What you see | What to check |
|---|---|
| `bind` | Verify the actual host path. A new empty folder can hide a path mistake. Check whether the app needs a file or a directory. |
| `volume` | Look up the [actual volume name](../docs/backup-volumes.md). A changed project name can select an empty volume. |
| `false` in the last column | The mount is read-only. Keep it that way for source libraries unless the app must write there. |

## Permission denied

Check the host path with `ls -ld` and compare its numeric ownership with the identity the image uses. Komga sets the container user directly. Calibre-Web and Syncthing pass `PUID` and `PGID` to their images. Several other examples list those variables without using them.

Grant access only to the paths that need it. Avoid recursive ownership changes on a shared library and never use `chmod 777` as a general fix. Check free space with `df -h` before a migration or restore.
