# Auditoría inicial — SPEC 013 T-1306

**Fecha:** 2026-11-24  
**Alcance:** KPI, estados, prioridad, paginación y accesibilidad textual.

## Resultado inicial

La ampliación evita consultas individuales por fila, conserva el orden cronológico compatible y limita el navegador a páginas de veinte elementos. Los grupos y desempates corresponden al contrato T-1301. No se encontraron hallazgos críticos ni importantes.

## Hallazgos menores

1. Una salida prospectiva con capacidad inválida podía recibir un estado económico menos específico en lugar de prioridad 0.
2. Las salidas históricas usaban el mismo color favorable de mínimos/capacidad, aunque su significado es neutral y retrospectivo.

## Correcciones

La capacidad inválida ahora produce `Falta registrar la capacidad` con prioridad 0. Las históricas usan color neutral; prioridades 1–4 muestran advertencia y 5–6 resultado favorable, siempre acompañados por texto.

