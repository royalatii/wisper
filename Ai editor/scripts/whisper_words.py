#!/usr/bin/env python3
"""Convert an OpenAI Whisper JSON transcript into a flat word list.

Whisper (run with --word_timestamps True) writes segments[].words[]. HyperFrames
imports a normalized list of {"text", "start", "end"} entries, which this writes.

Usage: whisper_words.py <whisper.json> [output.words.json]
"""
import json
import sys
from pathlib import Path


def main() -> int:
    if len(sys.argv) not in (2, 3):
        print(__doc__.strip(), file=sys.stderr)
        return 2

    src = Path(sys.argv[1])
    if len(sys.argv) == 3:
        dst = Path(sys.argv[2])
    else:
        dst = src.with_suffix(".words.json")

    data = json.loads(src.read_text(encoding="utf-8"))
    words = []
    for segment in data.get("segments", []):
        for word in segment.get("words") or []:
            text = word.get("word", "").strip()
            if text:
                words.append(
                    {
                        "text": text,
                        "start": round(float(word["start"]), 3),
                        "end": round(float(word["end"]), 3),
                    }
                )

    if not words:
        print(
            f"No word timings in {src}. Run Whisper with --word_timestamps True.",
            file=sys.stderr,
        )
        return 1

    dst.write_text(json.dumps(words, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    print(f"Wrote {len(words)} words to {dst}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
