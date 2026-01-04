#!/usr/bin/env bash
# optimize-header.sh
# Usage: ./optimize-header.sh /path/to/original.jpg
# Copies, resizes to max width 1600, saves as images/header.jpg and images/header.webp (if cwebp available)

set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 /path/to/original.jpg"
  exit 1
fi

SRC="$1"
DST_DIR="$(dirname "$0")/../images"
DST_JPG="$DST_DIR/header.jpg"
DST_WEBP="$DST_DIR/header.webp"

mkdir -p "$DST_DIR"

if [ ! -f "$SRC" ]; then
  echo "Source file not found: $SRC"
  exit 1
fi

# Resize with sips (macOS)
if command -v sips >/dev/null 2>&1; then
  echo "Resizing to max width 1600px and saving to $DST_JPG"
  sips -Z 1600 "$SRC" --out "$DST_JPG"
else
  # fallback to copying original if sips not available
  echo "sips not found, copying source to $DST_JPG"
  cp "$SRC" "$DST_JPG"
fi

# Create webp if cwebp available
if command -v cwebp >/dev/null 2>&1; then
  echo "Creating webp $DST_WEBP"
  cwebp -q 80 "$DST_JPG" -o "$DST_WEBP"
else
  echo "cwebp not found; skipping webp generation (install with: brew install webp)"
fi

echo "Done. Files in: $DST_DIR"
