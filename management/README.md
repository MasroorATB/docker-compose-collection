# Management

Both apps can reach the [Docker socket](../docs/docker-socket.md). Restrict them to trusted host administrators.

| App | Main host port | Storage on the host |
|---|---:|---|
| [Portainer](portainer/README.md) | 9443 | `portainer-data` |
| [Dozzle](dozzle/README.md) | 9999 | No app data mount |

[All apps](../README.md#applications) · [Storage and permissions](../wiki/Storage.md) · [Port registry](../docs/ports.md)
