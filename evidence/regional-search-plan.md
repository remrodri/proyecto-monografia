# Plan de búsquedas regionales — T-204

## Estado

`PLANIFICADO` — 2026-11-11.

## Objetivo

Completar la cobertura regional prevista en el protocolo mediante búsquedas verificables en SciELO y Redalyc, conservando los bloques conceptuales de B1–B7 y evitando interpretar los resultados como cobertura exhaustiva de América Latina.

## Alcance

- Plataformas: buscadores web oficiales de SciELO y Redalyc.
- Fecha de ejecución: 2026-11-11.
- Periodo de interés para el cribado: 2015–2026.
- Idiomas: español y portugués; se admitirán registros en inglés publicados por revistas regionales.
- Tipos de interés: artículos y revisiones; los conteos informados por la plataforma pueden incluir otros tipos si el buscador no permite aplicar el filtro de forma reproducible, situación que se declarará.
- Esta etapa identifica candidatos regionales. No decide su inclusión en el corpus de síntesis ni modifica automáticamente las diez referencias finales.

## Consultas adaptadas

| ID | Bloques del protocolo | Cadena literal |
|---|---|---|
| R1 | B1, B6, B7 | `("inteligencia de negocios" OR "inteligência de negócios" OR "business intelligence") AND (turismo OR tourism)` |
| R2 | B2, B6 | `(dashboard OR tablero OR painel) AND (turismo OR tourism)` |
| R3 | B3, B6, B7 | `("pronóstico de demanda" OR "previsión de demanda" OR "previsão de demanda" OR "tourism demand forecasting") AND (turismo OR tourism)` |
| R4 | B4 | `("curva de reservas" OR "curva de reserva" OR "booking curve" OR "reserva anticipada") AND (turismo OR hotel OR travel)` |
| R5 | B5 | `("operador turístico" OR "operadora de turismo" OR "operador de turismo" OR "tour operator") AND (analítica OR analytics OR pronóstico OR previsão OR forecasting)` |

Las cadenas se introducirán literalmente cuando el buscador admita operadores. Si una plataforma no interpreta correctamente una expresión, se registrará la adaptación realmente ejecutada sin sustituir ni ocultar el intento previo.

## Evidencia prevista

- Una fila por ejecución en un CSV regional con plataforma, consulta, filtros, conteo informado, URL final, observación y estado.
- Captura textual de los resultados visibles o, cuando la plataforma no permita exportar, registro manual verificable de conteo y primeros resultados.
- Un informe de ejecución con limitaciones y candidatos que requieran revisión en T-205.
- Actualización de la bitácora general sin sobrescribir búsquedas anteriores.

## Criterios de aceptación

- **RA-201 / RA-202:** cada ejecución conserva plataforma, fecha, cadena literal y conteo o bloqueo observado.
- **RE-202:** la búsqueda puede repetirse desde la cadena y el buscador registrados.
- Las diez ejecuciones planificadas —cinco por plataforma— tienen evidencia o un bloqueo técnico explícito y verificable.
- Los resultados regionales se mantienen separados del corpus OpenAlex hasta su deduplicación y cribado en T-205.
- La auditoría final no deja hallazgos críticos ni importantes abiertos.

## Exclusiones

- No usar conteos estimados de buscadores generales como tamaño del corpus regional.
- No fabricar conteos cuando una plataforma no los informa.
- No descargar ni declarar revisados textos completos durante T-204.
- No cerrar T-205 ni actualizar la bibliometría hasta deduplicar y cribar los candidatos regionales.
