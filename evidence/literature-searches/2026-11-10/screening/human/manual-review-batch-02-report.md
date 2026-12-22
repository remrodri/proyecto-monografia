# Cribado humano de registros `manual-review` — lote MR-02

## Estado

`CONSTRUIDO` — 2026-11-12. Subfase 2B de T-205; lote 2 de 4.

## Resultado

| Decisión | Registros | Proporción |
|---|---:|---:|
| `include-mapping` | 26 | 66,7 % |
| `exclude` | 12 | 30,8 % |
| `full-text-review` | 1 | 2,6 % |
| **Total** | **39** | **100 %** |

Las inclusiones aportan trabajos sobre pronóstico de demanda, reservas en línea, revenue management, precios dinámicos, sentimiento y huellas digitales, estadística turística, escenarios, cadenas y paquetes turísticos, BI, OLAP y decisiones de operadoras. `include-mapping` no acredita lectura completa ni incorporación a las diez referencias finales.

## Exclusiones

| Motivo controlado | Registros |
|---|---:|
| `outside-analytic-scope` | 9 |
| `tourism-incidental` | 3 |
| **Total** | **12** |

Las exclusiones corresponden principalmente a estudios jurídicos, narrativos, territoriales, de infraestructura, seguridad o adopción tecnológica sin relación suficiente con los núcleos analíticos. Tres registros tratan inundaciones, economía climática o burocracia migratoria y solo presentan una relación incidental o inexistente con turismo.

## Caso pendiente de texto o resumen

W4200065819 permanece como `full-text-review`. Su título presenta un algoritmo de combinación de pronósticos, pero no identifica el dominio turístico y no dispone de resumen que permita confirmar su pertinencia.

## Controles del lote

- MR-02 coincide exactamente con los 39 identificadores asignados en el índice.
- Cada fila tiene decisión, explicación y base de revisión.
- Las 12 exclusiones usan motivos controlados.
- El lote no contiene registros con estado de duplicado pendiente.
- La tabla provisional original no fue modificada.

## Evidencia

- Entrada: `../title-abstract-provisional-screening.csv`.
- Índice: `manual-review-batch-index.csv`.
- Decisiones: `manual-review-batch-02.csv`.
- Integridad: `manual-review-batch-02-manifest.csv`.

## Pendiente

T-205 continúa abierta. Restan 78 registros `manual-review` de MR-03 y MR-04, cinco casos `full-text-review` acumulados de MR-01 y MR-02, 553 `mapping-candidate` y 18 candidatos regionales.

