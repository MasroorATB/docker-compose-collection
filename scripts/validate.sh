#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/check-ports.py --examples
python3 scripts/check-links.py
