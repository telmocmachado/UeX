#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for file in install.sh uninstall.sh bin/uex lib/start-session config/xstartup tests/check-syntax.sh; do
    bash -n "$file"
    printf 'Syntax OK: %s\n' "$file"
done
if command -v shellcheck >/dev/null; then
    shellcheck install.sh uninstall.sh bin/uex lib/start-session config/xstartup
fi
