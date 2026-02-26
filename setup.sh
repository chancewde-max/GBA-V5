#!/bin/bash
# GBA Vault — One-time setup to download engine files from gbajs2
# Run this in the root of your project folder, then upload js/ to GitHub

echo "=== GBA Vault Engine Setup ==="
echo ""

mkdir -p js/video

BASE="https://raw.githubusercontent.com/andychase/gbajs2/master/js"

# Complete correct file list from gbajs2/index.html + video/worker.js
FILES=(
  "util.js"
  "core.js"
  "arm.js"
  "thumb.js"
  "mmu.js"
  "io.js"
  "audio.js"
  "video.js"
  "video/proxy.js"
  "video/software.js"
  "video/worker.js"
  "irq.js"
  "keypad.js"
  "sio.js"
  "savedata.js"
  "gpio.js"
  "gba.js"
)

FAILED=0
for f in "${FILES[@]}"; do
  printf "  %-22s" "$f"
  if curl -sf --max-time 20 -o "js/$f" "$BASE/$f"; then
    SIZE=$(wc -c < "js/$f")
    echo "✓  ($SIZE bytes)"
  else
    echo "✗  FAILED"
    FAILED=$((FAILED+1))
  fi
done

echo ""
if [ $FAILED -eq 0 ]; then
  echo "✓ All 17 files downloaded successfully!"
  echo ""
  echo "Now upload to GitHub:"
  echo "  js/util.js, js/core.js, js/arm.js, js/thumb.js,"
  echo "  js/mmu.js, js/io.js, js/audio.js, js/video.js,"
  echo "  js/video/proxy.js, js/video/software.js, js/video/worker.js,"
  echo "  js/irq.js, js/keypad.js, js/sio.js, js/savedata.js,"
  echo "  js/gpio.js, js/gba.js"
else
  echo "✗ $FAILED file(s) failed. Check your internet and retry."
  exit 1
fi
