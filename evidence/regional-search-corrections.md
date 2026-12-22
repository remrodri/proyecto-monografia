# Correcciones de búsquedas regionales — T-204

## Estado

`CORREGIDO` — 2026-11-11.

| Hallazgo | Corrección | Evidencia |
|---|---|---|
| H-204-01 — IMPORTANTE | Se añadió `SCIELO-CONTROL` como ejecución independiente con consulta, conteo y URL. | `regional-search-executions.csv` contiene 10 búsquedas y 1 control; informe y bitácora conciliados. |
| H-204-02 — MENOR | Se declaró que la hora exacta no fue preservada y se mantuvo únicamente la fecha verificable. | Informe regional y bitácora sin hora inventada. |
| H-204-03 — IMPORTANTE | Se actualizó el estado de la SPEC 002 para reflejar el avance real de T-204, T-206 y T-207 y el pendiente T-205. | Cabecera de `spec.md` conciliada sin alterar requisitos ni alcance. |

La corrección no altera los cinco conteos SciELO ni los cinco conteos Redalyc, y no incorpora automáticamente candidatos al corpus.
