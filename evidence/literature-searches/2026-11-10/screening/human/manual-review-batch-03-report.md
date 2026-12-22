# Cribado humano de registros `manual-review` — lote MR-03

## Estado

`CONSTRUIDO` — 2026-11-12. Subfase 2B de T-205; lote 3 de 4.

## Resultado

| Decisión | Registros | Proporción |
|---|---:|---:|
| `include-mapping` | 22 | 56,4 % |
| `exclude` | 16 | 41,0 % |
| `full-text-review` | 1 | 2,6 % |
| **Total** | **39** | **100 %** |

Las inclusiones cubren pronóstico turístico, análisis de imágenes y sentimiento, BI, visualización, big data, IA, CRM, sistemas de recomendación, digitalización, costos, productos y cadenas de operadores. `include-mapping` conserva pertinencia temática, pero no acredita lectura completa ni selección dentro de las diez referencias finales.

## Exclusiones

| Motivo controlado | Registros |
|---|---:|
| `outside-analytic-scope` | 11 |
| `tourism-incidental` | 5 |
| **Total** | **16** |

Las exclusiones comprenden estudios de patrimonio, turismo religioso, educación ambiental, liderazgo, blogs, lenguaje de guías y sostenibilidad sin relación suficiente con el problema. Cinco registros describen modelos o visualizaciones genéricas sin aplicación turística verificable.

## Caso pendiente de texto o resumen

W4405142721 permanece como `full-text-review`. Su título identifica un modelo dinámico de panel y frecuencia mixta, pero no declara turismo y no existe resumen que permita verificar el dominio.

## Controles del lote

- MR-03 coincide exactamente con los 39 identificadores asignados en el índice.
- Los metadatos transcritos coinciden con la tabla provisional preservada.
- Cada fila tiene decisión, explicación y base de revisión.
- Las 16 exclusiones usan motivos controlados.
- La tabla provisional original no fue modificada.

## Evidencia

- Entrada: `../title-abstract-provisional-screening.csv`.
- Índice: `manual-review-batch-index.csv`.
- Decisiones: `manual-review-batch-03.csv`.
- Integridad: `manual-review-batch-03-manifest.csv`.

## Pendiente

T-205 continúa abierta. Resta el lote MR-04 con 39 registros `manual-review`, seis casos `full-text-review` acumulados, 553 `mapping-candidate` y 18 candidatos regionales.

