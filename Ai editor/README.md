# AI Editor studio

A command-line video editing studio: download footage, transcribe it, cut it, caption it,
and add motion graphics written in HTML.

## Folders

| Folder | What goes in it |
| --- | --- |
| `input/` | Raw footage, downloads and audio you want to edit |
| `transcripts/` | Whisper transcripts (`.txt`, `.srt`, `.vtt`, `.json`, `.words.json`) |
| `output/` | Finished clips and renders |
| `motion/` | The HyperFrames project for titles, lower thirds, captions and other motion graphics |
| `scripts/` | Helper scripts for common jobs |

Media in `input/`, `transcripts/` and `output/` is not committed to git, because video files are large.

## Tools

| Tool | Used for |
| --- | --- |
| [Whisper](https://github.com/openai/whisper) | Speech-to-text with word-level timings, for subtitles and captions |
| [yt-dlp](https://github.com/yt-dlp/yt-dlp) | Downloading videos from YouTube, Vimeo and many other sites |
| [HyperFrames](https://hyperframes.heygen.com) | Motion graphics written in HTML/CSS/GSAP and rendered to MP4; also local voiceover (`hyperframes tts`) |
| [auto-editor](https://github.com/WyattBlue/auto-editor) | Cutting out silences and dead air |
| [FFmpeg](https://ffmpeg.org) | Trimming, converting, burning in subtitles, and everything else |

To install them all on another machine, run `scripts/setup.sh` (needs Python, Node.js 22.19+ and FFmpeg).

## Common jobs

Run these from this folder.

```bash
# Download a video into input/ (best quality up to 1080p, as MP4)
scripts/download.sh "https://www.youtube.com/watch?v=VIDEO_ID"

# Transcribe it (model: tiny, base, small, medium, large-v3, turbo; language is optional)
scripts/transcribe.sh "input/My_Video [VIDEO_ID].mp4" small en

# Cut out the silences
scripts/cut-silence.sh "input/My_Video [VIDEO_ID].mp4"

# Cut a clip from 1:15 to 1:45
scripts/trim.sh "input/My_Video [VIDEO_ID].mp4" 00:01:15 00:01:45

# Burn subtitles into the video
scripts/burn-captions.sh "input/My_Video [VIDEO_ID].mp4" "transcripts/My_Video [VIDEO_ID].srt"

# Generate a voiceover
hyperframes tts "Welcome back to the channel." -o input/voiceover.wav
```

Each script writes its result into `output/` unless you give it an output path.

## Motion graphics with HyperFrames

`motion/index.html` is the composition: HTML elements with `data-start` / `data-duration`
timings, animated by a GSAP timeline. It starts as a 4-second "AI Editor" title card.

```bash
cd motion
npx hyperframes check                     # lint and validate before rendering
npx hyperframes snapshot --at 1,3         # PNG frames to look at
npx hyperframes render -o ../output/motion.mp4
```

To build animated captions from a transcript, import its word timings into the project:

```bash
hyperframes transcribe "transcripts/My_Video [VIDEO_ID].words.json" --dir motion
```

That writes `motion/transcript.json`: every word with its start and end time, which the
`/hyperframes` skill uses to time captions word by word. HyperFrames also ships AI-agent skills (`/hyperframes`, `/hyperframes-cli`,
`/hyperframes-registry`, `/media-use`); an AI coding agent working in `motion/` should use
them. See `motion/CLAUDE.md`.

## Limits in the Claude cloud environment

- **Downloads from video sites are blocked there.** Its network allows only listed hosts, and
  YouTube and Vimeo stream video from many changing servers (such as `*.googlevideo.com`), which
  need wildcard rules or full network access set in the environment's settings. YouTube also often
  blocks downloads from cloud servers. `scripts/download.sh` works normally on your own computer.
- **There is no GPU,** so Whisper runs on the CPU: `tiny`, `base` and `small` are practical,
  `medium` and `large-v3` are slow.
- **HyperFrames renders in its slower screenshot mode** with the system Chrome. It works, just
  more slowly than with a GPU.
