#!/usr/bin/env bash
# fetch-videos.sh — download a track's course videos for OFFLINE, PERSONAL viewing.
#
# The files go to <track>/videos/, which is git-ignored: they stay on this PC
# and are never committed or pushed (the repo is public, the videos are not
# ours to redistribute, and GitHub rejects files over 100 MB anyway).
#
#   <track>/videos.list   playlist or video URLs, one per line (tracked)
#   <track>/videos/       NN-<title>.mp4 (ignored; ASCII names so docs can link them)
#
# Usage:
#   scripts/fetch-videos.sh robotics/ros2
#   scripts/fetch-videos.sh --all
#   MAX_HEIGHT=1080 scripts/fetch-videos.sh robotics/reinforcement-learning
#
# Needs yt-dlp (pipx install yt-dlp) and ffmpeg (sudo apt install ffmpeg).
# Rerunning is safe: videos already downloaded are skipped (archive file).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
YTDLP="${YTDLP:-yt-dlp}"
MAX_HEIGHT="${MAX_HEIGHT:-720}"
command -v "$YTDLP" >/dev/null || { echo "yt-dlp not found: pipx install yt-dlp (or set YTDLP=/path/to/yt-dlp)" >&2; exit 2; }

if [[ "${1:-}" == "--all" ]]; then
    mapfile -t TRACKS < <(find . -name videos.list -not -path './build/*' -not -path '*/upstream/*' \
                           -printf '%h\n' | sed 's#^\./##' | sort)
else
    TRACKS=("$@")
fi
[[ ${#TRACKS[@]} -gt 0 ]] || { echo "usage: $0 <track-dir>... | --all" >&2; exit 2; }

for track in "${TRACKS[@]}"; do
    list="$track/videos.list"
    [[ -f "$list" ]] || { echo "$list: not found" >&2; exit 2; }
    mkdir -p "$track/videos"
    grep -vE '^\s*(#|$)' "$list" | while read -r url; do
        echo "==> $track: $url"
        "$YTDLP" \
            -f "bv*[height<=${MAX_HEIGHT}][ext=mp4]+ba[ext=m4a]/b[height<=${MAX_HEIGHT}]/b" \
            --merge-output-format mp4 \
            --download-archive "$track/videos/.archive" \
            --embed-metadata --write-subs --write-auto-subs --sub-langs en --convert-subs srt \
            --no-overwrites --ignore-errors \
            --restrict-filenames \
            -o "$track/videos/%(playlist_index)02d-%(title)s.%(ext)s" \
            "$url"
    done
done
