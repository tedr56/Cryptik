#!/usr/bin/env bash
set -euo pipefail

# Usage check
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <input_file> <output_file.gpg>"
  exit 1
fi

INPUT="$1"
OUTPUT="$2"

# GPG Key ID (public, non sensible)
RECIPIENT="35B51D9DFBA7FAC5"

# Sanity checks
if [ ! -f "$INPUT" ]; then
  echo "❌ Input file does not exist: $INPUT"
  exit 1
fi

if [[ "$OUTPUT" != *.gpg ]]; then
  echo "❌ Output file must end with .gpg"
  exit 1
fi

# Encrypt
gpg --encrypt \
  --recipient "$RECIPIENT" \
  --trust-model always \
  --output "$OUTPUT" \
  "$INPUT"

echo "✔ Encrypted $INPUT → $OUTPUT"
