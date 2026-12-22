# Plan de resolución de candidatos regionales pendientes — T-205

## Estado

`PLANIFICADO` — 2026-11-12.

## Objetivo

Resolver los 18 registros regionales que la fase 1 dejó en `full-text-review`, mediante metadatos, resúmenes o texto abierto verificable, sin modificar la evidencia histórica ya auditada.

## Método

1. Verificar identidad, año y tipo documental en Redalyc o en la sede editorial primaria.
2. Comprobar el aporte al dominio turístico y a los núcleos de demanda, pronóstico, BI, inteligencia competitiva, revenue management, digitalización o apoyo a decisiones.
3. Registrar `include-mapping` cuando la evidencia confirme periodo 2015–2026 y correspondencia analítica.
4. Registrar `exclude` con motivo controlado cuando el año quede fuera del periodo.
5. Conservar la tabla de fase 1 sin cambios y publicar una capa posterior de resolución.

## Criterios de aceptación

- Los 18 candidatos aparecen una sola vez y tienen decisión final.
- Cada decisión incluye año, URL de evidencia, tipo de evidencia y base de revisión.
- Las exclusiones usan motivos controlados del protocolo.
- No se afirma lectura completa cuando solo se revisaron metadatos, resumen o pasajes pertinentes.
- La salida tiene recuentos y SHA-256 verificables.
- No se incorporan automáticamente estas fuentes al núcleo final de diez referencias.

## Entregables

- `regional-pending-resolution.csv`.
- `regional-pending-resolution-report.md`.
- `regional-pending-resolution-manifest.csv`.
- Auditoría inicial, constancia de corrección y auditoría final.

