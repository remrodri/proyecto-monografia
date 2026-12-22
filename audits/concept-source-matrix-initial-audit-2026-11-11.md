# Auditoría inicial — matriz concepto–fuente–objetivo–uso

## Control

- Fecha: 2026-11-11.
- Modo: solo lectura.
- Alcance: matriz M-201 a M-226, plan, SPEC 002, clarificaciones, núcleo, notas, Capítulo I, referencias y tareas.
- Puertas: cobertura, correspondencia, trazabilidad, vigencia, estado y conciliación bibliográfica.

## Comprobaciones satisfactorias

- La matriz contiene 26 afirmaciones controladas y cubre 2.1, 2.2 y 2.3.
- Todas las filas tienen evidencia, objetivo, sección, uso admisible, límite y estado.
- Los cuatro objetivos OE-2 a OE-5 tienen cobertura explícita.
- Se diferencian fuentes bibliográficas, fuente oficial, protocolo y decisiones internas del diseño.
- Las afirmaciones sobre hotelería o demanda agregada conservan límites de transferencia a turistas por salida.
- La regla sobre fuga de información está marcada como derivación limitada, no como afirmación textual de las fuentes.
- El núcleo mantiene diez referencias y cinco de ocho fuentes académicas son de 2021–2026.

## Hallazgos

### H-01 — IMPORTANTE — F-001 no tiene nota crítica individual

F-001 forma parte del núcleo y respalda M-215 y M-218, pero no existe una ficha en `evidence/source-notes/`. Esto incumple RE-201 y deja su uso menos trazable que el resto del núcleo.

**Corrección requerida:** crear la nota F-001 con metadatos, evidencia revisada, aportes, límites, valoración y uso admisible.

### H-02 — IMPORTANTE — F-016 aparece como referencia todavía no citada

La Ley N.º 292 fue añadida a la lista APA, pero el Capítulo II aún no existe y el Capítulo I no la cita. Esto crea temporalmente una referencia huérfana y contradice la política de citas.

**Corrección requerida:** incorporar en el Capítulo I una formulación contextual pertinente y acotada sobre la operadora como prestador reconocido, o retirar F-016 de referencias hasta redactar el Capítulo II.

### H-03 — IMPORTANTE — Clarificaciones y tareas conservan la composición anterior

`clarifications.md` todavía declara F-002 a F-011 y hasta nueve académicas más F-001; T-205 afirma F-001 más nueve académicas. La nueva composición utiliza dos fuentes oficiales y ocho académicas.

**Corrección requerida:** actualizar ambos archivos sin alterar el máximo total ni la mayoría reciente.

### H-04 — MENOR — Estado del plan no refleja el dictamen

El plan sigue como `CONSTRUIDO` aunque la matriz ya fue auditada y requiere correcciones.

**Corrección requerida:** marcarlo `AUDITADO — CORRECCIÓN REQUERIDA` durante la fase de corrección.

## Dictamen

`AUDITADO — CORRECCIÓN REQUERIDA`.

No hay hallazgos críticos. H-01 a H-03 deben cerrarse antes de aprobar T-207.
