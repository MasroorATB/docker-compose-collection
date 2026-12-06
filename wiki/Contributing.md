# Contributing and conventions

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

For a new stack, create its own directory with docker-compose.yml, .env.example and README.md. Document official upstream project and image references, actual developer container ports, unique host port/protocol assignments, storage, privileges, authentication and first-run steps. Use safe loopback defaults and do not add real credentials.

Update the root catalog, docs/catalog.json, docs/ports.json, docs/ports.md and the wiki application directory together. Extend the smoke-test matrix if applicable. Preserve existing host port allocations unless a migration is explicitly needed.

Run bash scripts/validate.sh and test the application in a disposable environment. Review security and backup implications. Submit a focused change and record known limitations. See [contribution guide](../CONTRIBUTING.md).
