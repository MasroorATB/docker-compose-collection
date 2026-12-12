# Repository commands

Run commands from the repository root. The Python checks use Python 3. Commands that resolve images or ports also need Docker Compose v2. Use a clean shell so exported settings do not change the results.

| Command | When to use it |
|---|---|
| `bash scripts/validate.sh` | Check committed examples, port registry, application catalog and local Markdown paths together. |
| `python3 scripts/check-links.py` | Check local links and catalog consistency offline without Docker. |
| `python3 scripts/check-ports.py --examples` | Compare resolved template ports with [ports.json](../docs/ports.json). |
| `python3 scripts/check-ports.py` | Check port conflicts using each local `.env` where present. |
| `python3 scripts/check-external-links.py` | Test URLs from the JSON registries over the network. |
| `bash scripts/image-inventory.sh` | List image references from the example environments. |
| `bash scripts/scan-images.sh` | Scan those images with a local Trivy installation. A finding or scanner failure returns a nonzero status. |
| [Offline backup example](../docs/backups.md#example-with-komga) | Use [backup-bind.sh](backup-bind.sh) on a stopped stack directory. |

[security-ci.sh](security-ci.sh) runs the containerized scanner. [smoke-test.sh](smoke-test.sh) removes disposable test volumes and belongs on GitHub-hosted runners only. See [workflow triggers and coverage](../docs/runtime-testing.md).
