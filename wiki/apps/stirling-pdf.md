# 📄 Stirling PDF

[Wiki home](../README.md) · [Application directory](../Applications.md) · [Troubleshooting](../Troubleshooting.md)

Browser-based PDF tools for merging, splitting, converting and editing documents.

**Category:** Productivity  
**Official project:** [Website](https://www.stirlingpdf.com/) · [Source code](https://github.com/Stirling-Tools/Stirling-PDF)  
**Repository stack:** [Installation README](../../productivity/stirling-pdf/README.md) · [Compose file](../../productivity/stirling-pdf/docker-compose.yml) · [Environment example](../../productivity/stirling-pdf/.env.example)

## Published ports

| Host port | Upstream container port | Protocol | Purpose |
|---:|---:|---|---|
| 8082 | 8080 | TCP | primary |

## Before deployment

Prepare ./configs and ./trainingData; review upstream authentication and data handling before exposing.

Review the upstream documentation, image version, storage ownership and network exposure. Management interfaces are loopback-bound by default.

## Deploy

From the repository root:
```sh
cd productivity/stirling-pdf
# Create .env from .env.example if needed, then review the settings.
docker compose config -q
docker compose pull
docker compose up -d
docker compose ps
```

Complete application-specific prerequisites in the linked installation README before running these commands.

## First-run acceptance test

Merge or split a non-sensitive sample PDF.

## Troubleshooting

Check memory, file size, language data and permissions.

## Maintenance

Review release notes before updating. Back up persistent storage and secrets consistently, record the tested image version, and verify restoration in isolation. See [backup and recovery](../Backup-Recovery.md) and [updates](../Updates.md).

This page is guidance, not a record of a completed runtime test.
