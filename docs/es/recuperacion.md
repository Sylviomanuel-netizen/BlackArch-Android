# Recuperación, compatibilidad y diagnóstico

El Moto G 2025 ejecutó Arch Linux ARM AArch64 dentro de un chroot nativo con el kernel de Android. En septiembre se verificaron pacman, la terminal, DNS y el repositorio BlackArch. La primera instalación montaba ext4 directamente. La posterior comprobaba LUKS2 y montaba ext4 mediante el dispositivo descifrado en /data/local/arch.

## Inicio y escritorio

El lanzador de Termux comprueba la respuesta de termux-fingerprint. El ayudante llama al script con privilegios de Magisk. Si el volumen está cerrado, cryptsetup solicita la contraseña. El controlador inicia Termux:X11 en :0 y comparte su socket con el chroot. El lanzador del usuario Linux inicia XFCE mediante dbus-launch; un archivo de solicitudes permite volver a Termux al cerrar la sesión. El regreso a Termux se verificó históricamente. El archivo actual del lanzador invitado queda pendiente de comparación.

Los [cinco archivos recuperados](../../reference/launchers) se publican como referencia. El UID Android del script principal se sustituyó por @TERMUX_UID@. El manifiesto SHA-256 corresponde a los originales del teléfono.

## Otro dispositivo

Comprueba ARM64, root, SELinux en modo enforcing, espacio, soporte de ext4 y del cifrado en el kernel, permisos numéricos y acceso al socket X11. Identifica el dispositivo de almacenamiento de forma independiente. El nombre del bloque y el UID de Termux pueden cambiar con otro teléfono o una reinstalación. La prueba completa en un segundo dispositivo sigue pendiente.

## Diagnóstico

- Si el mapper aparece abierto pero falta el sistema de archivos, revisa mountinfo desde el proceso que inició la sesión. Un espacio de nombres puede ver montajes distintos.
- Si pacman informa de Landlock, revisa las opciones de sandbox y conserva la verificación de firmas. El proyecto histórico utilizó DisableSandbox.
- Si XFCE no abre, comprueba el socket X0, DISPLAY y el propietario de XDG_RUNTIME_DIR.
- Si aparecen paneles duplicados, revisa los procesos de XFCE y el bucle de control antes de iniciar otra sesión.

## Copias y restauración

Se documentaron una imagen ext4 comprimida y una copia de la cabecera LUKS2. La prueba zstd de integridad pasó. Conserva ambas fuera del teléfono y protege las credenciales por separado. Para validar una restauración, utiliza una copia y un medio de prueba que hayas identificado, examina el sistema restaurado en modo de solo lectura y compara hashes, propietarios y metadatos de paquetes. La restauración completa aún está pendiente.
