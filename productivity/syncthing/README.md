# Syncthing

Synchronize files directly between trusted devices without central cloud storage.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://github.com/syncthing/syncthing) · [Project](https://syncthing.net/)

## Before you start

Prepare writable `./data` and match `PUID` and `PGID` to its owner. Keep the GUI on loopback. `SYNC_BIND_IP` independently binds TCP and UDP 22000 to loopback by default. For direct LAN connections, choose a trusted private interface and review firewall rules. The template does not publish a separate discovery port.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/var/syncthing` | Read/write |

## Start and verify

From `productivity/syncthing`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8384`.

Set a GUI password. Pair a trusted test device by verifying both device IDs. Share a disposable folder under `/var/syncthing` and check a small file in each direction. Keep separate backups because deletions can sync too.

## Troubleshooting

Check device approval, peer addresses, folder ownership and the actual transport in use. Changing `HOST_PORT` moves only the GUI.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
