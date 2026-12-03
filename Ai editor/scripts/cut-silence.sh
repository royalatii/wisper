#!/usr/bin/env bash
# Remove silent stretches (pauses, dead air) from a video or audio file with auto-editor.
# Usage: scripts/cut-silence.sh <media file> [margin] [output]
#   margin: padding kept around speech, default 0.2s. Raise it if cuts feel abrupt.
set -euo pipefail
STUDIO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ $# -lt 1 ]; then
  echo "Usage: scripts/cut-silence.sh <media file> [margin] [output]" >&2
  exit 2
fi

INPUT="$1"
MARGIN="${2:-0.2s}"
NAME="$(basename "${INPUT%.*}")"
EXT="${INPUT##*.}"
OUTPUT="${3:-$STUDIO/output/$NAME-cut.$EXT}"

auto-editor "$INPUT" --margin "$MARGIN" --no-open -o "$OUTPUT"
echo "Wrote $OUTPUT"
