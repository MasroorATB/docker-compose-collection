# IT-Tools

Collection of browser utilities for encoding, formatting, hashing and other technical tasks.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://github.com/CorentinTh/it-tools) · [Project](https://it-tools.tech/)

## Before you start

No storage directory, database or initial account is configured. Keep access private and use sample values when evaluating tools.

## Start and verify

From `productivity/it-tools`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8083`.

Open the JSON formatter and enter `{"item":"sample","count":2}`. Check that the output is formatted and both values are unchanged.

## Troubleshooting

If the page is unreachable, check the published host port. If assets fail behind a proxy, try the direct loopback address first and compare the proxy path.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
