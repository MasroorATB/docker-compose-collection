# Monitoring and logs

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

Start with docker compose ps and docker compose logs --tail=100. Logs can contain tokens or personal details; redact before sharing. The templates include bounded Docker log rotation, but application-specific logs may need separate management.

## Suggested monitoring stack

- [Uptime Kuma](apps/uptime-kuma.md): availability checks and alerts.
- [Prometheus](apps/prometheus.md): metrics scraping and queries.
- [Grafana](apps/grafana.md): dashboards using connected data sources.
- [Dozzle](apps/dozzle.md): live Docker logs, privileged access required.

These stacks are independent. Prometheus currently scrapes itself by default; other targets and exporters require explicit configuration. Grafana needs a reachable Prometheus data source; use a carefully scoped shared network or other intentional connectivity. Uptime Kuma cannot reach other containers by its own localhost.

Monitor uptime, latency, disk space, memory, CPU, certificate expiry, backup age and restore success. Configure notifications and test alert delivery. An open TCP port alone is not proof of application health.
