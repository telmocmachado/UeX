#!/usr/bin/env bash
set -euo pipefail
[[ $EUID -ne 0 ]] || { echo "Run as a normal user."; exit 1; }
if command -v uex >/dev/null; then
    uex --stop
fi
if pgrep -x Xtigervnc >/dev/null; then
    echo "A VNC server is still running. Close it before uninstalling." >&2
    exit 1
fi
sudo rm -f /usr/local/bin/uex /usr/local/lib/uex/start-session /usr/local/share/uex/xstartup /usr/local/share/uex/Create-Shortcut.ps1
sudo rmdir /usr/local/lib/uex /usr/local/share/uex 2>/dev/null || true
echo "UeX removed. Ubuntu packages, user settings and passwords preserved."
echo "Remove Windows shortcuts with uex --remove-shortcut before uninstalling, or manually afterwards."
