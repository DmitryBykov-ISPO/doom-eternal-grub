#!/usr/bin/env bash
# DOOM Eternal GRUB Theme — uninstaller
# Removes theme + rotator service, restores /etc/default/grub from backup.

set -euo pipefail

GOLD='\033[1;33m'
RED='\033[1;31m'
GREEN='\033[1;32m'
NC='\033[0m'

say()  { echo -e "${GOLD}>>>${NC} $*"; }
ok()   { echo -e "${GREEN}✓${NC} $*"; }
warn() { echo -e "${RED}!!!${NC} $*" >&2; }

[[ $EUID -eq 0 ]] || { warn "Run with sudo: sudo $0"; exit 1; }

THEME_DST="/boot/grub/themes/doometernal"
GRUB_DEFAULT="/etc/default/grub"
BACKUP="${GRUB_DEFAULT}.bak.doometernal"
ROTATE_BIN="/usr/local/bin/doometernal-rotate.sh"
ROTATE_SVC="/etc/systemd/system/doometernal-rotate.service"

# Disable + remove rotator
if [[ -f "$ROTATE_SVC" ]]; then
    systemctl disable doometernal-rotate.service >/dev/null 2>&1 || true
    rm -f "$ROTATE_SVC" "$ROTATE_BIN"
    systemctl daemon-reload
    ok "Removed rotator service."
fi

# Restore grub default
if [[ -f "$BACKUP" ]]; then
    cp "$BACKUP" "$GRUB_DEFAULT"
    ok "Restored $GRUB_DEFAULT from backup."
else
    say "No backup found — leaving $GRUB_DEFAULT as is."
fi

# Remove theme dir
if [[ -d "$THEME_DST" ]]; then
    rm -rf "$THEME_DST"
    ok "Removed $THEME_DST"
fi

say "Regenerating /boot/grub/grub.cfg ..."
grub-mkconfig -o /boot/grub/grub.cfg
ok "Done. Reboot to see plain GRUB."
