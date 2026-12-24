#!/bin/sh
# Starts USDX together with the queue bridge, one copy at a time.
root=$(dirname "$(readlink -f "$0")")
say() {
  echo "$1" >&2
  notify-send 'Lisia Nora USDX' "$1" 2>/dev/null
}

# The game and the bridge inherit the lock, so it lasts as long as either runs.
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/lisia-nora-usdx.lock"
flock -n 9 || { say 'Lisia Nora USDX is already running.'; exit 2; }

"$root/usdx-bridge" "$@"
code=$?
[ "$code" -eq 0 ] || say 'Could not start or finish USDX. Check bridge.log and bridge.json beside usdx-bridge (or in the --config directory).'
exit "$code"
