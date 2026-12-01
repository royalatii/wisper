#!/usr/bin/env bash
# Transcribe audio or video with OpenAI Whisper, with word-level timings.
# Writes transcripts/<name>.{txt,srt,vtt,json,tsv} plus <name>.words.json for HyperFrames captions.
# Usage: scripts/transcribe.sh <media file> [model] [language]
#   model:    tiny, base, small (default), medium, large-v3, turbo. Bigger is more accurate but slower.
#   language: e.g. en, es, fr. Leave it out to let Whisper detect the language.
set -euo pipefail
STUDIO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ $# -lt 1 ]; then
  echo "Usage: scripts/transcribe.sh <media file> [model] [language]" >&2
  exit 2
fi

INPUT="$1"
MODEL="${2:-small}"
LANGUAGE="${3:-}"
OUT="$STUDIO/transcripts"

args=(--model "$MODEL" --word_timestamps True --output_format all --output_dir "$OUT")
if [ -n "$LANGUAGE" ]; then
  args+=(--language "$LANGUAGE")
fi
# Half precision only works on a GPU.
if ! python3 -c "import torch, sys; sys.exit(0 if torch.cuda.is_available() else 1)" 2>/dev/null; then
  args+=(--fp16 False)
fi

whisper "$INPUT" "${args[@]}"

NAME="$(basename "${INPUT%.*}")"
python3 "$STUDIO/scripts/whisper_words.py" "$OUT/$NAME.json"
echo "Transcripts are in $OUT/$NAME.*"
