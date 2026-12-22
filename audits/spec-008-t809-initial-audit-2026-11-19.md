# Auditoría inicial — T-809

- Fecha: 2026-11-19
- Modo: solo lectura
- Alcance: implementación backend de `GET /api/v1/analytics/summary`, `GET /api/v1/analytics/departures` y `GET /api/v1/analytics/departures/:id`.
- Entradas revisadas: SPEC 008, plan, tareas, SPEC 004, contrato T-808, constitución, `MEMORY.md`, `docs/change-status.md`, diff de backend, pruebas T-809 y evidencia de verificación directa.

## Verificaciones ejecutadas

- `npm run build` en `tourOperatorExpress`: aprobado.
- `npm test -- --runInBand`: 12 suites, 78/78 pruebas aprobadas.
- `npm test -- --runInBand tests/analytics/analyticsDescriptive.test.ts`: 21/21 pruebas aprobadas.
- `npm run build` en `tourOperatorReactMui`: aprobado.
- `npm test -- --run`: 7 archivos, 22/22 pruebas aprobadas.
- Verificación directa contra MongoDB local: resumen `200` (424 salidas), lista `200` y detalle de control `200`; el caso `b74b1d3525c393ceca26e99a` devolvió 2 reservas, 5 turistas, ingreso 3500, pagos 3043, saldo 457, 9 cupos y ocupación 35.71 %.

## Hallazgos

### IMPORTANTE — El cursor pierde las salidas con fecha posterior cuando la página termina en una salida sin `startDate`

- Archivo: `tourOperatorExpress/src/modules/analytics/utils/departureCursor.ts:75`.
- El filtro del cursor con `startDate: null` solo selecciona `{ startDate: null, _id: { $gt: cursor.id } }`; no incluye las salidas con `startDate` no nulo que, por el orden ascendente, deben aparecer después de las nulas.
- Impacto: una página siguiente puede devolver `items: []` y `hasMore: false` aunque existan salidas con fecha; contradice la paginación estable de RT-806 y el criterio de T-809.
- Corrección requerida: añadir al filtro las salidas con `startDate` no nulo y cubrir el caso con una prueba de paginación que tenga salidas nulas y fechadas.

### MENOR — La advertencia `NO_DATA` de la lista también se emite al solicitar una página posterior vacía

- Archivo: `tourOperatorExpress/src/modules/analytics/service/AnalyticsService.ts:391`.
- Si el cursor queda al final del conjunto, `items` está vacío pero el mensaje afirma que no hay salidas que coincidan con los filtros, aunque sí existan en páginas anteriores.
- Corrección requerida: ajustar el mensaje para distinguir “sin resultados en la página solicitada” de “sin datos en el conjunto” sin cambiar el código estable `NO_DATA`.

### MENOR — Los metadatos de `/api/v1/analytics` conservan T-809 como `planned`

- Archivo: `tourOperatorExpress/src/modules/analytics/service/AnalyticsService.ts:116`.
- El endpoint base T-808 mantiene su contrato `1.0.0`/`t808-v1` y declara la capacidad descriptiva como planificada, aunque T-809 ya expone endpoints separados.
- Decisión: no modificar el contrato T-808; documentar en el contrato que `/api/v1/analytics` es una instantánea de la base y que las capacidades descriptivas se consumen en `/summary` y `/departures`.
- Impacto: informativo; no afecta los endpoints T-809 ni la compatibilidad.

## Dictamen

`NO APROBADA` en la auditoría inicial. No hay hallazgos críticos. Permanece un hallazgo importante abierto y dos menores; se requiere corrección y nueva verificación antes de la auditoría final.
