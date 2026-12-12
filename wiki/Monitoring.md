# Monitor a running stack

[Operator handbook](README.md) · [Troubleshooting](Troubleshooting.md)

Start with `docker compose ps -a` and `docker compose logs --tail=100` in the affected app folder. The templates rotate Docker JSON logs. Check application files and database growth separately. Redact credentials and personal information before sharing logs.

| Question | Tool | Test |
|---|---|---|
| Can a client reach the app? | [Uptime Kuma](../monitoring/uptime-kuma/README.md) | Monitor a meaningful response. Stop a disposable endpoint and confirm both outage and recovery notifications. |
| Are metrics being collected? | [Prometheus](../monitoring/prometheus/README.md) | Query `up`. The supplied configuration scrapes only Prometheus itself. Add a target for each extra service that exposes metrics. |
| Can I see a trend? | [Grafana](../monitoring/grafana/README.md) | [Connect it to Prometheus](Networking.md) and save a panel with a time range that includes recent samples. |
| What happened at the time of failure? | [Dozzle](../management/dozzle/README.md) | Match the error timestamp to the alert. Use the CLI instead if you do not need a persistent log viewer with Docker socket access. |

Track disk usage, certificate expiry and the age of the last verified backup separately. Test notifications from the network where the monitor actually runs.
