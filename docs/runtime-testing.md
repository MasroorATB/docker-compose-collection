# What the checks prove

[Current GitHub Actions runs](https://github.com/MasroorATB/docker-compose-collection/actions) · [Local commands](../scripts/README.md)

Compare the run’s commit with the revision you plan to deploy. A documentation edit triggers validation. It does not automatically retest the images.

| Workflow | When it runs | Coverage |
|---|---|---|
| [Validate Compose](../.github/workflows/validate.yml) | Pushes and pull requests | Bash syntax, ShellCheck, example image inventory, backup creation and overwrite refusal, resolved example ports, catalog consistency and local Markdown paths |
| [Isolated application smoke tests](../.github/workflows/smoke.yml) | Manual or a push changing the smoke script or workflow | Pulls and starts each listed stack on a disposable runner, connects to the first published TCP port and checks container state |
| [Security audit](../.github/workflows/security.yml) | Weekly, manual or a push changing the scan scripts or workflow | Scans the checkout for secrets and the example images for high and critical vulnerabilities. Inspect the log to distinguish findings from scanner errors. |
| [External links](../.github/workflows/links.yml) | Weekly or manual | Requests project, source and documentation URLs in the two JSON registries. Other Markdown URLs and section anchors are outside this check. |

## Check your deployment

1. Run `bash scripts/validate.sh` at the repository root, then `python3 scripts/check-ports.py` to include local settings.
2. On a test host, verify your selected image, actual mounts and published addresses. Use the first test in the [app README](../README.md#applications).
3. Confirm login and denied access, then check that test data survives a restart and a [restore](backups.md). For WireGuard, verify a real UDP handshake and routes. A successful TCP check only covers the UI listener.

**Keep the smoke script on disposable GitHub-hosted runners.** Its cleanup removes the test project’s volumes. Never point it at a running installation.
