#!/usr/bin/env bash
# Prove a toggle works with pixel comparison:
#   "on" must differ from "rest", and "off" must match "rest".
# Usage: ./scripts/toggle-test.sh <project-folder> <x,y of the toggle>
# Example: ./scripts/toggle-test.sh myproject 120,60
set -euo pipefail

PROJECT="${1:-myproject}"
POS="${2:-120,60}"
OUT="shots"
mkdir -p "$OUT"

echo "==> Rest"
rive "$PROJECT" --screenshot="$OUT/rest.png"

echo "==> One click (should differ from rest)"
rive "$PROJECT" --screenshot="$OUT/on.png" \
  --pointer=click@"$POS" --advance=20 \
  --compare="$OUT/rest.png"

echo "==> Two clicks (should match rest)"
# The --advance between clicks matters: a value one listener writes
# isn't visible to the next listener until a frame has passed.
rive "$PROJECT" --screenshot="$OUT/off.png" \
  --pointer=click@"$POS" --advance=1 \
  --pointer=click@"$POS" --advance=20 \
  --compare="$OUT/rest.png"

echo "==> Check the pixel counts above: on > 0, off = 0"
