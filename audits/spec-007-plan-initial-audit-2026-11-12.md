# Auditoría inicial — planificación de SPEC 007

## Alcance

Revisión de solo lectura de:

- `specs/007-integracion-okr/spec.md`;
- `specs/007-integracion-okr/plan.md`;
- `specs/007-integracion-okr/tasks.md`;
- `evidence/spec-007-impact-matrix.md`.

La auditoría contrastó estos archivos con `AGENTS.md`, la constitución, la política de citas, los estados de cambio, la skill local y las puertas de calidad para spec y plan.

## Evidencia favorable

- La nueva versión está separada explícitamente de SPEC 006.
- Título, pregunta y objetivo general expresan el mismo alcance.
- Los seis objetivos separan diagnóstico, fundamento, descriptiva, predicción, integración OKR y validación.
- La matriz de impacto cubre elementos preliminares, capítulos, anexos y recursos visuales.
- El alcance mantiene la analítica descriptiva y predictiva, limita OKR a la planificación de salidas y conserva la decisión humana.
- La ampliación bibliográfica queda limitada a SPEC 007 y a un máximo de 15 fuentes efectivamente usadas.
- No se encontraron títulos consecutivos en los cuatro archivos revisados.

## Hallazgos

### H-01 — IMPORTANTE — Preservación no reproducible

La spec exige demostrar que SPEC 006 permanece intacta, pero el plan no conserva una línea base verificable de los archivos protegidos. Durante esta auditoría se calcularon hashes SHA-256 de los entregables, pero todavía no forman parte de la evidencia del proyecto.

**Criterio afectado:** RA-701, criterio de aceptación sobre preservación y puerta común de evidencia verificable.

**Corrección requerida:** crear un registro de integridad con rutas, tamaños y hashes SHA-256 de los entregables SPEC 006, y vincularlo al plan y a la tarea de preservación.

### H-02 — IMPORTANTE — Trazabilidad de requisitos demasiado agregada

`tasks.md` usa rangos amplios y asigna todos los requisitos a T-701. Aunque las tareas posteriores mencionan subconjuntos, no existe una tabla que permita verificar de manera directa que RA-701 a RA-715 y RT-701 a RT-709 tienen cobertura concreta y no meramente declarativa.

**Criterio afectado:** criterio de aceptación de cobertura, puerta de trazabilidad entre requisitos y tareas.

**Corrección requerida:** incorporar una matriz requisito–tarea con una tarea principal verificable para cada requisito, sin depender del rango global de T-701.

## Dictamen

`AUDITADO — REQUIERE CORRECCIÓN`.

No existen hallazgos críticos. Los dos hallazgos importantes deben cerrarse antes de aprobar la planificación y habilitar la redacción de SPEC 007.

