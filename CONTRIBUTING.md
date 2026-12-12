# Contributing

## Add or change a stack

1. Keep each app in `category/app/` with `docker-compose.yml`, `.env.example` and a README. Document its required files, actual mount paths, permissions, privileges, sign-in steps, a first test and one common failure. Link to the [shared startup commands](docs/installation.md#start-the-stack).
2. Bind admin ports to loopback. Choose a unique host port per protocol in the [registry](docs/ports.md). Explain any change to existing ports, data paths or project names and provide a migration path.
3. Update the [main directory](README.md#applications), category README, [catalog](docs/catalog.json), [port data](docs/ports.json) and [port table](docs/ports.md). Keep the catalog’s port entries in registry order. Check the [smoke matrix](.github/workflows/smoke.yml) for new paths and prerequisites.
4. Keep local settings, credentials, deployment data and archives out of the change. Review `git diff --cached` before committing.

## Check your change

For documentation, run `python3 scripts/check-links.py` from the repository root. Check any edited section links manually. For registry URLs, also run `python3 scripts/check-external-links.py`.

For stack changes, run `bash scripts/validate.sh` and test the app with disposable data. Describe what you verified, what still needs testing and any migration impact. See [workflow coverage](docs/runtime-testing.md).
