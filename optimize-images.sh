#!/usr/bin/env bash
set -e

ASSETS="$(dirname "$0")/assets"

echo "=== Oz Beach — Image Optimization ==="
echo ""

# ── Hero: mantieni dimensioni originali (1024px), WebP q85 ──────────────
echo "Hero..."
cwebp -q 85 -m 6 "$ASSETS/hero-bg.jpg" -o "$ASSETS/hero-bg.webp"
echo "  hero-bg.jpg  → hero-bg.webp"

# ── Gallery: resize a 800px, WebP q80 ───────────────────────────────────
echo ""
echo "Gallery..."
for JPG in "$ASSETS/gallery/"*.jpg; do
  BASE=$(basename "$JPG" .jpg)
  # Downscale a 800px sul lato lungo, mantieni aspect ratio
  convert "$JPG" -resize 800x800\> -quality 90 "/tmp/${BASE}_resized.jpg"
  cwebp -q 80 -m 6 "/tmp/${BASE}_resized.jpg" -o "$ASSETS/gallery/${BASE}.webp"
  rm "/tmp/${BASE}_resized.jpg"
  echo "  ${BASE}.jpg → ${BASE}.webp"
done

echo ""
echo "=== Fatto ==="
