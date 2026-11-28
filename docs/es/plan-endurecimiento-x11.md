# Plan de endurecimiento de Termux:X11 (solo diseño)

**Estado:** propuesta. No se ha implementado, probado ni autorizado para despliegue. Este documento no sustituye los lanzadores históricos de referencia.

## Alcance y observaciones verificadas en el código

El archivo histórico `reference/launchers/blackarch-gui-controller` ejecuta `pkill -f 'termux-x11.*:0'`, elimina `$TMPDIR/.X11-unix`, inicia `termux-x11 :0 -ac`, desmonta la ruta del socket invitado e inicia un bucle de control privilegiado desde el directorio personal de Termux. El lanzador root puede cerrar un mapper compartido o desmontar recursos reutilizados por otra sesión. Son observaciones del código publicado, no pruebas de intrusión ni de que el teléfono actual ejecute exactamente esa versión.

## Reglas obligatorias

1. Preservar la instalación del Moto G 2025, la SD cifrada, la cabecera LUKS2, las copias de seguridad, los paquetes Termux, XFCE y los procesos Android ajenos.
2. Nunca finalizar un servidor X existente, eliminar un directorio de sockets activo ni forzar desmontajes para iniciar otra sesión.
3. No usar `-ac` en una implementación nueva. Diseñar autenticación X11 explícita y limitada a los clientes previstos; validar compatibilidad con Termux:X11, Android y SELinux en un dispositivo de pruebas desechable.
4. No ejecutar con privilegios root scripts modificables por el usuario de Termux. Los componentes privilegiados deben pertenecer a root, verificarse y limitarse a operaciones concretas.
5. Registrar propiedad y ciclo de vida de cada recurso. Liberar únicamente recursos creados por la invocación actual y detenerse si otra sesión utiliza un mapper, montaje, socket o bucle de control.
6. No asumir UID, dispositivo de bloques ni ruta fijos. La autenticación biométrica del lanzador no sustituye la protección de un volumen LUKS ya abierto.
7. Mantener SELinux enforcing y la comprobación de firmas. No registrar contraseñas, datos biométricos, secretos LUKS ni identificadores privados.

## Puertas de validación

| Fase | Evidencia necesaria | Condición para detenerse |
|---|---|---|
| 01: Línea base de solo lectura | Procesos, espacios de nombres, sockets X11, usuarios del mapper, permisos y hashes documentados de forma privada | Propietario desconocido o datos incompletos |
| 02: Prototipo aislado | Copia separada, respaldo versionado, procedimiento de reversión y revisión de privilegios | Cualquier cambio en el teléfono original |
| 03: Reutilización de sesiones | Detectar y reutilizar una sesión X11 autorizada sin interrumpirla | Cierre de procesos, eliminación de sockets o desmontaje forzado |
| 04: Acceso X11 | Clientes autorizados aceptados y no autorizados rechazados; sin `-ac` | Autenticación incompatible o ausente |
| 05: Separación de privilegios | Root no ejecuta scripts modificables por Termux; rutas y acciones validadas | Código privilegiado modificable o entradas sin control |
| 06: Limpieza | Solo se liberan recursos propios y sobreviven las sesiones concurrentes | Afectación de recursos compartidos |
| 07: Recuperación | Integridad de respaldos y reversión ensayada en un objetivo desechable | Restauración sin verificar |
| 08: Aprobación | Autorización expresa después de revisar la evidencia | Falta de autorización o regresión pendiente |

## Decisión actual

Los lanzadores originales son evidencia histórica, no instaladores considerados seguros para producción. No se publicará un reemplazo como «probado» hasta superar todas las fases. Consultar `SECURITY.md` y `docs/es/recuperacion.md` antes de reutilizarlos.
