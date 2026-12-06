# Installation

Install supported Docker Engine and Compose v2 from official docs. Clone repository, choose one app, copy .env.example to .env, edit image tag, ports and paths. Create bind directories and assign ownership per upstream. Run docker compose config -q, pull, up -d, ps and logs. With Portainer, deploy each stack separately and use explicit host paths instead of relative binds where needed. Provide variables through stack settings. Verify authentication, data persistence, access and restart before production. Portainer compatibility is not runtime tested.
