#!/usr/bin/env bash
set -euo pipefail

# Mirror a static website into ./mirror using wget.
# Usage: ./mirror.sh [URL]

URL="${1:-https://static.mrcyjanek.net/}"

cd "$(dirname "$0")"

echo "[mirror] Clearing prior artifacts..."
rm -rf mirror
mkdir -p mirror

# Clean common wget artifacts in repo root
rm -f wget-log wget-log.* .wget-hsts 2>/dev/null || true

echo "[mirror] Starting wget mirror of $URL"
wget \
  --mirror \
  --convert-links \
  --page-requisites \
  --adjust-extension \
  --no-host-directories \
  --directory-prefix=mirror \
  "$URL"

echo "[mirror] Done. Output in ./mirror"

