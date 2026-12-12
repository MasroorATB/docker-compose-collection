# Gitea

Self-hosted Git repository platform with issues and pull requests.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://docs.gitea.com/installation/install-with-docker) · [Project](https://about.gitea.com/) · [Source](https://github.com/go-gitea/gitea)

## Before you start

Prepare writable `./data`. Decide on the URL people will use to clone repositories and choose a database in the setup wizard. If you use an external database, include it in your backup plan.

| Host path or volume | Container path | Access |
|---|---|---|
| `./data` | `/data` | Read/write |

## Start and verify

From `development/gitea`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:3005`.

Set the application URL, create an administrator and push a small commit to a test repository. Clone it into a fresh folder using the HTTP or HTTPS URL Gitea displays.

## Troubleshooting

If clone links show the wrong hostname or port, review the application URL and proxy headers. The template publishes no SSH port.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
