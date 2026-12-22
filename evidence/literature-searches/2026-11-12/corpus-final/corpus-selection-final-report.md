# Cierre de depuración y selección del corpus — T-205

## Estado

`CONSTRUIDO` — 2026-11-12.

## Flujo consolidado

### OpenAlex

| Capa de revisión | Incluidos en mapeo | Excluidos | Duplicados | Total |
|---|---:|---:|---:|---:|
| Baja evidencia | 14 | 12 | 0 | 26 |
| Revisión manual, incluida la resolución externa | 96 | 58 | 2 | 156 |
| Candidatos de mapeo MC-01 a MC-08 | 485 | 68 | 0 | 553 |
| **Total OpenAlex** | **595** | **138** | **2** | **735** |

### Búsquedas regionales

| Decisión | Registros |
|---|---:|
| Incluidos en mapeo | 12 |
| Excluidos | 35 |
| Duplicados de OpenAlex | 2 |
| **Total regional** | **49** |

Las vertientes no se suman como si fueran una única base bibliográfica: dos resultados regionales ya están representados en OpenAlex. Considerando las decisiones de descubrimiento, existen 607 inclusiones de mapeo de procedencia registrada; esta cifra no equivale a 607 referencias utilizadas en el manuscrito.

## Lotes MC-05 a MC-08

| Lote | Incluidos | Excluidos | Total |
|---|---:|---:|---:|
| MC-05 | 59 | 10 | 69 |
| MC-06 | 61 | 8 | 69 |
| MC-07 | 53 | 16 | 69 |
| MC-08 | 54 | 16 | 70 |
| **Subtotal** | **227** | **50** | **277** |

Cada decisión conserva identificador, título, metadatos, base de revisión, explicación individual y, cuando corresponde, motivo controlado. La inclusión significa pertinencia para el mapeo amplio; no implica lectura completa ni ingreso automático a la bibliografía final.

## Corpus de síntesis congelado

El corpus de síntesis mantiene el máximo de diez fuentes: F-001, F-002, F-005, F-007, F-010, F-011, F-012, F-014, F-015 y F-016. Las diez cuentan con nota crítica y valoración de calidad; dos son oficiales y ocho académicas, de las cuales cinco pertenecen a 2021–2026.

## Relación con T-206

No se recalculan las tablas ya aprobadas de T-206 porque describen de forma explícita el corpus de descubrimiento OpenAlex depurado de 735 registros, no el subconjunto posterior de inclusión humana. La sección 2.1 deberá distinguir ese universo bibliométrico del flujo de selección final aquí documentado y utilizar 595 inclusiones, 138 exclusiones y 2 duplicados cuando describa el cribado OpenAlex.

## Limitaciones

- La revisión de los lotes se apoyó en título y resumen cuando existía, o en título y metadatos cuando no había resumen.
- Solo las fuentes con nota crítica afirman revisión a texto completo.
- OpenAlex y los resultados visibles de Redalyc no garantizan cobertura mundial exhaustiva.
- El corpus de mapeo no sustituye el juicio crítico ni amplía el máximo de diez referencias del manuscrito.

## Resultado

Los 735 registros OpenAlex y los 49 resultados regionales tienen estado final, sin casos pendientes de texto. El corpus de mapeo y el corpus de síntesis quedan congelados y verificables mediante sus CSV y manifiestos.

