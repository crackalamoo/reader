#!/bin/sh
# Downloads KaTeX into static/katex/ (not checked in; embedded into the binary
# at build time) for rendering $...$ / $$...$$ math in chat messages. Run once
# before `go run .` / `go build`. Without it the chat shows math as plain text.
#
# Keeps katex.min.js, katex.min.css and the woff2 fonts (every browser that
# runs the app supports woff2, so the woff/ttf fallbacks are dropped).
set -eu

VERSION=0.19.1
cd "$(dirname "$0")/.."
DEST=static/katex
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

curl -fsSL -o "$TMP/katex.tar.gz" \
  "https://github.com/KaTeX/KaTeX/releases/download/v$VERSION/katex.tar.gz"
# The release archive has no license file; take it from the tagged source.
curl -fsSL -o "$TMP/LICENSE" \
  "https://raw.githubusercontent.com/KaTeX/KaTeX/v$VERSION/LICENSE"
tar xzf "$TMP/katex.tar.gz" -C "$TMP"

rm -rf "$DEST"
mkdir -p "$DEST/fonts"
cp "$TMP/LICENSE" "$TMP/katex/katex.min.js" "$TMP/katex/katex.min.css" "$DEST/"
cp "$TMP"/katex/fonts/*.woff2 "$DEST/fonts/"

echo "KaTeX $VERSION installed in $DEST"
