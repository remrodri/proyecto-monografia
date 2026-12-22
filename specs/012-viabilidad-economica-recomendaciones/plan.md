# Plan — SPEC 012

## Estado

`COMPLETADO` — 2026-11-24. Escenarios, regresiones, builds y auditoría final aprobados.

## Fases

1. Congelar contrato de datos, fórmulas, estados y reglas de recomendación.
2. Evolucionar de forma compatible la salida (`Date_Ranges`) y sus DTO, servicio y pruebas.
3. Incorporar captura y edición del plan económico en la gestión de salidas.
4. Crear migración/generador ficticio determinista con dry-run, respaldo e idempotencia.
5. Exponer resultados económicos agregados y por salida en la capa analítica.
6. Integrar demanda confirmada y predicción vigente con la recomendación gradual.
7. Presentar viabilidad económica en lenguaje claro en el frontend.
8. Ejecutar escenarios, builds, regresión, auditoría inicial, correcciones y auditoría final.

## Decisiones resueltas por T-1201

- Umbrales demostrativos configurables: 50 % y 25 % del tiempo restante.
- Fecha límite sugerida por duración: 3, 7 o 14 días antes; confirmación humana obligatoria.
- Precio, transporte, guía, alimentación y entradas son campos requeridos; los restantes son opcionales con valor inicial cero.
- El mínimo operativo permanece opcional y eleva el mínimo final cuando supera al económico.
- Se registra `planningStartedAt` y se separan los ejes de viabilidad y urgencia.

Contrato detallado: `docs/economic-planning-rules.md`.

## Controles

- No sobrescribir datos históricos sin respaldo.
- No recalcular salidas históricas con precios actuales del paquete.
- No alterar reservas, pagos, turistas ni artefactos predictivos cerrados.
- No declarar rentabilidad: el resultado es una contribución planificada simplificada.
- No activar recomendaciones específicas cuando falten datos o reglas.

## Evidencia requerida

- Pruebas unitarias de fórmulas, redondeo, validaciones y estados límite.
- Migración ficticia aplicada dos veces con segunda ejecución sin cambios.
- Huellas de relaciones y conteos preservadas.
- Pruebas de API, formulario, analítica y recomendaciones.
- Escenarios de datos incompletos, margen no positivo, capacidad insuficiente, déficit, viabilidad esperada, mínimo alcanzado y fecha límite vencida.
- Builds, regresión, auditorías y evidencia reproducible.

