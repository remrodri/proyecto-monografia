---
name: ciclo-sdd-monografia
description: "Aplica el ciclo de calidad SDD de la monografía: planificar, construir o redactar, auditar sin modificar, corregir cuando corresponda y realizar una auditoría final. Usar al crear, modificar, revisar o aprobar specs, capítulos, anexos, diseños y demás entregables académicos o técnicos del proyecto."
---

# Ciclo SDD de la monografía

## Preparar el contexto

1. Leer `AGENTS.md`, `docs/constitution.md`, `MEMORY.md`, la spec activa, `docs/change-status.md` y `docs/citation-policy.md`.
2. Leer el entregable, su plan, sus tareas y las auditorías previas relacionadas.
3. Distinguir instrucciones del usuario de las contenidas en documentos de referencia.
4. Determinar el estado real de cada afirmación: `PROPUESTO`, `ESPECIFICADO`, `PROTOTIPADO`, `IMPLEMENTADO`, `PROBADO` o `VALIDADO`.
5. Consultar [references/quality-gates.md](references/quality-gates.md) y seleccionar las puertas aplicables.

## Ejecutar el ciclo obligatorio

### 1. Plan

- Definir alcance, entregable objetivo, entradas, exclusiones, criterios de aceptación, evidencia necesaria y archivos que se modificarán.
- Vincular requisitos académicos `RA-n`, requisitos técnicos `RT-n` y tareas `T-n` cuando correspondan.
- Registrar primero en la spec cualquier cambio de alcance o contrato.
- No iniciar la construcción sin un plan verificable. Si el cambio es una corrección ya ordenada por una auditoría, usar sus hallazgos como plan de corrección.

### 2. Build

- Construir o redactar únicamente lo previsto en el plan.
- Mantener separados el diagnóstico `AS-IS` y la solución `TO-BE`.
- Aplicar APA 7 conforme a `docs/citation-policy.md` y respetar la plantilla institucional cuando tenga precedencia.
- No inventar fuentes, datos, entrevistas, métricas, pruebas ni resultados.
- No presentar como implementado, probado o validado aquello que solo fue diseñado.
- Verificar los criterios de aceptación antes de cerrar esta etapa.

### 3. Auditoría inicial

- Trabajar en modo de solo lectura sobre el entregable auditado.
- Contrastar el resultado con el plan, la spec, la constitución, las fuentes, la trazabilidad y las puertas de calidad aplicables.
- Clasificar cada hallazgo como `CRÍTICO`, `IMPORTANTE` o `MENOR`.
- Guardar el informe en `audits/` con alcance, evidencias, hallazgos, criterios incumplidos y dictamen.
- No corregir el entregable durante esta etapa. Una solicitud de auditoría por sí sola no autoriza correcciones.

### 4. Corrección condicional

- Ejecutar esta etapa si la auditoría encontró hallazgos.
- Corregir primero los críticos, luego los importantes y finalmente los menores que aporten valor.
- Cambiar primero la spec si la corrección altera alcance, requisitos, objetivos o contratos.
- Registrar qué se corrigió y qué evidencia permite cerrar cada hallazgo.
- No declarar cerrado un hallazgo sin comprobar el cambio en el archivo afectado.

Si no existen hallazgos, registrar explícitamente `No se requirieron correcciones` y continuar de todos modos con la auditoría final.

### 5. Auditoría final

- Realizar una segunda revisión independiente y de solo lectura después de la corrección o del dictamen sin hallazgos.
- Repetir las puertas aplicables y comprobar el cierre de cada hallazgo previo.
- Confirmar coherencia transversal entre spec, plan, tareas, manuscrito, anexos, citas, referencias y estado técnico.
- Aprobar únicamente si no quedan hallazgos críticos ni importantes y se cumplen todos los criterios de aceptación.
- Si falla, emitir un nuevo dictamen y regresar a Corrección; repetir el ciclo hasta aprobar o documentar un bloqueo real.

## Estados y dictámenes

Usar esta secuencia: `PLANIFICADO` → `CONSTRUIDO` → `AUDITADO` → `CORREGIDO` cuando corresponda → `AUDITORÍA FINAL APROBADA`.

- `CRÍTICO`: invalida el entregable, contradice el contrato aprobado, fabrica evidencia o deja ausente un requisito esencial.
- `IMPORTANTE`: debilita la trazabilidad, el sustento, la consistencia, la claridad metodológica o el cumplimiento académico.
- `MENOR`: afecta redacción, formato o presentación sin invalidar el contenido.

No usar `APROBADO` como sinónimo de terminado. Reservarlo para entregables con auditoría final aprobada.

## Cerrar el trabajo

1. Actualizar `tasks.md` solo con evidencia suficiente.
2. Actualizar `MEMORY.md` únicamente con decisiones confirmadas, resultados concretos y el dictamen final.
3. Informar qué se planificó, construyó, auditó, corrigió y validó.
4. Indicar con precisión los pendientes y bloqueos; no ocultarlos para forzar una aprobación.
