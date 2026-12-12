# Adminer

Lightweight web interface for administering supported SQL databases.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://hub.docker.com/_/adminer) · [Project](https://www.adminer.org/) · [Source](https://github.com/vrana/adminer)

## Before you start

Have a supported database ready. This stack starts only the Adminer web interface. Use a database hostname reachable from the container. Its own `localhost` points back to Adminer. Restrict access to database administrators.

## Start and verify

From `development/adminer`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8084`.

Sign in to a test database with a read-only account. Open a table and confirm the expected rows appear.

## Troubleshooting

If the login page loads but the database connection fails, check the database hostname, port and account permissions. Changing `HOST_PORT` only moves the web interface.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
