# Security

The recovered launchers include root operations and assumptions specific to one handset. The LUKS helper can reuse an existing mapper by name and its cleanup can touch mounts created by another session. The GUI controller restarts a matching X server, uses -ac, and starts a root loop from a Termux-writable path. The outer fingerprint check governs one launcher; the disk passphrase protects a closed LUKS volume. Keep Android SELinux enforcing and require trusted package signatures.

Use GitHub private vulnerability reporting if available on the Security tab. For a public issue, describe only the affected component and version. Keep tokens, passphrases, keys, LUKS headers, images, biometric data, device identifiers and network details private.

## Hardening status / Estado del endurecimiento

The recovered launchers are **historical reference code**, not production-safe launch instructions. Do not run them unchanged on an active device. The non-disruptive replacement remains a **design only** and has not passed isolated-device acceptance testing.

- [Termux:X11 hardening plan (English)](docs/en/x11-hardening-plan.md)
- [Plan de endurecimiento Termux:X11 (Español)](docs/es/plan-endurecimiento-x11.md)

Los lanzadores recuperados son **referencias históricas**, no instrucciones seguras para producción. No los ejecutes sin cambios en un dispositivo activo. La sustitución sigue siendo **solo un diseño** y no ha superado pruebas de aceptación en un dispositivo aislado.
