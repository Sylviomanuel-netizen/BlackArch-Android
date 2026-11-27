#!/system/bin/sh
set -eu

ROOT=/data/local/arch
DEV=/dev/block/mmcblk0p1
MAPPER=blackarch_crypt
CRYPT=/data/data/com.termux/files/usr/bin/cryptsetup
SOURCE=/dev/mapper/blackarch_crypt

cleanup() {
    echo "[+] Closing BlackArch session..."

    umount "$ROOT/tmp/.X11-unix" 2>/dev/null || true
    umount "$ROOT/dev/pts" 2>/dev/null || true
    umount "$ROOT/dev"     2>/dev/null || true
    umount "$ROOT/proc"    2>/dev/null || true
    umount "$ROOT/sys"     2>/dev/null || true
    umount "$ROOT/run"     2>/dev/null || true
    umount "$ROOT"         2>/dev/null || true

    if ! mountpoint -q "$ROOT" 2>/dev/null; then
        "$CRYPT" close "$MAPPER" 2>/dev/null || true
    fi

    echo "[+] BlackArch session closed."
}

trap cleanup EXIT INT TERM

if ! "$CRYPT" isLuks --type luks2 "$DEV"; then
    echo "[DENIED] SD card is not LUKS2 encrypted."
    exit 1
fi

if ! "$CRYPT" status "$MAPPER" >/dev/null 2>&1; then
    echo "[SECURITY] LUKS2 passphrase required."
    "$CRYPT" open "$DEV" "$MAPPER"
fi

mkdir -p "$ROOT"

if ! mountpoint -q "$ROOT"; then
    mount -t ext4 "$SOURCE" "$ROOT"
fi

mkdir -p "$ROOT/dev/pts" "$ROOT/proc" "$ROOT/sys" "$ROOT/run"

mountpoint -q "$ROOT/dev" ||
    mount --bind /dev "$ROOT/dev"

mountpoint -q "$ROOT/dev/pts" ||
    mount --bind /dev/pts "$ROOT/dev/pts"

mountpoint -q "$ROOT/proc" ||
    mount -t proc proc "$ROOT/proc"

mountpoint -q "$ROOT/sys" ||
    mount --bind /sys "$ROOT/sys"

mountpoint -q "$ROOT/run" ||
    mount -t tmpfs tmpfs "$ROOT/run"

echo "[+] Preparing BlackArch GUI bridge..."
su @TERMUX_UID@ -c 'PATH=/data/data/com.termux/files/usr/bin:/system/bin /data/data/com.termux/files/usr/bin/blackarch-gui-controller'

chroot "$ROOT" /usr/bin/script -q -e \
    -c '/usr/bin/env -i HOME=/root USER=root LOGNAME=root TERM=xterm-256color LANG=C.UTF-8 PATH=/usr/local/sbin:/usr/local/bin:/usr/bin /usr/bin/su - master' \
    /dev/null
