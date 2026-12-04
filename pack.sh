#!/usr/bin/env bash
# Pack only the files the static site needs, with index.html at the zip root
# (Cloudflare Pages direct upload). Extra repo files (.git, logos, README) stay out.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="${OUT_DIR:-$ROOT/dist}"
ZIP="${ZIP:-$OUT_DIR/criativo-work.zip}"
STAGING="$OUT_DIR/.staging"

rm -rf "$STAGING"
mkdir -p "$STAGING"
cp "$ROOT/index.html" "$STAGING/index.html"

mapfile -t ASSETS < <(grep -oE 'assets/[^[:space:]"'\''()]+' "$ROOT/index.html" | sort -u)
if ((${#ASSETS[@]})); then
  for rel in "${ASSETS[@]}"; do
    src="$ROOT/$rel"
    if [[ ! -f "$src" ]]; then
      echo "missing asset referenced in index.html: $rel" >&2
      exit 1
    fi
    mkdir -p "$STAGING/$(dirname "$rel")"
    cp "$src" "$STAGING/$rel"
  done
fi

rm -f "$ZIP"
(cd "$STAGING" && zip -X -r "$ZIP" .)
rm -rf "$STAGING"

echo "Packed $ZIP"
unzip -l "$ZIP"
