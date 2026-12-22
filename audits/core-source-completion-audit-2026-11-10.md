# Auditoría inicial — cierre de fuentes centrales

## Control

- Fecha: 2026-11-10.
- Modo: solo lectura.
- Alcance: plan de cierre, notas F-002 a F-011, archivos fuente, registro, bitácora, selección y tareas.
- Puertas: evidencia verificable, calidad de fuentes, correspondencia, estado documental, trazabilidad y referencias.

## Comprobaciones satisfactorias

- Existen diez notas críticas, una para cada fuente académica central F-002 a F-011.
- Las siete fuentes trabajadas en este ciclo tienen propósito, método, aportes, límites, uso admisible, uso no admisible, ubicación y decisión.
- F-002, F-003, F-005 y F-006 tienen PDF conservado; F-007 tiene texto completo XML; F-008 y F-009 registran acceso completo HTML y procedencia.
- F-003 explicita la omisión “XX” del artículo y prohíbe reutilizar sus conteos bibliométricos.
- F-007 prohíbe comparar errores de contextos heterogéneos como un ranking.
- Las fuentes agregadas, hoteleras o de destino no se presentan como validación de turistas por salida.
- La lista de referencias mantiene nueve entradas y no incorpora fuentes antes de que sean citadas en el Capítulo II.

## Hallazgos

### H-01 — IMPORTANTE — F-004 sin puntuación compatible

La nota F-004 contiene una valoración cualitativa, pero no aplica los cinco criterios con puntuación de 0 a 2 ni un total sobre 10. Por ello, la afirmación de que las diez fuentes completaron la valoración uniforme todavía no es verificable.

**Criterio afectado:** RE-207 y criterio de aceptación sobre valoración proporcional de calidad.

**Corrección requerida:** convertir la valoración de F-004 al formato numérico vigente sin alterar sus límites de uso.

### H-02 — IMPORTANTE — Estado aprobado reutilizado después de modificar el entregable

`evidence/core-source-selection.md` mantiene `AUDITORÍA FINAL APROBADA`, aunque su contenido fue modificado para afirmar que las diez fuentes ya tienen texto completo y nota crítica. La aprobación anterior correspondía solo a la política y preselección, no al cierre actual.

**Criterio afectado:** ciclo SDD y correspondencia entre estado y evidencia.

**Corrección requerida:** restablecer el estado a `AUDITADO — CORRECCIÓN REQUERIDA` y aprobar nuevamente solo después de la auditoría final de este ciclo.

### H-03 — MENOR — Evidencia de acceso HTML no conserva archivo local

F-008 y F-009 fueron revisadas mediante páginas completas públicas, pero no tienen copia local. La nota registra procedencia y DOI, por lo que siguen siendo recuperables; no obstante, el acceso futuro puede cambiar.

**Criterio afectado:** reproducibilidad proporcional de la evidencia.

**Corrección recomendada:** mantener el URL/DOI y señalar explícitamente que no existe copia local, sin bloquear su inclusión.

## Dictamen

`AUDITADO — CORRECCIÓN REQUERIDA`.

No hay hallazgos críticos. Deben cerrarse H-01 y H-02 antes de aprobar; H-03 debe quedar explícitamente documentado.
