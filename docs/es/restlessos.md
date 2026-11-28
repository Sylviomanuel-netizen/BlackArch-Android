# RestlessOS 16 en el Moto G 2025

Esta instalación proporcionó el sistema Android sobre el que después se ejecutó el chroot de BlackArch. El equipo era un Motorola XT2513-1, nombre interno `kansas`, con ARM64, Treble, A/B virtual y particiones lógicas dinámicas.

## Imagen utilizada

El 2 de septiembre de 2026 el archivo comprimido pasó la prueba `xz -t`. Las huellas corresponden a las copias locales. Queda pendiente cotejarlas con una firma o suma publicada por el distribuidor.

| File | Bytes (uncompressed) | SHA-256 |
| --- | ---: | --- |
| `RestlessOS-arm64-ab-16.0.0-202606230923.img.xz` | — | `52ea47d794faf6eafbb49a5f0d2301508757be0e30d1b73e033e1d5185bb492c` |
| `RestlessOS-arm64-ab-16.0.0-202606230923.img` | 3,156,676,608 | `480e7252968e363814870982ea766b9ccb68bab03592b1d07d21ac432ae96116` |

## Instalación y comprobación

1. El teléfono usaba la ranura A y la capa de proveedor correspondía a API 33. Fastbootd devolvió `is-userspace: yes` y reconoció `product_a` como partición lógica.
2. En el primer intento, la terminal registró 12 escrituras correctas en `system_a` en 105.720 segundos. El tamaño final, `0xBC271000`, coincidió con el de la imagen. Después el equipo entró en un bucle entre la pantalla de Motorola y el gestor de arranque.
3. Según el resumen contemporáneo del segundo intento, se limpió el modo de flasheo de Motorola, se entró en fastbootd, se eliminó `product_a`, se borró la partición de sistema activa y se grabó la GSI en `system_a`. Fastboot ajustó el tamaño y completó 12 escrituras en 106.404 segundos. El resumen registra el borrado de userdata y metadata antes del reinicio. El propietario confirmó el arranque. La secuencia detallada de este intento procede del resumen de sesión.
4. El 21 de noviembre el sistema en ejecución indicó RestlessOS/TrebleDroid Android 16, compilación `2026062300`, API 36, proveedor API 33, ranura A y Magisk `31100` con UID 0. Los estados de arranque registrados en septiembre y noviembre difieren. El proyecto no validó un procedimiento para volver a bloquear el gestor de arranque.

## Recuperación y límites

El archivo ZIP de recuperación pasó la prueba de integridad. Los registros identifican imágenes de arranque y fragmentos de super. La restauración completa del firmware original sigue pendiente. Eliminar particiones y borrar datos son operaciones destructivas y dependen del diseño exacto del dispositivo. El instalador del entorno Linux es independiente.

El propietario confirmó que las llamadas de voz funcionaban con el operador anterior en esta instalación de RestlessOS. Tras cambiar de operador, dejó en espera las pruebas de llamadas en la nueva red hasta que se complete el desbloqueo. El uso de IMS/VoLTE para esas llamadas no se verificó de forma independiente. Android 17 se propuso como posible actualización; el arranque confirmado corresponde a Android 16.

## Comprobaciones de solo lectura

Ejecutar en una estación con un único dispositivo ADB autorizado:
```sh
adb shell getprop ro.product.cpu.abi
adb shell getprop ro.boot.slot_suffix
adb shell getprop ro.build.version.sdk
adb shell getprop ro.build.version.incremental
adb shell getprop ro.vendor.build.version.sdk
adb shell getprop sys.boot_completed
```

Desde la raíz del repositorio, ejecuta `sh scripts/verify-restlessos.sh` con el Moto encendido y seleccionado en ADB. El script lee seis propiedades en una sesión de Android sin root. El código 0 indica seis coincidencias con el registro histórico, 1 indica una diferencia y 2 indica que falta una herramienta, conexión autorizada o propiedad. Un fallo de transporte ADB también puede devolver un código distinto de cero. Las coincidencias por sí solas no acreditan el origen de la imagen.

[Android GSI documentation](https://source.android.com/docs/core/tests/vts/gsi) · [Android bootloader state documentation](https://source.android.com/docs/core/architecture/bootloader/locking_unlocking)
