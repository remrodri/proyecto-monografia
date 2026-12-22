# Tareas — SPEC 002

- [x] **T-201. Preparar el borrador de la SPEC 002 y su plan.**
  - Relación: RA-201 a RA-211.
  - Evidencia: `spec.md` y `plan.md`.

- [x] **T-202. Resolver los parámetros del protocolo de búsqueda.**
  - Relación: RA-201, RA-207, RA-208; RE-202.
  - Evidencia: `evidence/literature-search-protocol.md` y `evidence/literature-access-policy.md`.
  - Resultado: plataformas, cadenas, periodo, idiomas, tipos documentales y fecha de corte definidos.

- [x] **T-203. Crear los instrumentos de registro.**
  - Relación: RE-201 a RE-205.
  - Evidencia: bitácora, corpus CSV, matriz conceptual y `evidence/source-notes/TEMPLATE.md`.
  - Resultado: instrumentos creados con F-004 como primer registro verificado.

- [x] **T-204. Ejecutar y documentar las búsquedas.**
  - Relación: RA-201, RA-202; RE-202.
  - Evidencia: pilotos Crossref, recuperación definitiva OpenAlex y `evidence/literature-searches/2026-11-11/regional/` para SciELO/Redalyc.
  - Resultado: todas las familias y búsquedas regionales ejecutadas y documentadas; auditoría final aprobada.
  - Hecho cuando: cada consulta tiene fecha, plataforma, cadena y cantidad recuperada.

- [x] **T-205. Depurar y seleccionar el corpus.**
  - Relación: RA-202, RA-205, RA-207, RA-208; RE-203, RE-207.
  - Resultado: los 735 OpenAlex quedaron resueltos en 595 inclusiones de mapeo, 138 exclusiones y 2 duplicados; los 49 regionales, en 12 inclusiones, 35 exclusiones y 2 duplicados de OpenAlex. MC-01 a MC-08 recomponen exactamente los 553 candidatos. El corpus de síntesis quedó congelado con F-001, F-016 y ocho fuentes académicas, todas con nota crítica y valoración de calidad. Ninguna decisión académica final fue automatizada.
  - Evidencia: `evidence/literature-searches/2026-11-12/corpus-final/`, decisiones por lote y auditoría final global.
  - Hecho cuando: duplicados y exclusiones están documentados, cada fuente seleccionada tiene valoración de calidad y el corpus final es verificable.

- [x] **T-206. Elaborar resultados bibliométricos reproducibles.**
  - Relación: RA-202, RA-209; RE-204.
  - Evidencia: `evidence/bibliometric-results/README.md`, tablas CSV, manifiesto de entradas y script reproducible.
  - Resultado: flujo 744 → 738 → 735 conciliado; distribuciones y límites documentados; auditoría final aprobada.
  - Hecho cuando: cada cifra, tabla o gráfico puede rastrearse al corpus y a su cálculo.

- [x] **T-207. Construir la matriz conceptual y las notas de lectura.**
  - Relación: RA-203 a RA-211; RE-201, RE-205 y RE-206.
  - Evidencia: notas críticas para todas las fuentes del núcleo y `evidence/concept-source-matrix.md` con 26 afirmaciones controladas.
  - Resultado: auditoría final aprobada; cada afirmación relevante tiene evidencia, objetivo, sección, uso previsto y límite.
  - Hecho cuando: cada concepto y afirmación relevante tiene fuente, objetivo y uso previsto.

- [x] **T-208. Redactar el Capítulo II.**
  - Relación: RA-201 a RA-211.
  - Resultado: versión 1.0 con 2.1 Bibliometría, 2.2 Marco conceptual y 2.3 Marco específico; 4164 palabras y dos tablas reproducibles.
  - Hecho cuando: 2.1, 2.2 y 2.3 están completos y conectados con el problema y los objetivos.

- [x] **T-209. Conciliar citas y referencias.**
  - Relación: RA-205, RA-206; RE-206.
  - Resultado: diez fuentes citadas y diez referencias, sin elementos huérfanos en ningún sentido.
  - Hecho cuando: no existen citas sin referencia ni referencias sin uso.

- [x] **T-210. Ejecutar la auditoría inicial.**
  - Relación: criterios de aceptación de la SPEC 002.
  - Evidencia: `audits/chapter-02-initial-audit-2026-11-12.md`.
  - Hecho cuando: existe un informe de solo lectura con hallazgos y dictamen.

- [x] **T-211. Corregir los hallazgos que correspondan.**
  - Relación: informe de auditoría inicial.
  - Resultado: no se requirieron correcciones; constancia en `evidence/chapter-02-corrections.md`.
  - Hecho cuando: cada hallazgo corregido tiene evidencia y los pendientes están justificados.

- [x] **T-212. Ejecutar la auditoría final y aprobar.**
  - Relación: todos los requisitos.
  - Evidencia: `audits/chapter-02-final-audit-2026-11-12.md`; dictamen `AUDITORÍA FINAL APROBADA`.
  - Hecho cuando: no quedan hallazgos críticos ni importantes y se registra el dictamen final.

