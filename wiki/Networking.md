# Connect two Compose projects

[Operator handbook](README.md) · [All port mappings](../docs/ports.md)

Each project normally has a separate network. From the host, use the published host port. From another container on a shared network, use the service name and container port. A container’s `localhost` points to itself.

## Example with Grafana and Prometheus

This optional example assumes both projects run on one Docker host. It leaves the host bindings unchanged. Create a dedicated network once. If the name already exists, inspect its members before using it.

```bash
docker network create compose-metrics
```

Save the following as `metrics.yaml` in `monitoring/grafana`. Save a second copy in `monitoring/prometheus` with the service key `grafana` changed to `prometheus`. Keep these local edits out of commits.

```yaml
services:
  grafana:
    networks:
      - default
      - metrics
networks:
  metrics:
    external: true
    name: compose-metrics
```

From each folder, check the merged configuration and apply it. Continue using both files for future changes to these deployments.

```bash
docker compose -f docker-compose.yml -f metrics.yaml config -q &&
docker compose -f docker-compose.yml -f metrics.yaml up -d
```

In Grafana, set the Prometheus data source URL to `http://prometheus:9090`. Test the connection, then query `up`. If the host can open Prometheus but Grafana cannot, use `docker network inspect compose-metrics` to confirm both containers joined.

Only attach services that should communicate. Containers on a shared network can reach each other’s listening ports even when the host mapping uses loopback.

[Docker networking guide](https://docs.docker.com/compose/how-tos/networking/) · [Monitoring](Monitoring.md)
