#!/usr/bin/env bash
set -euo pipefail
[[ $EUID -ne 0 ]] || { echo "Run as your normal user, not root."; exit 1; }
grep -qi microsoft /proc/sys/kernel/osrelease || { echo "WSL2 required."; exit 1; }
. /etc/os-release
case "${ID:-}" in
    ubuntu) ;;
    linuxmint)
        [[ " ${ID_LIKE:-} " == *" ubuntu "* ]] || { echo "Only Ubuntu-based Linux Mint is supported in this experiment."; exit 1; }
        echo "Experimental Linux Mint support: ${PRETTY_NAME:-Linux Mint}"
        ;;
    *) echo "Ubuntu or Ubuntu-based Linux Mint required."; exit 1 ;;
esac
src=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
for file in bin/uex lib/start-session config/xstartup windows/Create-Shortcut.ps1; do
    [[ -f "$src/$file" ]] || { echo "Missing $file"; exit 1; }
done
sudo apt-get update
sudo apt-get install --no-install-recommends xfce4 xfce4-terminal mousepad ristretto xfce4-taskmanager xfce4-screenshooter thunar-archive-plugin file-roller xfce4-whiskermenu-plugin tigervnc-standalone-server tigervnc-tools tigervnc-viewer dbus-x11 x11-utils xauth util-linux iproute2 pulseaudio-utils
sudo install -d -m 755 /usr/local/lib/uex /usr/local/share/uex
sudo install -m 755 "$src/lib/start-session" /usr/local/lib/uex/start-session
sudo install -m 755 "$src/config/xstartup" /usr/local/share/uex/xstartup
sudo install -m 644 "$src/windows/Create-Shortcut.ps1" /usr/local/share/uex/Create-Shortcut.ps1
sudo install -m 755 "$src/bin/uex" /usr/local/bin/uex
echo "Installed experimental UeX. Run uex --doctor before starting."
