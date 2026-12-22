# Auditoría inicial de T-810

- Fecha: 2026-11-21
- Modo: solo lectura sobre la implementación y la evidencia.
- Alcance: `GET /api/v1/analytics/trends`, serie temporal, ritmo, contrato, pruebas, privacidad y regresión T-808/T-809.
- Dictamen: **APROBADO CON OBSERVACIONES MENORES**. No se encontraron hallazgos críticos ni importantes.

## Verificaciones realizadas

- El endpoint exige `dateRangeId` y conserva el sobre `data`, `meta` y `warnings`.
- `from` y `to` delimitan la ventana de `booking.createdAt`; no reutilizan la semántica de fecha de salida de T-808/T-809.
- `to` posterior a `asOf` se rechaza.
- `day`, `week` y `month` producen buckets UTC con límites semiabiertos.
- Los acumulados son monotónicos y el ritmo usa `observedDays`.
- Los estados `available`, `insufficient-history` y `no-activity` son coherentes con la actividad.
- Se incluyen `pending`, `confirmed`, `paid` y `completed`; se excluye `cancelled`.
- Los turistas se calculan con `touristsIds.length`.
- No se usan pagos, `paymentDate` ni PII.
- El máximo de 400 puntos se aplica en DTO y servicio.
- Los roles no autorizados reciben `403`; las salidas inexistentes, `404`.
- Las pruebas T-808/T-809 siguen aprobando.
- El build backend compila.

## Hallazgos

### I-01 — Menor: falta de prueba del recorte de ventana por defecto

La rama `DEFAULT_WINDOW_TRUNCATED` no estaba cubierta por una prueba específica. El comportamiento era correcto por lectura del código, pero la evidencia no lo demostraba.

Corrección aplicada: se añadió una prueba con un evento anterior al límite de 365 días; la respuesta usa desde `2025-11-14`, 365 puntos y emite `DEFAULT_WINDOW_TRUNCATED`.

### I-02 — Menor: ambigüedad sobre fechas con hora

El contrato indica límites por día UTC, pero no explicitaba que una fecha ISO con hora se normaliza al día UTC correspondiente. La implementación lo hace.

Corrección aplicada: se documentó la normalización de `from`/`to` al día UTC.

### I-03 — Menor: conteos de evidencia desactualizados

Al añadir la prueba I-01, los conteos de evidencia pasaron de 11/90 a 12/91. Se actualizaron la evidencia, `tasks.md`, `change-status.md` y `MEMORY.md`.

## Observaciones aceptadas

- La ventana por defecto de una salida futura termina en `asOf` y se marca como `open`; es el comportamiento previsto.
- La respuesta incluye identificadores y nombres de paquete/destino, pero no datos personales.
- Las comparaciones y la anticipación no se implementaron; están fuera del corte y se registran como pendientes.

## Evidencia de la auditoría

- `tests/analytics/analyticsTrends.test.ts`: 12/12.
- Suite backend: 91/91.
- Build backend: aprobado.
- Regresión frontend: build aprobado y 22/22 pruebas.
- Verificación directa: `evidence/spec-008-t810-direct-verification.json`.

## Conclusión

No hay hallazgos críticos ni importantes. Las observaciones menores fueron corregidas. Procede la auditoría final.
