#!/usr/bin/env bash
set -euo pipefail

VERSION="${VERSION:-1.2026.139}"
IPA="${1:-$HOME/Downloads/ChatGPT-$VERSION/6448311069_$VERSION.ipa}"

if [[ ! -f "$IPA" ]]; then
  echo "✗ IPA not found:"
  echo "  $IPA"
  echo
  echo "Usage:"
  echo "  $0 /path/to/file.ipa"
  exit 1
fi

if ! idevice_id -l | grep -q .; then
  echo "✗ No trusted iPhone detected."
  echo "Connect, unlock, and trust the iPhone first."
  exit 1
fi

echo "Device:"
ideviceinfo | grep -E 'DeviceName|ProductType|ProductVersion' || true
echo

echo "IPA:"
echo "  $IPA"
echo

echo "IMPORTANT:"
echo "  If a newer ChatGPT build is currently installed, consider Offloading it first:"
echo "  Settings -> General -> iPhone Storage -> ChatGPT -> Offload App"
echo
read -r -p "Continue installation? [y/N] " answer
case "$answer" in
  y|Y|yes|YES) ;;
  *) echo "Cancelled."; exit 0 ;;
esac

ideviceinstaller install "$IPA"
