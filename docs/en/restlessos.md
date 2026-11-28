# RestlessOS 16 on the Moto G 2025

This installation supplied the Android host for the later BlackArch chroot. The handset was a Motorola XT2513-1, codename `kansas`, with ARM64, Treble, virtual A/B and dynamic logical partitions. This record is specific to that handset and its partition layout.

## Image identification

On September 2, 2026 the compressed file passed `xz -t`. These hashes identify the local copies used in the project. Independent publisher verification is outstanding.

| File | Bytes (uncompressed) | SHA-256 |
| --- | ---: | --- |
| `RestlessOS-arm64-ab-16.0.0-202606230923.img.xz` | — | `52ea47d794faf6eafbb49a5f0d2301508757be0e30d1b73e033e1d5185bb492c` |
| `RestlessOS-arm64-ab-16.0.0-202606230923.img` | 3,156,676,608 | `480e7252968e363814870982ea766b9ccb68bab03592b1d07d21ac432ae96116` |

## Installation record

1. **Check the target.** The phone reported active slot A. Userspace fastboot (fastbootd) reported `is-userspace: yes` and a logical `product_a`. The Android vendor layer was API 33.
2. **First attempt.** The terminal recorded 12 successful sparse writes to `system_a` in 105.720 seconds. Its reported size afterward was `0xBC271000`, equal to the uncompressed image size. The phone subsequently looped between the Motorola and bootloader screens. A successful write alone did not establish a working boot.
3. **Successful retry.** The contemporaneous session recap records clearing Motorola flash mode, entering fastbootd, removing logical `product_a`, erasing the active system partition and flashing the GSI to logical `system_a`. Fastboot resized the partition and completed 12 sparse writes in 106.404 seconds. The recap also records a userdata and metadata wipe before reboot. The owner confirmed that RestlessOS booted. The exact sequence for this retry comes from the recap; the first flash and the later running system have separate terminal evidence.
4. **Post-boot audit.** On November 21 the running system reported RestlessOS/TrebleDroid Android 16, build `2026062300`, API 36, vendor API 33, slot A, and Magisk `31100` with UID 0. September and November boot-state properties differed. Those readings do not establish a safe relocking procedure.

## Recovery and limitations

The pre-flash recovery archive passed its ZIP integrity check. The records identify boot-chain images and sparse super chunks; a complete stock restore remains unverified. The partition deletion and data wipe in the retry are destructive. Replaying this sequence on a different layout could erase data or leave the device unable to boot. The repository's Linux installer performs a separate operation.

The owner confirmed that voice calls worked on this RestlessOS installation with the previous carrier. After switching carriers, the owner deferred voice-call testing on the new network pending the carrier unlock. The call transport (IMS/VoLTE) was not independently verified. Android 17 was discussed as a possible upgrade. The confirmed build in this record is Android 16.

## Read-only checks on an already booted phone

Run from a workstation with a single authorized ADB device:
```sh
adb shell getprop ro.product.cpu.abi
adb shell getprop ro.boot.slot_suffix
adb shell getprop ro.build.version.sdk
adb shell getprop ro.build.version.incremental
adb shell getprop ro.vendor.build.version.sdk
adb shell getprop sys.boot_completed
```

From the repository root, run `sh scripts/verify-restlessos.sh` with the booted Moto selected in ADB. The script reads six properties in one Android shell without root. Exit 0 means all six match the historical checkpoint, 1 indicates a difference, and 2 indicates an unavailable prerequisite or property. ADB transport failures may also return a nonzero status. Matching values alone cannot establish image provenance.

[Android GSI documentation](https://source.android.com/docs/core/tests/vts/gsi) · [Android bootloader state documentation](https://source.android.com/docs/core/architecture/bootloader/locking_unlocking)
