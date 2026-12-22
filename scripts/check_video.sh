#!/usr/bin/env bash
# Cek format video episode: durasi, resolusi, fps, codec.
set -euo pipefail
ffprobe -v error -show_entries format=duration,size:stream=codec_type,codec_name,width,height,avg_frame_rate -of default=noprint_wrappers=1 "$1"
