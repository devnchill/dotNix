#!/usr/bin/env bash
set -euo pipefail

stop_stream() {
  exec 3<&-
  kill "$stream_pid" 2>/dev/null || true
  wait "$stream_pid" || true
}

mkdir -p "$HOME/Pictures/Screenshots"

case "${1:-region}" in
  region)
    pgrep -x slurp >/dev/null && exit 0
    geometry="$(slurp)" || exit 0
    [ -n "$geometry" ] || exit 0
    grim -t ppm -g "$geometry" - | satty --filename -
    ;;
  screen)
    output="$(niri msg --json focused-output | jq -r '.name // empty')"
    args=()
    if [ -n "$output" ]; then
      args=(-o "$output")
    fi
    grim -t ppm "${args[@]}" - | satty --filename -
    ;;
  window)
    niri msg --json focused-window | jq -e '. != null' >/dev/null || exit 0
    exec 3< <(timeout 5 niri msg --json event-stream)
    stream_pid=$!
    trap stop_stream EXIT
    # Wait for the initial state so we cannot miss the capture event.
    IFS= read -r _ <&3
    niri msg action screenshot-window --write-to-disk=false
    grep -Fm1 '"ScreenshotCaptured"' <&3 >/dev/null
    stop_stream
    trap - EXIT
    wl-paste --type image/png | satty --filename -
    ;;
  *)
    echo "Usage: $0 [region|screen|window]" >&2
    exit 1
    ;;
esac
