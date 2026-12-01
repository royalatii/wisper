#!/usr/bin/env bash
# Cut a clip out of a video, frame-accurate (re-encodes the clip).
# Usage: scripts/trim.sh <video> <start> <end> [output]
#   start/end: seconds (75.5) or timestamps (00:01:15.5)
set -euo pipefail
STUDIO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ $# -lt 3 ]; then
  echo "Usage: scripts/trim.sh <video> <start> <end> [output]" >&2
  exit 2
fi

INPUT="$1"
START="$2"
END="$3"
NAME="$(basename "${INPUT%.*}")"
OUTPUT="${4:-$STUDIO/output/$NAME-clip.mp4}"

ffmpeg -hide_banner -y -ss "$START" -to "$END" -i "$INPUT" \
  -c:v libx264 -crf 18 -preset medium -c:a aac -b:a 192k "$OUTPUT"
echo "Wrote $OUTPUT"
