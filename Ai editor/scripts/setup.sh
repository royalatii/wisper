#!/usr/bin/env bash
# Install the studio's tools on a fresh Linux or macOS machine.
# Needs Python 3.9+, Node.js 22.19+, ffmpeg and git already installed.
set -euo pipefail

# Whisper: speech-to-text. Installs PyTorch too (a large download).
pip install -U openai-whisper

# yt-dlp: video downloads, with browser impersonation for sites that need it.
pip install -U "yt-dlp[default,curl-cffi]"

# auto-editor: silence removal. Kokoro: local voiceover for `hyperframes tts`.
pip install -U auto-editor kokoro-onnx soundfile

# HyperFrames: HTML motion graphics rendered to MP4, plus its AI-agent skills.
npm install -g hyperframes@0.10.6
hyperframes skills update < /dev/null

hyperframes doctor || true
