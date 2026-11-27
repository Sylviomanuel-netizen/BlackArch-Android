# Experimental base installation

Use a separate rooted ARM64 test handset. The entry point creates /data/blackarch-android-preview exactly once. It never selects an SD card or starts services. A failed run keeps the private stage and log for diagnosis. An existing destination causes a refusal.

Obtain the generic AArch64 rootfs and its detached signature from [Arch Linux ARM](https://archlinuxarm.org/about/downloads). Supply the upstream release public key as an ASCII export. The script pins the upstream release key fingerprint. Record the SHA-256 of the authenticated archive for reproducible future runs. Retain that exact archive, signature, public key, and digest together.

In a trusted root shell on the test device, with the Termux bash, GNU coreutils, GNU binutils, libarchive and GnuPG on PATH, run:

```sh
bash install.sh ArchLinuxARM-aarch64-latest.tar.gz ArchLinuxARM-aarch64-latest.tar.gz.sig signer.asc "$EXPECTED_SHA256"
```

The bootstrap verifies inputs and extracts the base. Staging consumes a second copy of the archive. It keeps the archive and the private installation log under the new directory. An 8 GiB minimum is checked; actual requirements depend on the archive. This preview has not completed a hardware acceptance run. It does not currently provision the full BlackArch/Termux:X11/biometric setup.

Before supporting the complete environment, validate package signature enforcement and the BlackArch keyring, Linux-user ownership, SELinux-compatible X11 access, and mount cleanup on the test phone. The original Moto remains the recovery reference.
