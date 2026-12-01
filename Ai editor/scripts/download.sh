#!/usr/bin/env bash
# Download a video into input/ with yt-dlp, using the settings in yt-dlp.conf.
# Usage: scripts/download.sh <url> [extra yt-dlp options]
set -euo pipefail
STUDIO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ $# -lt 1 ]; then
  echo "Usage: scripts/download.sh <url> [extra yt-dlp options]" >&2
  exit 2
fi

exec yt-dlp --config-locations "$STUDIO/yt-dlp.conf" -P "$STUDIO/input" "$@"
