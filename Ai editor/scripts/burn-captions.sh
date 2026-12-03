#!/usr/bin/env bash
# Burn subtitles from an .srt or .vtt file into a video.
# Usage: scripts/burn-captions.sh <video> <subtitles.srt|.vtt> [output.mp4]
set -euo pipefail
STUDIO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ $# -lt 2 ]; then
  echo "Usage: scripts/burn-captions.sh <video> <subtitles.srt|.vtt> [output.mp4]" >&2
  exit 2
fi

VIDEO="$1"
SUBS="$2"
NAME="$(basename "${VIDEO%.*}")"
OUTPUT="${3:-$STUDIO/output/$NAME-captioned.mp4}"

# ffmpeg's subtitles filter is picky about spaces and colons in paths, so use a plain temp copy.
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
EXT="${SUBS##*.}"
cp "$SUBS" "$TMP_DIR/subs.$EXT"

STYLE="FontName=DejaVu Sans,FontSize=20,Bold=1,Outline=2,Shadow=0,MarginV=40"
ffmpeg -hide_banner -y -i "$VIDEO" \
  -vf "subtitles=filename=$TMP_DIR/subs.$EXT:force_style='$STYLE'" \
  -c:v libx264 -crf 18 -preset medium -c:a copy "$OUTPUT"
echo "Wrote $OUTPUT"
