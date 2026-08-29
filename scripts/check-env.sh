#!/usr/bin/env bash
set -euo pipefail

need() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "✗ Missing: $1"
    return 1
  fi
  echo "✓ $1: $(command -v "$1")"
}

echo "== Environment =="

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "✗ This project currently targets macOS."
  exit 1
fi

echo "macOS: $(sw_vers -productVersion)"
echo "Arch:  $(uname -m)"
echo

missing=0
for cmd in brew ipatool idevice_id ideviceinfo ideviceinstaller; do
  need "$cmd" || missing=1
done

if [[ "$missing" -ne 0 ]]; then
  echo
  echo "Install dependencies with:"
  echo "  brew install ipatool libimobiledevice ideviceinstaller"
  exit 1
fi

echo
echo "== ipatool =="
ipatool --version || true

echo
echo "== Connected iPhone =="

if ! idevice_id -l | grep -q .; then
  echo "✗ No trusted iPhone detected."
  echo "Connect the iPhone, unlock it, and tap 'Trust This Computer'."
  exit 1
fi

ideviceinfo | grep -E 'DeviceName|ProductType|ProductVersion|HumanReadableProductVersionString' || true

echo
echo "✓ Environment looks ready."
