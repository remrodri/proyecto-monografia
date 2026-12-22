# Auditoría inicial — SPEC 010

Fecha: 2026-11-23  
Dictamen: **NO APROBADA hasta corregir dos hallazgos importantes**.

## Evidencia verificada

- Perfil determinista de identidades ficticias plausibles.
- Actualización local de 3.309 turistas con respaldo e idempotencia.
- Huella de relaciones idéntica antes y después: `a0c5d1f5e7e52c8d92f8b8313df9a5217b87e5fe252474268658ed0638fa615c`.
- Backend: build aprobado; 18/18 suites y 131/131 pruebas.
- Frontend: build aprobado; 11/11 archivos y 43/43 pruebas.
- Edad ISO/legada correcta y fecha inválida representada como `—`.
- Chips y advertencias de procedencia retirados de la presentación analítica.

## Hallazgos

### H-010-01 — Importante — Persisten marcas visibles fuera de Turistas

El generador aún escribe `Reserva simulada` en notas y `Actividad simulada del día...` en actividades de paquetes. Esos campos pueden mostrarse en la aplicación y contradicen RT-1005.

**Corrección requerida:** sustituirlos por textos operativos neutros en el generador y en los documentos simulados ya persistidos, sin cambiar relaciones ni métricas.

### H-010-02 — Importante — Respaldo fuera de carpeta ignorada

El respaldo lógico de 2,6 MB se creó en `backups/`, carpeta no ignorada por Git. Aunque contiene datos ficticios, no debe incorporarse al repositorio.

**Corrección requerida:** mover el respaldo a `.local-backups/`, ya ignorada, y verificar que no quede copia en `backups/`.

## Deuda no bloqueante

- Cada turista conserva una reserva porque introducir recurrencia modificaría cardinalidades y evidencia analítica de SPEC 008; queda fuera del corte aprobado.
- El paquete frontend continúa mostrando la advertencia de tamaño ya registrada.

## Decisión

La implementación no puede aprobarse hasta cerrar H-010-01 y H-010-02 y repetir los controles afectados.
