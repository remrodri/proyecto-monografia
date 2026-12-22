# Consolidación del cribado humano — 156 registros `manual-review`

## Estado

`CONSTRUIDO` — 2026-11-12. Subfase 2B de T-205.

## Resultado acumulado

| Decisión | Registros | Proporción |
|---|---:|---:|
| `include-mapping` | 90 | 57,7 % |
| `exclude` | 58 | 37,2 % |
| `full-text-review` | 6 | 3,8 % |
| `duplicate` | 2 | 1,3 % |
| **Total** | **156** | **100 %** |

Los cuatro lotes MR-01 a MR-04 tienen 39 registros cada uno y decisiones humanas separadas de la clasificación provisional. Las 90 inclusiones describen el campo de mapeo y no amplían por sí mismas el núcleo máximo de diez referencias.

## Motivos de exclusión

| Motivo controlado | Registros |
|---|---:|
| `outside-analytic-scope` | 44 |
| `tourism-incidental` | 12 |
| `wrong-document-type` | 2 |
| **Total** | **58** |

## Duplicados

Los dos duplicados corresponden a los conflictos DG-002 y DG-003 resueltos en MR-01. Cada versión duplicada referencia el identificador conservado. DG-002 aporta una versión incluida en mapeo; la versión conservada de DG-003 fue excluida por turismo incidental y su duplicado no se contabiliza.

## Casos pendientes de texto completo

| OpenAlex ID | Título abreviado | Motivo del pendiente |
|---|---|---|
| W2624791719 | Determinants of advanced booking | Título pertinente; falta resumen para conocer dominio y método. |
| W2764059427 | Tourists' temporal booking decisions | Pertinencia visible; falta evidencia para determinar aplicabilidad. |
| W2766682585 | Google Trends and reality | Sin resumen y dominio no confirmado. |
| W2780723616 | Smart hospitality—Interconnectivity and interoperability | Posible aporte arquitectónico no verificable con el título. |
| W4200065819 | A multi-method forecasting algorithm | Método de pronóstico sin dominio turístico confirmado. |
| W4405142721 | Forecast by mixed-frequency dynamic panel model | Método de pronóstico sin dominio turístico confirmado. |

## Reproducibilidad

- `manual-review-batch-index.csv` fija la asignación de los 156 identificadores.
- `manual-review-batch-01.csv` a `manual-review-batch-04.csv` conservan las decisiones y razones individuales.
- `build-manual-review-consolidated.ps1` verifica filas e identificadores únicos y genera `manual-review-human-screening.csv`.
- `manual-review-consolidated-manifest.csv` conserva las huellas SHA-256 del generador, los cuatro lotes y la salida.

## Límites y pendiente

Esta consolidación cierra únicamente la revisión de la categoría provisional `manual-review`. T-205 permanece abierta por los seis textos pendientes, 553 `mapping-candidate` y 18 candidatos regionales. Tampoco actualiza todavía los resultados bibliométricos de T-206.

