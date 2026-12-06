# Backups and recovery

Inventory bind mounts and named volumes using docker compose config and docker volume inspect. Store encrypted backups outside this repository, including .env separately. Use application-supported consistent database dumps or stop services before copying persistent data. Preserve UID/GID and permissions. For named volumes use a trusted backup utility or volume snapshot. Verify checksums and restore to an isolated test server. Never run docker compose down -v during normal maintenance. Keep prior image digests with backups; database migrations may prevent downgrade.
