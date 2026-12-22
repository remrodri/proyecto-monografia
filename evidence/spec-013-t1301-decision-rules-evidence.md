# Evidencia T-1301 — Reglas temporales, estados y prioridad

## Resultado

Se congeló el contrato documental en `docs/analytics-decision-presentation-rules.md`.

## Decisiones verificables

- Se distinguen `generatedAt`, `dataAsOf`, `effectiveCutoff`, `planningStartedAt`, `decisionDeadline` y `startDate`.
- El corte efectivo es `min(dataAsOf, startDate)` y evita información posterior al inicio de una salida histórica.
- Las salidas históricas reciben lectura retrospectiva y no acciones comerciales vigentes.
- El ciclo histórico es un modificador transversal: también suprime acciones vigentes cuando la etiqueta principal corresponde a datos inválidos o viabilidad.
- La etiqueta principal usa una precedencia única para datos inválidos, viabilidad, urgencia, mínimo y capacidad.
- El orden `Atención primero` tiene ocho grupos y desempates reproducibles.
- Se conservan el orden cronológico opcional, la decisión humana y los contratos de SPEC 012.
- Se documentaron once casos de control.

## Estado

Contrato construido documentalmente. No se modificó frontend, backend ni base de datos. Implementación y pruebas automáticas pendientes de tareas posteriores.

