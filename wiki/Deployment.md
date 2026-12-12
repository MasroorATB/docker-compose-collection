# Deploy through Portainer

[Operator handbook](README.md) · [Compose CLI alternative](../docs/installation.md)

Use one Portainer stack per app. If the same deployment already runs from the CLI, record its [mounts and project name](Storage.md) and back it up before moving it. Avoid two deployments writing to the same data.

1. Open the [app README](../README.md#applications) and prepare the required files on the **Docker host**. For example, Redis needs its password file and Prometheus needs its YAML configuration.
2. Create a stack with a unique name. Import that folder’s Compose file. Supply the reviewed variables through the stack environment settings.
3. Check every relative bind path. If Portainer resolves it in another directory, use the intended absolute path on the Docker host. Confirm the expected named volumes before starting.
4. Deploy, inspect the published ports and actual mounts, then complete the app’s first test. Check persistence after restarting.

The automated checks use the Compose CLI. Verify the deployment on your Portainer installation separately.
