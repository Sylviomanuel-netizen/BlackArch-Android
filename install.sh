#!/data/data/com.termux/files/usr/bin/bash
# Experimental signed base bootstrap for a separate rooted ARM64 test handset.
set -euo pipefail
umask 077

fail() { printf 'Error: %s\n' "$*" >&2; exit 1; }

if [[ $# != 4 ]]; then
    printf 'Usage: bash install.sh ROOTFS.tar.gz ROOTFS.sig SIGNER.asc EXPECTED_SHA256\n' >&2
    exit 2
fi
[[ $(id -u) == 0 ]] || fail 'Root is required.'
[[ $(uname -m) == aarch64 ]] || fail 'An AArch64 kernel is required.'
[[ $(/system/bin/getprop ro.product.cpu.abi) == arm64-v8a ]] || fail 'Android ARM64 ABI required.'
[[ $(/system/bin/getenforce) == Enforcing ]] || fail 'SELinux enforcing required.'
for tool in awk bsdtar cp df gpg mkdir mktemp mv readelf sha256sum; do
    command -v "$tool" >/dev/null || fail "Missing dependency: $tool"
done
for input in "$1" "$2" "$3"; do
    [[ -f $input && -r $input ]] || fail 'A required input file is unreadable.'
done
[[ $4 =~ ^[0-9a-f]{64}$ ]] || fail 'Expected an exact lowercase SHA-256 digest.'
dest=/data/blackarch-android-preview
[[ ! -e $dest && ! -L $dest ]] || fail 'Target already exists.'
free_kib=$(df -Pk /data | awk 'END {print $4}')
[[ $free_kib =~ ^[0-9]+$ ]] && (( free_kib >= 8 * 1024 * 1024 )) ||
    fail 'At least 8 GiB free in /data is required for staging and extraction.'
mkdir -m 700 -- "$dest" || fail 'Could not reserve a fresh destination.'
log=$dest/install.log
stage=$(mktemp -d "$dest/.stage.XXXXXXXX")
trap 'status=$?; if (( status != 0 )); then printf "failed (%s); inspect %s before retry\n" "$status" "$dest" >&2; fi' EXIT
printf 'Stage: copy and authenticate inputs\n' >> "$log"
cp -- "$1" "$stage/rootfs.tar.gz"
cp -- "$2" "$stage/rootfs.sig"
cp -- "$3" "$stage/signer.asc"
cd "$stage"
printf '%s  rootfs.tar.gz\n' "$4" | sha256sum -c - >> "$log"
mkdir -m 700 gnupg
gpg --no-options --homedir "$stage/gnupg" --batch --import signer.asc >> "$log" 2>&1
gpg --no-options --homedir "$stage/gnupg" --batch --no-auto-key-retrieve \
    --status-fd 1 --verify rootfs.sig rootfs.tar.gz > signature.status 2>> "$log"
awk -v key=68B3537F39A313B3E574D06777193F152BDBE6A6 '
    $2 == "VALIDSIG" && ($3 == key || $NF == key) {valid=1}
    $2 ~ /^(EXPSIG|EXPKEYSIG|REVKEYSIG|BADSIG|ERRSIG)$/ {bad=1}
    END {exit !(valid && !bad)}
' signature.status || fail 'Signature policy failed.'
printf 'Stage: extract authenticated archive\n' >> "$log"
mkdir rootfs
bsdtar -xpf rootfs.tar.gz -C rootfs >> "$log" 2>&1
[[ -f rootfs/usr/bin/bash && ! -L rootfs/usr/bin/bash ]] || fail 'Missing guest bash.'
LC_ALL=C readelf -h rootfs/usr/bin/bash | awk '/Machine:/ && /AArch64/ {ok=1} END {exit !ok}' ||
    fail 'Archive lacks an AArch64 bash.'
[[ -f rootfs/etc/pacman.conf ]] || fail 'Missing guest pacman configuration.'
mv -T -- rootfs "$dest/rootfs"
printf 'Complete: authenticated Arch Linux ARM base extracted. GUI, BlackArch and LUKS provisioning are pending.\n' >> "$log"
printf 'Base installed at %s/rootfs\nLog: %s\n' "$dest" "$log"
