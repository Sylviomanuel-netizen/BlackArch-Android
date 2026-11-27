# Recovery and compatibility

## Which installation was recovered?

The Moto G 2025 ran an AArch64 Arch Linux ARM userland under Android's existing kernel. September terminal output established that pacman, PTYs, DNS and the BlackArch repository worked in a native chroot. The original SD deployment used ext4 directly. A later Android-side helper validated LUKS2, opened a mapper, mounted the decrypted ext4 filesystem at /data/local/arch and logged into a non-root Linux account. October records show a working XFCE session and return to Termux on logout. November records verify a successful encrypted launch. Current source recovery used read-only inspection.

## Original launchers

See [the five reference files](../../reference/launchers). The public root helper replaces the install-specific Android UID with @TERMUX_UID@. The SHA-256 manifest records the private originals, including that helper before redaction. These files are records for review. They ship without execute permission.

1. The Termux launcher checks the text returned by termux-fingerprint and calls the delegated helper.
2. The helper asks Magisk to run the root script. The root script checks the raw device type, opens the mapper if inactive and mounts ext4, dev, devpts, proc, sys and run.
3. The GUI controller starts display :0, waits for X0 and binds the socket directory into the guest. It creates a request file for the Linux user's numeric UID.
4. The guest launcher recorded at /usr/local/bin/blackarch-gui uses DISPLAY=:0 and XDG_RUNTIME_DIR=/run/user/1001. It requests open-x11, runs dbus-launch --exit-with-session startxfce4, then requests return-termux. The current guest file could not be read from the audited mount namespace.
5. The control loop maps the two requests to fixed Android activities. The root script attempts cleanup when the session ends.

## Troubleshooting

| Symptom | Read-only check | Interpretation |
|---|---|---|
| Mapper present, root absent | Compare mountinfo in the session namespace and PID 1. Match the mapper major:minor. | A mapping can be open while neither view contains the filesystem. |
| Pacman reports Landlock failure | Inspect pacman version, kernel features and active sandbox directives. | The historical installation used DisableSandbox. Test the narrower filesystem exception on a disposable target. Keep package signatures required. |
| XFCE fails to open | Check the X0 socket, display number and owner/mode of the runtime directory. | A socket bind and compatible SELinux context are prerequisites for this design. |
| Duplicate panels or sessions | Inspect existing desktop processes and control loops. | The original launcher restarts the display and its loop lacks an exit condition. Avoid launching a second session. |
| Biometric denial | Inspect Termux:API availability and the response format locally. | The original compares a literal JSON substring. This gate applies to the outer entry point. |

## Backups

The project recorded a compressed ext4 image and a separate LUKS2 header backup. A zstd integrity test passed for the image. Keep both private, encrypted and off-device. Keep recovery credentials separately. A compressed-stream check verifies decompression only. To validate recovery, use a disposable target, identify it independently, work from a copy, inspect the restored filesystem read-only and verify expected file hashes, numeric ownership and package metadata. A complete restore is pending. Preserve both generations of launchers until that test succeeds.

## Fresh target

Only the Moto is documented. ARM64 alone does not establish compatibility. Check root, SELinux enforcing, kernel filesystem and device-mapper support, root mount namespace, Termux package origin, GUI socket permissions, and free space. The host Android app UID and guest Linux UID belong to different namespaces of account names and may map to the same numeric filesystem identities; resolve both on the target. Never copy a raw block path from the reference device.
