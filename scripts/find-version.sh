#!/usr/bin/env bash
set -euo pipefail

APP_ID="${APP_ID:-6448311069}"

usage() {
  cat <<EOF
Usage:
  $0 <external-version-id>

Example:
  $0 885917524

Environment:
  APP_ID=6448311069
EOF
}

if [[ $# -ne 1 ]]; then
  usage
  exit 1
fi

EXTERNAL_ID="$1"

exec ipatool get-version-metadata \
  -i "$APP_ID" \
  --external-version-id "$EXTERNAL_ID" \
  --verbose
