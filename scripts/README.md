# Maintenance tools

[Repository home](../README.md) · [Testing guide](../wiki/Testing.md)

Run from the repository root unless a script specifies otherwise.

| Script | Purpose |
|---|---|
| [validate.sh](validate.sh) | Validate Compose, ports, catalog and links |
| [check-ports.py](check-ports.py) | Check default or customized port allocations |
| [check-links.py](check-links.py) | Check local links and catalog consistency |
| [check-external-links.py](check-external-links.py) | Check upstream URLs |
| [image-inventory.sh](image-inventory.sh) | List image references |
| [scan-images.sh](scan-images.sh) | Local Trivy scan |
| [security-ci.sh](security-ci.sh) | CI security scan |
| [smoke-test.sh](smoke-test.sh) | Disposable CI runners only |
| [backup-bind.sh](backup-bind.sh) | Offline stack-directory backup |

Read the relevant wiki guide before use. Never run disposable cleanup on production data.
