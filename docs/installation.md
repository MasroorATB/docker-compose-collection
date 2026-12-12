# Install a stack

Install Git, [Docker Engine](https://docs.docker.com/engine/install/) and Docker Compose v2. The examples use Bash on the Docker host. Repository checks also need Python 3. Check that Docker can reach the correct daemon and that you have space for the image and data.

```bash
docker context show
docker version
docker compose version
df -h
```

## Choose a folder

For a new checkout, the following example selects IT-Tools. If you already cloned the repository, start at its root and change into the [app folder](../README.md#applications) you want.

```bash
git clone https://github.com/MasroorATB/docker-compose-collection.git &&
cd docker-compose-collection/productivity/it-tools
```

Read that folder’s README before continuing. Prepare the listed files and [storage permissions](../wiki/Storage.md). In particular, [Redis](../development/redis/README.md) needs a password file, [Calibre-Web](../media/calibre-web/README.md) needs a library and [WG-Easy](../networking/wg-easy/README.md) needs Linux networking support.

## Start the stack

Work inside the chosen app folder. Create a private settings file if one does not already exist.

```bash
if [ ! -e .env ] && [ ! -L .env ]; then
  (umask 077 && cp .env.example .env)
fi
```

Open `.env` in an editor. Review `IMAGE`, [port settings](ports.md) and the app-specific values. Only variables used by the Compose file take effect. Shell exports such as `IMAGE` and `HOST_PORT` can override local settings. Keep management access on loopback. For example, [Homepage](../productivity/homepage/README.md) expects `localhost:3006` in the browser unless you change its allowed hosts.

```bash
docker compose config -q &&
docker compose pull &&
docker compose up -d &&
docker compose ps -a
```

Expect the service to stay running with the intended host port. Complete the app README’s first test. If it exits, [inspect logs](../wiki/Troubleshooting.md). On another computer, use [SSH forwarding](../wiki/Remote-Access.md).

## Stop or change settings

| Goal | Command in the app folder |
|---|---|
| Stop the service without removing its containers | `docker compose stop` |
| Start stopped containers | `docker compose start` |
| Apply edits to `.env` or Compose | `docker compose config -q && docker compose up -d` |
| Remove the project’s containers and default network | `docker compose down` |

Named volumes survive a normal `down`. The `-v` flag can delete their contents. [Back up first](backups.md). For a web-based deployment, see [Portainer](../wiki/Deployment.md).
