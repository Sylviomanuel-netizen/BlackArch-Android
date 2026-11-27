# Instalación experimental de la base

Utiliza un teléfono ARM64 de prueba con root y SELinux en modo enforcing. Descarga la imagen genérica AArch64 y su firma desde [Arch Linux ARM](https://archlinuxarm.org/about/downloads). Prepara la clave pública oficial en formato ASCII y conserva el SHA-256 del archivo autenticado para reproducir la instalación. Se requieren bash de Termux, GNU coreutils, binutils, libarchive y GnuPG.

Desde el directorio del proyecto, en una sesión root con esas herramientas en PATH:

```sh
bash install.sh ArchLinuxARM-aarch64-latest.tar.gz ArchLinuxARM-aarch64-latest.tar.gz.sig signer.asc "$EXPECTED_SHA256"
```

El script comprueba arquitectura, root, SELinux, espacio, SHA-256 y firma antes de extraer. Utiliza /data/blackarch-android-preview y rechaza un destino existente. El registro privado es install.log. En caso de fallo conserva el área de trabajo para su revisión. Esta versión instala la base Arch Linux ARM. Quedan pendientes el aprovisionamiento completo de BlackArch, el escritorio, el cifrado y la validación en otro teléfono.
