![BlackArch Android Cyber Terminal banner](BlackArch%20Android%20Cyber%20Terminal.png)

<h1 align="center">BlackArch Android</h1>

<p align="center"><strong>BLACKARCH OPS | Research &amp; Investigation</strong></p>

<p align="center">
  <img alt="Linux" src="https://img.shields.io/badge/Linux-101015?style=for-the-badge&amp;logo=linux&amp;logoColor=E82127">
  <img alt="BlackArch" src="https://img.shields.io/badge/BlackArch-101015?style=for-the-badge&amp;logo=archlinux&amp;logoColor=E82127">
  <img alt="Android" src="https://img.shields.io/badge/Android-101015?style=for-the-badge&amp;logo=android&amp;logoColor=E82127">
  <img alt="XFCE" src="https://img.shields.io/badge/XFCE-101015?style=for-the-badge&amp;logo=xfce&amp;logoColor=E82127">
  <img alt="Termux" src="https://img.shields.io/badge/Termux-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cmVjdCB4PSIyIiB5PSI0IiB3aWR0aD0iMjAiIGhlaWdodD0iMTYiIHJ4PSIyIi8%2BPHBhdGggZD0ibTYgOCA0IDQtNCA0bTcgMGg1Ii8%2BPC9zdmc%2B">
  <img alt="LUKS2" src="https://img.shields.io/badge/LUKS2-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cmVjdCB4PSI1IiB5PSIxMCIgd2lkdGg9IjE0IiBoZWlnaHQ9IjExIiByeD0iMiIvPjxwYXRoIGQ9Ik04IDEwVjZhNCA0IDAgMCAxIDggMHY0TTEyIDE0djMiLz48L3N2Zz4%3D">
</p>

A native Arch Linux ARM environment on a rooted Motorola Moto G 2025. Termux provides the entry point, Magisk supplies root, and Android supplies the running kernel. The recovered installation keeps its ext4 root filesystem on a LUKS2-encrypted SD card and displays XFCE through Termux:X11.

**Release status:** historical recovery preview. The original Moto installation was demonstrated. A fresh installation on a second device and a full backup restore remain unverified.

| Layer | Evidence from the original project |
|---|---|
| Host | Android ARM64, Magisk 31.1, kernel 5.15.180, SELinux enforcing during audit |
| Userspace | Arch Linux ARM AArch64, native chroot, BlackArch pacman repository |
| Storage | Original direct-ext4 launcher recovered from backup. Later launcher checks LUKS2 and mounts the decrypted ext4 filesystem. |
| Login | The Termux entry point requests a biometric result. Opening an inactive encrypted volume separately requires a passphrase. |
| Desktop | XFCE runs under a Linux user through Termux:X11. The original project demonstrated returning to Termux on logout. |

The Motorola launchers contain device-specific assumptions. Review the recovery documentation before adapting them. Preserve existing installations, Android SELinux enforcement, and package signature verification.

### Español

Entorno nativo de Arch Linux ARM con paquetes de BlackArch para el Moto G 2025 con root. El sistema original funciona mediante chroot, usa una tarjeta SD cifrada con LUKS2 y muestra XFCE mediante Termux:X11. Esta edición documenta la instalación original. La instalación desde cero en un segundo teléfono y la restauración completa siguen pendientes.

### Moto G 2025 screenshots

[See the biometric launch and Termux session captures](assets/screenshots/README.md).

### Project files

| | English | Español |
|---|---|---|
| RestlessOS 16 on the Moto G 2025 | [Android host installation record](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025/blob/main/docs/en/restlessos.md) | [Instalación del sistema Android](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025/blob/main/docs/es/restlessos.md) |
| Signed base bootstrap (experimental) | [Installation](docs/en/bootstrap.md) | [Instalación](docs/es/instalacion.md) |
| Moto compatibility, troubleshooting and backup recovery | [Recovery guide](docs/en/recovery.md) | [Guía de recuperación](docs/es/recuperacion.md) |

[Recovered launchers](reference/launchers) · [Original checksums](reference/SHA256SUMS.original) · [Security](SECURITY.md) · [Upstream credits](THIRD_PARTY_NOTICES.md)


## BLACKARCH OPS portfolio

[Main profile](https://github.com/Sylviomanuel-netizen) · [RestlessOS-Moto-G-2025](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025) · [BlackArch-OPS-Dotfiles](https://github.com/Sylviomanuel-netizen/BlackArch-OPS-Dotfiles) · [GrapheneOS-Installation-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Installation-Guide) · [GrapheneOS-Privacy-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Privacy-Guide.) · [Whonix-Installation-Guide](https://github.com/Sylviomanuel-netizen/Whonix-Installation-Guide) · [BlackArch-Installation-Guide](https://github.com/Sylviomanuel-netizen/BlackArch-Installation-Guide) · [BlackArch-LUKS-Encryption](https://github.com/Sylviomanuel-netizen/BlackArch-LUKS-Encryption)
