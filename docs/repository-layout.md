# Move a legacy stack

New installations use the app folders below. The top-level folders now contain directions only.

| Old folder | Current guide | Check before switching |
|---|---|---|
| `komga/` | [media/komga](../media/komga/README.md) | Check `config` and `books` paths, host port 8080, container port 25600 and any old `/komga` proxy prefix. |
| `wg-easy/` | [networking/wg-easy](../networking/wg-easy/README.md) | Preserve private keys and the v14 export. Follow the [v15 migration steps](https://wg-easy.github.io/wg-easy/latest/advanced/migrate/from-14-to-15/) before initializing. |

## Preserve your data

1. Before updating the old checkout, record the project name, [actual mount sources](../wiki/Storage.md), image digest, port mappings and settings. Keep them private.
2. Stop the old project and other writers. Make a [verified backup](backups.md) and keep the old checkout available for recovery.
3. Prepare a separate checkout. Compare the old settings with the new example and transfer only applicable values. Restore compatible data with its ownership intact or deliberately map the original absolute paths. A relative bind now resolves from the new folder.
4. Check `docker compose config` privately from the new folder. Reuse the original project name with `docker compose -p NAME` where required for volume identity. Use the same project option for every command.
5. Start only the new project. Verify the actual mounts, previous data, access and the app’s first test. If the service looks empty, stop writes and [trace the storage](../wiki/Troubleshooting.md) before initializing anything.
