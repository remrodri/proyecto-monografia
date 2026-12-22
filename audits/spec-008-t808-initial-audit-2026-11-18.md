# Auditoría inicial — SPEC 008 / T-808

Fecha: 2026-11-18  
Tarea auditada: T-808. Crear módulo y contratos comunes de `analytics`.  
Modo: solo lectura. Esta auditoría no modificó código ni documentos del proyecto.

## Alcance revisado

- `AGENTS.md`, `docs/constitution.md`, `MEMORY.md`, `docs/change-status.md`.
- `specs/008-prototipo-funcional-analitica/spec.md`, `plan.md` y `tasks.md`.
- Plan específico `audits/spec-008-t808-plan-2026-11-18.md`.
- Backend: módulo `src/modules/analytics/`, registro en `src/modules/apiRouter.ts` y `tests/analytics/analyticsRouter.test.ts`.
- Frontend: `src/features/analytics/`, `src/pages/AnalyticsPage.tsx`, `src/pages/mainLayout/MainDrawer.tsx`, `src/pages/mainLayout/MainLayout.tsx`, `src/router/AppRouter.tsx` y pruebas del feature.
- Contrato documentado `docs/analytics-api-contract.md`.
- Estado Git de ambos repositorios: solo cambios de T-808; sin commit ni push.

## Evidencia ejecutada

| Verificación | Resultado |
|---|---|
| Backend `npm run build` | Aprobado; `tsc` sin errores. |
| Backend `npm test -- --runInBand` | 54/54 pruebas aprobadas, 11 suites. |
| Frontend `npm run build` | Aprobado; Vite generó `dist`; solo advertencia preexistente de tamaño de chunks. |
| Frontend `npm test -- --run` | 22/22 pruebas aprobadas, 7 archivos. |
| ESLint focalizado en archivos nuevos/modificados de analytics | 0 errores; 1 advertencia `react-refresh/only-export-components` en `AnalyticsContext.tsx`. |
| ESLint de `MainDrawer.tsx` | 1 error preexistente `react-hooks/set-state-in-effect` en la sincronización de `selectedOption` con la ruta; no fue introducido por T-808. |
| Navegador, `administrador` | Entrada `Analítica` visible; `/analytics` carga el módulo base; una llamada a `GET /api/v1/analytics`; sin descargas de colecciones completas. |
| Navegador, `operador de ventas` | Entrada visible; `/analytics` carga el contrato; sin regresiones observadas. |
| Navegador, `guia de turismo` | Entrada `Analítica` ausente; acceso directo muestra restricción; no se solicita `GET /api/v1/analytics`. |
| Regresión visual/red | Reportes, Reservas y Turistas siguen cargando; sin nuevas solicitudes de analítica desde esas pantallas. |

## Comprobaciones de contrato y alcance

- El endpoint no calcula indicadores, series ni predicciones; no adelanta T-809 o T-812.
- Los filtros se validan, normalizan y contrastan con referencias acotadas.
- El guard reutiliza autenticación y roles existentes; no rediseña login, JWT ni roles.
- La respuesta no incluye PII, credenciales ni comprobantes.
- El frontend no recalcula indicadores ni descarga colecciones completas.
- La pantalla base no inventa cifras, gráficos ni resultados.
- T-807A no fue alterado.
- SPEC 007 y OKR permanecen fuera de alcance.

## Hallazgos

### H-808-01 — IMPORTANTE — El sobre de respuesta no cumple el contrato común

**Evidencia:** `specs/008-prototipo-funcional-analitica/spec.md`, líneas 100–103, exige que las respuestas exitosas incluyan `data`, `meta` y, cuando corresponda, `warnings`; `meta` debe declarar periodo, filtros, fecha de cálculo y versión. La implementación devuelve solo `{ statusCode, message, data }` y coloca `metadata` y `warnings` dentro de `data`.

**Impacto:** T-808 es precisamente la tarea de contratos comunes. Mantener esta desviación obligaría a T-809 y T-815 a adaptarse a un sobre distinto del aprobado y dejaría el cierre de T-808 sin trazabilidad con el contrato de SPEC 008.

**Corrección requerida:** exponer `meta` y `warnings` en el sobre de la respuesta, con periodo, filtros, fecha de cálculo y versión; conservar el sobre global `statusCode`/`message` y actualizar contrato, pruebas y tipos del cliente.

### H-808-02 — MENOR — Cobertura incompleta de referencias inexistentes

**Evidencia:** el plan de T-808 exige pruebas de `404` para paquete, destino y salida inexistentes. La suite solo prueba el paquete inexistente.

**Corrección requerida:** añadir pruebas de integración para `destinationId` y `dateRangeId` inexistentes.

### H-808-03 — MENOR — Identificadores vacíos se aceptan y se devuelven

**Evidencia:** una solicitud `GET /api/v1/analytics?tourPackageId=` responde `200` y devuelve `filters.tourPackageId: ""`. Un identificador vacío no es un ObjectId válido y no debería ecoarse como filtro aplicado.

**Corrección requerida:** normalizar cadenas vacías como filtros ausentes o rechazarlas; añadir prueba de regresión.

## Deuda registrada fuera de alcance

- `MainDrawer.tsx` conserva un error de lint preexistente por `setState` síncrono dentro de un efecto de sincronización de ruta. No bloquea T-808 y no se corrige en esta tarea para no ampliar alcance.
- El paquete frontend mantiene la advertencia de tamaño de chunks.
- La hidratación compartida de turistas por ID y el resumen por lote de DateManager continúan como deuda de T-807A.

## Dictamen

`REQUIERE CORRECCIÓN`. No se detectaron hallazgos críticos. Deben cerrarse H-808-01 y los dos hallazgos menores antes de la auditoría final.
