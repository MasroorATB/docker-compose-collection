# Getting started

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

## Before installing

Use a supported Linux host with Docker Engine and Docker Compose v2. Docker Desktop may suit development, but kernel networking, GPU access and bind mounts differ on macOS/Windows. Check upstream image support for your CPU architecture, disk capacity and memory; there is no single minimum for every stack.

```sh
docker version
docker compose version
df -h
docker info
```

Install Docker using [official installation instructions](https://docs.docker.com/engine/install/). Treat membership in the docker group as root-equivalent. Keep host OS and Docker patched.

## Deploy your first service

Clone the repository using authenticated Git if required, then:
```sh
cd docker-compose-collection
cd productivity/it-tools
cp .env.example .env
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Visit http://127.0.0.1:8083 on the Docker host. From another machine, use SSH port forwarding as explained in [Remote access](Remote-Access.md). For other apps, review their own setup guide first; Redis requires a password file and several applications require persistent storage permissions.

## Checklist

- Review IMAGE and host port settings; pin tested versions before production.
- Check available ports with the [networking guide](Networking.md).
- Prepare directories and authentication before publishing anything.
- Confirm application access, restart behavior and data persistence.
- Make an encrypted backup and test recovery.

Next: [Deployment](Deployment.md).
