#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <input_file.gpg> <output_file>"
  exit 1
fi

INPUT="$1"
OUTPUT="$2"

gpg --decrypt \
  --quiet \
  --output "$OUTPUT" \
  "$INPUT"

chmod 600 "$OUTPUT"

echo "✔ Decrypted $INPUT → $OUTPUT"

