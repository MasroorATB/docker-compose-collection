# FAQ

[Wiki home](README.md) · [Applications](Applications.md) · [Troubleshooting](Troubleshooting.md)

**Can I run all 20 together?** Default host port/protocol assignments are unique, but capacity, other host services, image compatibility and runtime behavior still need verification.

**Why can't I open a service from another computer?** Management ports bind to loopback by default. Use SSH forwarding, a trusted proxy or intentionally configured private access.

**Can I change a host port?** Yes, edit the appropriate environment variable when supported. Keep the container port unchanged unless upstream requires otherwise. Re-run collision checks. Some secondary mappings are fixed in Compose and require a deliberate edit.

**Can I use Portainer?** The templates are intended to support independent stacks; relative paths, variables and prerequisites must be adapted to your host.

**Will an update delete data?** Persistent mounts generally survive recreation, but migrations and incorrect paths can cause loss. Back up first.

**Can I expose everything through Cloudflare?** No. HTTP applications and WireGuard UDP have different requirements. See [Remote access](Remote-Access.md).

**Are the templates production certified?** No. Review the [audit status](../docs/audit.md) and actual test results.

**Why are some images tagged latest?** Verified immutable pins are still outstanding. Set a tested image digest locally.

**Can I use the same .env for every app?** No. Each stack has its own defaults and configuration. Generic environment names can collide if exported globally.
