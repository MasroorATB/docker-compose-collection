# Stirling PDF

Browser-based PDF tools for merging, splitting, converting and editing documents.

[All apps](../../README.md#applications) · [Compose file](docker-compose.yml) · [Settings](.env.example) · [Upstream guide](https://docs.stirlingpdf.com/) · [Project](https://www.stirlingpdf.com/) · [Source](https://github.com/Stirling-Tools/Stirling-PDF)

## Before you start

Prepare writable `./configs` and `./trainingData`. The latter is mounted over the OCR language data directory. Review authentication, file retention and access controls before processing private documents.

| Host path or volume | Container path | Access |
|---|---|---|
| `./configs` | `/configs` | Read/write |
| `./trainingData` | `/usr/share/tessdata` | Read/write |

## Start and verify

From `productivity/stirling-pdf`, [review the settings and start the stack](../../docs/installation.md#start-the-stack). Default access is `http://127.0.0.1:8082`.

Merge two non-sensitive one-page PDFs. Download the result and confirm that both pages appear in the selected order.

## Troubleshooting

If OCR fails, check the required language files under `./trainingData`. If only large files fail, compare proxy upload limits, memory use and free disk space.

[Read the logs](../../wiki/Troubleshooting.md) · [Back up this stack](../../docs/backups.md) · [Update safely](../../docs/maintenance.md)
