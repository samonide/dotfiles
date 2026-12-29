#!/usr/bin/env bash
# Ensure the Caelestia bar is visible at login.
#
# With bar.persistent=false the bar's visibility is driven by Caelestia's
# "bar" drawer (screenState.bar), which is not persisted across shell restarts.
# Without this, the bar would start hidden on every login.
#
# Waits for the shell IPC to come up, then shows the bar if it is hidden.
# Idempotent: does nothing if the bar is already visible.

for _ in $(seq 1 30); do
    state=$(caelestia shell ipc drawers isOpen bar 2>/dev/null)

    case "$state" in
        1) exit 0 ;;  # already visible
        0) caelestia shell ipc drawers toggle bar >/dev/null 2>&1 && exit 0 ;;
    esac

    sleep 1
done

exit 1
