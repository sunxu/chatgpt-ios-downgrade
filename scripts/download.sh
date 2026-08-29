#!/usr/bin/env bash
set -euo pipefail

APP_ID="${APP_ID:-6448311069}"
VERSION="${VERSION:-1.2026.139}"
EXTERNAL_ID="${EXTERNAL_ID:-885917524}"
OUT_DIR="${OUT_DIR:-$HOME/Downloads/ChatGPT-$VERSION}"

mkdir -p "$OUT_DIR"
cd "$OUT_DIR"

echo "App Store ID:       $APP_ID"
echo "Target version:     $VERSION"
echo "External Version ID:$EXTERNAL_ID"
echo "Output directory:   $OUT_DIR"
echo

ipatool download \
  -i "$APP_ID" \
  --external-version-id "$EXTERNAL_ID"

echo
echo "Downloaded files:"
ls -lh "$OUT_DIR"
