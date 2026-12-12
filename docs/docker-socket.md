# Docker socket access

[Portainer](../management/portainer/README.md) manages Docker resources. [Dozzle](../management/dozzle/README.md) reads logs and metadata. Both mount `/var/run/docker.sock` and can communicate with the Docker daemon.

Dozzle’s `:ro` flag applies to the filesystem mount. It does not filter API requests sent through the socket. Treat both applications as privileged.

- Allow only trusted administrators through [private access](../wiki/Remote-Access.md). Check that an unauthenticated client cannot read logs or manage containers.
- If you only need occasional logs, run `docker compose logs --tail=100` inside the affected stack. No extra service needs socket access.
- Never publish an unauthenticated Docker API or grant everyone socket access to resolve a permissions error. If you use a socket proxy, restrict its endpoints and network and test its permissions.

[Docker Engine security](https://docs.docker.com/engine/security/) · [Deployment checklist](security.md)
