# Deployment and Portainer

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

## Compose CLI

From the selected stack directory, copy .env.example to .env only if .env does not exist. Review all values and local prerequisites. Then run:
```sh
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
docker compose logs --tail=100
```

Use docker compose stop to stop containers without deleting them. Use docker compose down to remove containers and project networks; persistent named volumes remain unless explicitly removed. Never use down -v casually.

## Portainer

Create a separate stack for each application. Paste or import its Compose file and supply variables in Portainer's stack environment settings. Relative bind mounts resolve in the deployment context, not necessarily your original checkout: replace them with explicit host paths where necessary. Prepare files such as Prometheus configuration and Redis secrets on the actual Docker host. Use a unique stack name. Do not start a CLI and Portainer deployment of the same stack simultaneously.

## Verify

Inspect the deployed configuration and published ports, check logs, and complete first-run authentication. Portainer compatibility has not been runtime-certified across all services.

For upgrades see [Updates](Updates.md).
