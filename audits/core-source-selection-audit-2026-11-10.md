# Auditoría inicial — selección del núcleo bibliográfico

## Control

- Fecha: 2026-11-10.
- Modo: solo lectura.
- Alcance: cambio de alcance en SPEC 002, política de selección, registro, fichas F-010 y F-011, bitácora, tareas y memoria.
- Puertas aplicadas: alcance y spec, trazabilidad, calidad de fuentes, estado verificable, citas y referencias.

## Evidencia revisada

- `specs/002-bibliometria-marco-teorico/spec.md`
- `specs/002-bibliometria-marco-teorico/clarifications.md`
- `specs/002-bibliometria-marco-teorico/tasks.md`
- `evidence/core-source-selection.md`
- `evidence/source-register.md`
- `evidence/source-notes/F-010-ibrahim-handayani-2022.md`
- `evidence/source-notes/F-011-bustamante-sebastia-onaindia-2020.md`
- `evidence/literature-search-log.md`
- `docs/monografia/06-referencias.md`
- `MEMORY.md`

## Comprobaciones satisfactorias

- La decisión de trabajar con 10 fuentes académicas y un máximo de 15 referencias quedó registrada primero en la spec.
- F-010 y F-011 tienen texto completo, metadatos, propósito, aportes, límites, puntuación y uso admisible.
- Las dos fuentes cubren vacíos distintos y no se presentan como validación de turistas por salida.
- F-010 y F-011 no fueron añadidas prematuramente a la lista APA; esta conserva nueve referencias actualmente utilizadas.
- El registro identifica 10 fuentes académicas objetivo, F-002 a F-011, y F-001 como fuente oficial complementaria.

## Hallazgos

### H-01 — IMPORTANTE — Estado del núcleo sobredimensionado

`evidence/core-source-selection.md`, `clarifications.md`, `tasks.md` y `MEMORY.md` describen las diez fuentes como núcleo de síntesis ya seleccionado o confirmado. Sin embargo, solo F-004, F-010 y F-011 tienen fichas críticas completas verificables en `evidence/source-notes/`. Conforme al protocolo, una fuente ingresa al corpus de síntesis después de revisar el texto completo y valorar su calidad.

**Criterio incumplido:** estado declarado igual a evidencia; RE-201, RE-205 y RE-207.

**Corrección requerida:** denominar el conjunto “núcleo académico objetivo o preseleccionado” y reservar “corpus de síntesis cerrado” para cuando las diez fuentes tengan revisión y valoración completas.

### H-02 — IMPORTANTE — Aprobación declarada antes de la auditoría

`evidence/core-source-selection.md` declara `AUDITORÍA FINAL APROBADA` durante la etapa Build, antes de registrar esta auditoría inicial y su eventual corrección.

**Criterio incumplido:** secuencia obligatoria Plan → Build → Auditoría inicial → Corrección → Auditoría final.

**Corrección requerida:** cambiar el estado a `AUDITADO — CORRECCIÓN REQUERIDA` y actualizarlo solo después de la auditoría final.

### H-03 — MENOR — Estado general de la bitácora desactualizado

La bitácora afirma que las búsquedas definitivas todavía no se ejecutaron, aunque OA-DEF-001 documenta una recuperación completa.

**Criterio incumplido:** consistencia de estados y fechas.

**Corrección requerida:** indicar que OpenAlex definitivo fue ejecutado y que permanecen pendientes las búsquedas regionales y el cierre conjunto.

## Dictamen

`AUDITADO — CORRECCIÓN REQUERIDA`.

No hay hallazgos críticos. Los dos hallazgos importantes deben cerrarse antes de aprobar el entregable.
