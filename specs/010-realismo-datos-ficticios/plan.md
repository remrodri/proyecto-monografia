# Plan — SPEC 010

## Estado

`EJECUTADO Y AUDITADO` — 2026-11-23.

## Fases

1. Congelar contrato y comprobar que el cambio no altera indicadores ni relaciones.
2. Crear un perfil determinista de identidades ficticias plausibles y usarlo en el generador futuro.
3. Crear una actualización segura para turistas simulados existentes con dry-run, respaldo, aplicación e idempotencia.
4. Corregir el cálculo visual de edad y retirar marcas visibles de simulación de la interfaz.
5. Ejecutar pruebas específicas, builds y regresión completa.
6. Auditar, corregir hallazgos y ejecutar auditoría final.

## Archivos previstos

- Backend: `src/database/simulation/`, nuevo actualizador de identidades, pruebas y `package.json`.
- Frontend: componentes de Turistas y Analítica, utilidad/prueba de edad y pruebas analíticas afectadas.
- Documentación: SPEC 010, `audits/`, `evidence/`, `docs/change-status.md` y `MEMORY.md`.

## Controles de seguridad

- No aplicar cambios sin respaldo generado por el propio comando.
- Limitar la actualización a `Tourists` con `dataOrigin=simulated`.
- Comparar antes/después `_id`, `bookingIds`, conteos y huellas de relaciones.
- No registrar valores personales completos en evidencia; usar conteos, reglas y ejemplos sintéticos controlados.

## Evidencia requerida

- Dos ejecuciones deterministas equivalentes.
- Dry-run y segunda aplicación sin cambios.
- Conteos y huellas de relaciones conservados.
- Pruebas de formatos, edad válida/inválida y ausencia de marcas visibles.
- Builds y suites completas.
- Auditoría inicial y final.
