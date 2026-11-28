#!/bin/sh
# Run on the workstation with an authorized Moto connected via ADB.
# ADB itself selects a single transport, honoring ANDROID_SERIAL if set.
set -u
if ! command -v adb >/dev/null 2>&1; then
    echo 'Android Platform Tools (adb) required.' >&2
    exit 2
fi
if [ "$(adb get-state 2>/dev/null)" != device ]; then
    echo 'Select one connected, authorized ADB device.' >&2
    exit 2
fi

# One shell keeps all readings on the same transport. Suppress raw identifiers.
adb shell -T sh <<'ANDROID'
result=0
check_property() {
    property=$1
    expected=$2
    if ! actual=$(getprop "$property") || [ -z "$actual" ]; then
        printf '%s: unavailable\n' "$property"
        result=2
    elif [ "$actual" = "$expected" ]; then
        printf '%s: matches %s\n' "$property" "$expected"
    else
        printf '%s: differs from %s\n' "$property" "$expected"
        if [ "$result" -eq 0 ]; then result=1; fi
    fi
}
check_property sys.boot_completed 1
check_property ro.product.cpu.abi arm64-v8a
check_property ro.build.version.sdk 36
check_property ro.vendor.build.version.sdk 33
check_property ro.boot.slot_suffix _a
check_property ro.build.version.incremental 2026062300
exit "$result"
ANDROID
