# Termux:X11 hardening plan (design only)

**Status:** proposed; not implemented, tested, or approved for deployment. This document does not replace the historical reference launchers.

## Scope and verified source observations

The historical `reference/launchers/blackarch-gui-controller` calls `pkill -f 'termux-x11.*:0'`, removes `$TMPDIR/.X11-unix`, starts `termux-x11 :0 -ac`, unmounts the guest socket path, and launches a privileged control loop from the Termux home directory. The root launcher can close a shared mapper or unmount mounts reused by another session. These are source-code observations, not evidence of compromise or proof that the currently installed phone uses this exact revision.

## Non-negotiable invariants

1. Preserve the active Moto G 2025 installation, encrypted SD card, LUKS2 header, existing backups, Termux packages, XFCE session and unrelated Android processes.
2. Never kill an existing X server, remove a live socket directory, or unmount an existing bind mount as a startup shortcut.
3. Do not use `-ac` in a new implementation. Design explicit X11 authentication with credentials scoped to the intended clients; validate Termux:X11 compatibility and Android/SELinux constraints on a disposable test target first.
4. Do not execute a mutable, Termux-user-writable script with root privileges. Privileged components must be root-owned, integrity-verified and constrained to narrowly defined operations.
5. Require explicit ownership and lifecycle tracking before cleanup: only release resources created by this invocation, and refuse when another session owns a mapper, mount, socket or control loop.
6. Avoid fixed Android and guest UIDs, fixed block devices and assumptions that a fingerprint response alone protects an already-open LUKS volume.
7. Preserve SELinux enforcing and package signature verification. Never log credentials, biometric responses, LUKS secrets or identifying device/network data.

## Implementation gates

| Gate | Required evidence | Stop condition |
|---|---|---|
| 01: Read-only baseline | Running processes, mount namespaces, X11 socket ownership, mapper users, file ownership and hashes recorded privately | Any unknown owner or incomplete baseline |
| 02: Disposable prototype | Separate copy and versioned backup, rollback instructions, root/Termux privilege boundary reviewed | Any modification to the original handset |
| 03: Session reuse | Existing authorized X11 session detected and reused without termination | Any kill, socket deletion or forced unmount |
| 04: X11 access control | Authenticated clients succeed; unauthorized clients fail; no `-ac` | Authentication unavailable or incompatible |
| 05: Privilege separation | Root cannot be redirected to user-writable scripts; validated paths and operations | Writable privileged code or uncontrolled command input |
| 06: Cleanup | Only invocation-owned resources released; concurrent session survives | Shared resource released or other session affected |
| 07: Recovery | Backup integrity and full rollback rehearsed on disposable target | Restore unverified |
| 08: Approval | Explicit user approval after evidence review | No approval or unresolved regression |

## Current decision

The reference launchers remain historical evidence and must not be treated as production-safe installers. No operational replacement should be published as tested until all gates pass. Review `SECURITY.md` and `docs/en/recovery.md` before reuse.
