# WG-Easy v15

Fresh installs only: this replaces the legacy v14-era configuration. Existing installations must first back up and follow https://wg-easy.github.io/wg-easy/v15.0/advanced/migrate/from-14-to-15/ (see upstream migration docs if URL moves). Never overwrite the existing data directory blindly.

Copy .env.example to .env and run docker compose config -q, docker compose pull, docker compose up -d. Requires Linux WireGuard support and Docker IPv6 networking. Check subnet conflicts. Configure a trusted HTTPS reverse proxy to loopback port 51821; do not expose the UI publicly. Complete the setup wizard, setting your actual public VPN hostname and UDP port, strong credentials and DNS. Forward only the VPN UDP port on your router. Verify a client handshake and DNS. Cloudflare's ordinary HTTP proxy cannot proxy WireGuard UDP; use DNS-only for the VPN hostname. Back up ./wireguard securely (contains private keys). Elevated capabilities are required for this stack. No default password is stored. Runtime testing required.

Upstream: https://wg-easy.github.io/wg-easy/
