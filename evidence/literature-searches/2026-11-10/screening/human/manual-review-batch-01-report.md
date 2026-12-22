# Cribado humano de registros `manual-review` — lote MR-01

## Estado

`CONSTRUIDO` — 2026-11-12. Subfase 2B de T-205; lote 1 de 4.

## Resultado

| Decisión | Registros | Proporción |
|---|---:|---:|
| `include-mapping` | 20 | 51,3 % |
| `exclude` | 13 | 33,3 % |
| `full-text-review` | 4 | 10,3 % |
| `duplicate` | 2 | 5,1 % |
| **Total** | **39** | **100 %** |

Las inclusiones cubren pronóstico de demanda y ocupación, anticipación de reservas, revenue management, cadenas y paquetes turísticos, analítica visual o textual y soporte informativo para decisiones. `include-mapping` no significa lectura completa ni ingreso al núcleo máximo de diez referencias.

## Resolución de duplicados

- DG-003: se conservó W4411445278 como versión de revisión y se excluyó por `tourism-incidental`; W4411884924 quedó como `duplicate` de esa versión. El trabajo no se contabilizará en el corpus de mapeo.
- DG-002: se incluyó W7162771528 y W7164803659 quedó como `duplicate` de la versión conservada.

La selección de la versión conservada sirve para evitar doble contabilización y no constituye por sí sola una valoración de calidad editorial.

## Exclusiones

| Motivo controlado | Registros |
|---|---:|
| `outside-analytic-scope` | 11 |
| `tourism-incidental` | 1 |
| `wrong-document-type` | 1 |
| **Total** | **13** |

Se excluyeron investigaciones sobre educación, patrimonio y experiencia religiosa, contratos hoteleros, impacto macroeconómico territorial, seguridad del visitante, narrativas de marketing y otros temas sin vínculo suficiente con los núcleos analíticos delimitados.

## Casos pendientes de texto o resumen

Cuatro registros permanecen como `full-text-review`: determinantes de reserva anticipada, decisiones temporales de reserva, relación entre Google Trends y realidad, e interoperabilidad hotelera. Sus títulos son potencialmente pertinentes, pero la ausencia de resumen impide una decisión responsable.

## Controles del lote

- El índice contiene 156 identificadores únicos distribuidos en cuatro lotes de 39.
- MR-01 coincide exactamente con sus 39 identificadores asignados.
- Cada fila tiene decisión, explicación y base de revisión.
- Cada exclusión y duplicado usa un motivo controlado.
- Los dos duplicados referencian un identificador conservado presente en el lote.
- La tabla provisional original no fue modificada.

## Evidencia

- Entrada: `../title-abstract-provisional-screening.csv`.
- Índice: `manual-review-batch-index.csv`.
- Decisiones: `manual-review-batch-01.csv`.
- Integridad: `manual-review-batch-01-manifest.csv`.

## Pendiente

T-205 continúa abierta. Restan 117 registros `manual-review` de MR-02 a MR-04, los cuatro casos `full-text-review` de este lote, 553 `mapping-candidate` y 18 candidatos regionales.

