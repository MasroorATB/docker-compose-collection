# Runtime verification

The manual GitHub Actions smoke workflow runs each stack separately on an isolated disposable runner. It pulls the configured image, starts the stack, checks the first published TCP listener and container state, then deletes only the disposable test volumes. A passing smoke test does not prove feature correctness, authentication, persistence, TLS, VPN handshakes or compatibility on ARM hosts.

Before production, test each application with real but non-sensitive fixtures, verify upstream supported versions, authentication, restart and backup recovery. Check actual host ports and hardware architecture. WireGuard requires suitable kernel capabilities and IPv6 networking. Docker socket-based stacks require a trusted host. Do not use the CI smoke script on a production machine.

Health checks are image-specific. Prefer upstream image health checks where supplied; use a tested endpoint and executable before adding explicit checks. Generic TCP readiness is not application health.
