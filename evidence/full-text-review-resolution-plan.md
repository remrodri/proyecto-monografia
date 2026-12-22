# Plan de resolución — seis casos `full-text-review`

## Estado

`PLANIFICADO` — 2026-11-12. Subfase 2C de T-205.

## Alcance

Resolver los seis registros derivados de MR-01 a MR-03 cuya evidencia local inicial no permitía confirmar el dominio. Se consultarán DOI, resúmenes editoriales, vistas ampliadas o manuscritos accesibles. La decisión se registrará en una capa independiente para preservar sin cambios los lotes y su consolidación ya auditados.

## Método

1. Confirmar identidad mediante OpenAlex ID, DOI, título y autores.
2. Priorizar la página editorial y usar repositorios académicos o metadatos secundarios solo cuando el editor no exponga el resumen.
3. Registrar URL, tipo de evidencia, estado de acceso y síntesis verificable.
4. Resolver como `include-mapping` o `exclude`; conservar `full-text-review` únicamente si la nueva evidencia sigue siendo insuficiente.
5. No interpretar acceso a resumen o vista editorial como lectura del texto completo.

## Criterios de aceptación

- Los seis identificadores pendientes aparecen una sola vez.
- Cada decisión tiene evidencia externa recuperable y una razón específica.
- La identidad coincide con la entrada OpenAlex preservada.
- Las decisiones no modifican los archivos MR-01 a MR-04 ni amplían las diez referencias finales.
- El lote supera auditoría inicial, corrección explícita si corresponde y auditoría final.

## Entregables

- `human/full-text-review-resolution.csv`.
- `human/full-text-review-resolution-report.md`.
- Manifiesto de integridad y auditorías inicial/final.

