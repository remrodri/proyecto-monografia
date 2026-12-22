# Búsquedas regionales SciELO y Redalyc — T-204

## Estado

`CONSTRUIDO` — 2026-11-11.

## Método

Se ejecutaron las cinco adaptaciones R1–R5 definidas en `evidence/regional-search-plan.md` en los buscadores oficiales de SciELO y Redalyc. Las cadenas conservaron los bloques de inteligencia de negocios, dashboards, pronóstico de demanda, reservas y operadores turísticos de B1–B7. Además, se registró una consulta de control positiva en SciELO.

No se aplicó automáticamente el periodo 2015–2026 porque los resultados de las plataformas no ofrecieron el mismo mecanismo de filtrado reproducible durante la ejecución. El periodo y el tipo documental se aplicarán registro por registro en T-205. Por ello, los conteos son cantidades informadas por cada buscador antes del cribado, no publicaciones incluidas.

## Resultados de las ejecuciones

| Ejecución | Plataforma | Bloque | Resultados informados | Muestra registrada | Observación |
|---|---|---|---:|---:|---|
| SCIELO-R1 | SciELO | BI y turismo | 0 | 0 | Combinación exacta sin resultados |
| SCIELO-R2 | SciELO | Dashboard y turismo | 0 | 0 | Combinación exacta sin resultados |
| SCIELO-R3 | SciELO | Pronóstico de demanda turística | 0 | 0 | Combinación exacta sin resultados |
| SCIELO-R4 | SciELO | Reservas y anticipación | 0 | 0 | Combinación exacta sin resultados |
| SCIELO-R5 | SciELO | Operadores y analítica | 0 | 0 | Combinación exacta sin resultados; `tourism` como control informó 63 |
| SCIELO-CONTROL | SciELO | Control de funcionamiento | 63 | 0 | No integra el corpus; demuestra respuesta del buscador a una consulta amplia |
| REDALYC-R1 | Redalyc | BI y turismo | 183 | 10 | Primera página preservada |
| REDALYC-R2 | Redalyc | Dashboard y turismo | 1263 | 10 | Consulta muy amplia: `painel` recupera también datos en panel |
| REDALYC-R3 | Redalyc | Pronóstico de demanda turística | 95 | 10 | Varios títulos directamente pertinentes |
| REDALYC-R4 | Redalyc | Reservas y anticipación | 9 | 9 | Conjunto pequeño, pertinencia mayormente indirecta |
| REDALYC-R5 | Redalyc | Operadores y analítica | 340 | 10 | Amplio y con coincidencias parciales |

La suma de 1890 resultados informados por Redalyc **no representa registros únicos**: las consultas se solapan y el buscador realiza recuperación a texto completo. No se incorpora ese total al tamaño del corpus bibliométrico.

## Evidencia conservada

- `regional-search-executions.csv`: diez búsquedas planificadas y una consulta de control, con cadena literal, URL, filtros, conteo y observación.
- `redalyc-first-page-candidates.csv`: 49 resultados visibles de las primeras páginas, todavía con estado `pending`.
- `manifest-sha256.csv`: filas y hashes de las dos exportaciones manuales verificadas.

Los candidatos visibles incluyen trabajos regionales sobre BI turística, pronóstico de demanda, modelos ARIMA, aprendizaje automático, operadoras y revenue management. La presencia en la primera página no implica inclusión, lectura completa ni calidad suficiente.

## Límites

- SciELO informó cero para las cinco combinaciones exactas, aunque la consulta de control `tourism` devolvió 63; esto sugiere baja cobertura de las combinaciones o diferencias de sintaxis, no ausencia mundial o regional de literatura.
- Redalyc interpreta las expresiones con búsqueda amplia a texto completo; los conteos contienen ruido y coincidencias bibliográficas internas.
- No se exportó el universo completo de Redalyc. Se preservaron conteos y primeras páginas para priorizar el cribado en T-205.
- No se deben sumar estos conteos al corpus OpenAlex ni recalcular T-206 antes de deduplicar por DOI, título, año y autor.
- La búsqueda regional complementa, pero no sustituye, la fuente base reproducible de OpenAlex.
- La hora exacta no fue preservada durante la interacción; se conserva la fecha verificable 2026-11-11 sin inventar una precisión inexistente.

## Próximo uso

T-205 deberá deduplicar los 49 candidatos visibles contra los 735 registros OpenAlex, excluir los resultados fuera de periodo o alcance y justificar cualquier incorporación regional al corpus de síntesis. Se priorizarán inicialmente R1, R3 y los resultados de R5 directamente vinculados con operadoras.
