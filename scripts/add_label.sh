#!/usr/bin/env bash
# Pasang logo krem transparan moveveyraa di kanan bawah.
# Pakai: add_label.sh <master.mp4> <final.mp4> [logo.png]
set -euo pipefail
MASTER="$1"; OUT="$2"; LOGO="${3:-assets/moveveyraa-logo-krem-transparan.png}"
ffmpeg -y -i "$MASTER" -i "$LOGO" -filter_complex "[1:v]scale=220:-1[logo];[0:v][logo]overlay=W-w-24:H-h-24[v]" -map "[v]" -map 0:a -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a copy -movflags +faststart "$OUT"
