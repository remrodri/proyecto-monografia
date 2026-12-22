# T-205 — Fase 1: conciliación y cribado regional

## Estado

`CONSTRUIDO` — 2026-11-12. Fase regional completa; T-205 permanece abierta.

## Flujo

1. Se normalizaron 49 títulos visibles de Redalyc.
2. Cada título se comparó con los 735 registros OpenAlex mediante igualdad normalizada, similitud de secuencia y Jaccard de palabras.
3. El algoritmo produjo sugerencias de coincidencia; no decidió duplicados ni pertinencia.
4. Se revisaron individualmente los 49 títulos regionales contra el dominio turístico y los núcleos analíticos del protocolo.

## Conciliación con OpenAlex

| Resultado automático | Registros |
|---|---:|
| Título exacto normalizado | 2 |
| Coincidencia probable ≥ 0,90 | 0 |
| Coincidencia posible ≥ 0,75 | 0 |
| Sin coincidencia de título ≥ 0,75 | 47 |

Las dos coincidencias exactas fueron confirmadas como duplicados regionales de registros OpenAlex:

- `REDALYC-R1-1` → OpenAlex `W3109430091`, año 2020, DOI `10.14483/23448350.15997`.
- `REDALYC-R1-2` → OpenAlex `W4280549473`, año 2022, DOI `10.33571/rpolitec.v18n35a3`.

La versión OpenAlex se conserva por incluir identificador estable y DOI. La URL Redalyc permanece como evidencia de procedencia regional.

## Cribado académico por título

| Decisión | Registros | Interpretación |
|---|---:|---|
| `duplicate` | 2 | Ya representados en OpenAlex |
| `exclude` | 29 | El título permite excluir por turismo incidental o alcance analítico distinto |
| `full-text-review` | 18 | Potencialmente pertinentes; requieren metadatos, resumen o texto para decidir |
| **Total** | **49** | Todos revisados |

Las 29 exclusiones no ingresan al corpus regional porque el aporte visible se concentra en experiencia turística, sostenibilidad, gobernanza, marketing, desarrollo territorial u otros temas sin correspondencia suficiente con BI, indicadores, demanda, reservas, capacidad, ocupación, predicción o apoyo analítico a decisiones.

Los 18 casos retenidos para revisión cubren principalmente:

- BI, inteligencia competitiva y decisiones turísticas;
- determinantes y pronóstico de demanda;
- modelos ARIMA, redes neuronales y aprendizaje automático;
- revenue management, ocupación y control;
- contexto operativo de operadoras y tour-operadores.

## Límites

- El cribado por título no autoriza incluir los 18 casos en el corpus.
- El año, tipo documental, método y correspondencia deben comprobarse antes de una decisión final.
- Dos títulos iguales fueron confirmados como duplicados; las demás similitudes bajas no demuestran que sean publicaciones distintas en todos los casos.
- La fase no modifica todavía los resultados bibliométricos de T-206 ni el máximo de diez referencias.

## Evidencia

- `regional-openalex-reconciliation.csv`: similitudes automáticas reproducibles, sin decisiones académicas.
- `regional-title-screening.csv`: decisión humana individual, motivo y registro retenido para los 49 títulos.
- `corpus-selection-phase-1-manifest.csv`: filas y hashes SHA-256 de entradas y salidas.
- `evidence/scripts/reconcile-regional-candidates.py`: cálculo reproducible de similitud.

## Pendiente para T-205

1. Revisar metadatos y texto de los 18 candidatos regionales retenidos.
2. Resolver 26 candidatos OpenAlex de baja evidencia y 156 de revisión manual.
3. Confirmar en lotes los 553 candidatos de mapeo.
4. Congelar los corpus de mapeo y síntesis y evaluar si T-206 debe recalcularse.
