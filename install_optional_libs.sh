#!/bin/zsh
# Install all pinned optional macOS arm64 runtime libraries for TensorFold dsv41-metal-serve:
#   - libpdfium.dylib        (chromium/7725, --vision --vision-pdf)
#   - libtfgrammar.dylib     (xgrammar v0.2.8, built via `zig build grammar`)
#   - libturbojpeg.0.dylib   (libjpeg-turbo 3.1.4.1, JPEG --vision)
#   - libwebpdecoder.3.dylib (libwebp 1.6.0, WebP --vision)
set -euo pipefail

DEST="${DEST:-$HOME/.local/lib}"
TF_REPO="${TF_REPO:-}"
XGRAMMAR_DIR="${XGRAMMAR_DIR:-$HOME/github/xgrammar}"
mkdir -p "$DEST"

TMPD="$(mktemp -d)"
trap 'rm -rf "$TMPD"' EXIT

# 1. PDFium chromium/7725 (macOS arm64)
if [ ! -f "$DEST/libpdfium.dylib" ]; then
  echo "Installing PDFium chromium/7725 -> $DEST/libpdfium.dylib"
  curl -fsSL "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium%2F7725/pdfium-mac-arm64.tgz" -o "$TMPD/pdfium.tgz"
  tar -xzf "$TMPD/pdfium.tgz" -C "$TMPD" lib/libpdfium.dylib
  cp -f "$TMPD/lib/libpdfium.dylib" "$DEST/libpdfium.dylib"
  chmod 755 "$DEST/libpdfium.dylib"
fi

# 2. libtfgrammar.dylib (xgrammar v0.2.8)
if [ ! -f "$DEST/libtfgrammar.dylib" ] && [ -n "$TF_REPO" ] && [ -d "$TF_REPO" ]; then
  if [ ! -d "$XGRAMMAR_DIR" ]; then
    git clone --branch v0.2.8 --recurse-submodules https://github.com/mlc-ai/xgrammar "$XGRAMMAR_DIR"
  fi
  echo "Building libtfgrammar.dylib -> $DEST/libtfgrammar.dylib"
  (cd "$TF_REPO" && zig build grammar -Dxgrammar="$XGRAMMAR_DIR" -Doptimize=ReleaseFast)
  cp -f "$TF_REPO/zig-out/native/lib/libtfgrammar.dylib" "$DEST/libtfgrammar.dylib"
  chmod 755 "$DEST/libtfgrammar.dylib"
fi

# 3. libjpeg-turbo 3.1.4.1 & libwebp 1.6.0 (from Homebrew or source if missing)
if [ ! -f "$DEST/libturbojpeg.0.dylib" ] && [ -f "/opt/homebrew/opt/jpeg-turbo/lib/libturbojpeg.0.dylib" ]; then
  cp -f "/opt/homebrew/opt/jpeg-turbo/lib/libturbojpeg.0.dylib" "$DEST/libturbojpeg.0.dylib"
fi
if [ ! -f "$DEST/libwebpdecoder.3.dylib" ] && [ -f "/opt/homebrew/opt/webp/lib/libwebpdecoder.3.dylib" ]; then
  cp -f "/opt/homebrew/opt/webp/lib/libwebpdecoder.3.dylib" "$DEST/libwebpdecoder.3.dylib"
fi

ls -lh "$DEST"
