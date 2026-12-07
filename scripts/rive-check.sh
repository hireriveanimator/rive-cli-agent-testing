#!/usr/bin/env bash
# Verify, test and screenshot a Rive CLI project.
# Usage: ./scripts/rive-check.sh <project-folder>
# More: https://dev.to/hireriveanimator/rive-cli-with-claude-code-and-cursor-build-test-and-ship-rive-animations-from-the-terminal-9hn
set -euo pipefail

PROJECT="${1:-myproject}"
OUT="shots"
mkdir -p "$OUT"   # the screenshot folder must exist before capturing

echo "==> Verifying build (writes nothing)"
rive "$PROJECT" --verify --format=json

echo "==> Running Luau tests"
rive "$PROJECT" --test --format=json

echo "==> Capturing screenshots"
# Advance 1s so the state machine has run; without --advance you get the rest pose.
rive "$PROJECT" --screenshot="$OUT/default.png" --advance=1s

# Same file at two sizes: does the layout really reflow?
rive "$PROJECT" --screenshot="$OUT/wide.png" --viewport=900x600 --advance=1s
rive "$PROJECT" --screenshot="$OUT/mobile.png" --viewport=390x844 --advance=1s

echo "==> Done. Screenshots are in ./$OUT"
