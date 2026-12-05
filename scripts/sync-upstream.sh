#!/usr/bin/env bash
# sync-upstream.sh — clone or fast-forward the LATEST upstream repos a track studies.
#
# Why: some tracks read someone else's code (pollen-robotics/microduck, the
# DigiKey course repos). That code keeps moving, so we never copy it into this
# repo. Each such track has:
#     <track>/upstream.list   one "<name> <git-url>" per line (tracked)
#     <track>/upstream/       the clones (git-ignored, never edited)
# and your own work lives next to them in the track folder (tracked).
#
# Usage:
#   scripts/sync-upstream.sh robotics/microduck
#   scripts/sync-upstream.sh robotics/ros2 robotics/reinforcement-learning
#   scripts/sync-upstream.sh --all              # every track with an upstream.list
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ "${1:-}" == "--all" ]]; then
    mapfile -t TRACKS < <(find . -name upstream.list -not -path './build/*' -not -path '*/upstream/*' \
                           -printf '%h\n' | sed 's#^\./##' | sort)
else
    TRACKS=("$@")
fi
[[ ${#TRACKS[@]} -gt 0 ]] || { echo "usage: $0 <track-dir>... | --all" >&2; exit 2; }

for track in "${TRACKS[@]}"; do
    list="$track/upstream.list"
    [[ -f "$list" ]] || { echo "$list: not found" >&2; exit 2; }
    mkdir -p "$track/upstream"
    while read -r name url; do
        [[ -z "$name" || "$name" == \#* ]] && continue
        dir="$track/upstream/$name"
        if [[ ! -d "$dir/.git" ]]; then
            echo "==> $track: cloning $url"
            git clone -q "$url" "$dir"
        else
            echo "==> $track: updating $name"
            # upstream/ must stay pristine: refuse rather than lose edits.
            if [[ -n "$(git -C "$dir" status --porcelain --untracked-files=no)" ]]; then
                echo "    $dir has local changes; move them to your own folder or fork, then rerun." >&2
                exit 1
            fi
            git -C "$dir" fetch -q --prune origin
            git -C "$dir" remote set-head origin --auto >/dev/null
            branch="$(git -C "$dir" symbolic-ref --short refs/remotes/origin/HEAD)"
            branch="${branch#origin/}"
            git -C "$dir" switch -q "$branch"
            git -C "$dir" merge --ff-only -q "origin/$branch"
        fi
        echo "    $name @ $(git -C "$dir" log -1 --format='%h %cs %s')"
    done < "$list"
done
