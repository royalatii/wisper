# AI Editor studio

This folder is a video editing studio. Read `README.md` for the folder layout, tools and scripts.

- Put source media in `input/`, transcripts in `transcripts/`, finished files in `output/`.
  None of these are committed to git.
- Prefer the scripts in `scripts/` for downloading, transcribing, trimming, cutting silence
  and burning captions; use FFmpeg directly for anything they don't cover.
- Motion graphics live in `motion/`, a HyperFrames project. Before writing or changing a
  composition there, follow `motion/CLAUDE.md` and load the `/hyperframes` skill.
- For HyperFrames captions, run `scripts/transcribe.sh` and then import the `.words.json`
  file with `hyperframes transcribe <file> --dir motion`. HyperFrames cannot read Whisper's
  own `.json` layout directly.
- Run `npx hyperframes check` in `motion/` before rendering, and look at the frames
  (`npx hyperframes snapshot`) before telling the person a render is done.
