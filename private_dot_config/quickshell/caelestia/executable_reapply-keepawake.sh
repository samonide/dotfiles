#!/usr/bin/env bash
# Re-apply the keep-awake patch to IdleMonitors.qml after a Caelestia shell update.
set -euo pipefail

SRC=/etc/xdg/quickshell/caelestia/daemons/IdleMonitors.qml
DST="$HOME/.config/quickshell/caelestia/daemons/IdleMonitors.qml"

python3 - "$SRC" "$DST" <<'PY'
import pathlib, sys
src = pathlib.Path(sys.argv[1]).read_text()
dst = pathlib.Path(sys.argv[2])

if 'import Caelestia.State' not in src:
    src = src.replace('import Caelestia.Services', 'import Caelestia.Services\nimport Caelestia.State', 1)

guard = '''        // Keep awake wins over every idle action. Caelestia's Wayland idle
        // inhibitor alone is not honoured reliably, so gate the monitors
        // themselves on the same runtime state the toggle controls.
        if (RuntimeState.inhibitIdle)
            return false;
'''
src = src.replace('    readonly property bool enabled: {\n',
                  '    readonly property bool enabled: {\n' + guard, 1)

per_guard = '                if (RuntimeState.inhibitIdle)\n                    return false;\n'
src = src.replace('            enabled: {\n',
                  '            enabled: {\n' + per_guard, 1)

dst.write_text(src)
PY

echo "Patched $DST"
echo "Restart shell: qs -c caelestia kill; sleep 1; caelestia shell -d; caelestia shell idleInhibitor enable"
