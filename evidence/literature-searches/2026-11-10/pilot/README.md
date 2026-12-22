# Informe de búsquedas piloto — 2026-11-10

**Estado:** `AUDITORÍA FINAL APROBADA` el 2026-11-10. Estos resultados no constituyen el corpus definitivo.

## Objetivo

Comprobar la viabilidad y precisión inicial de las familias B1–B7 antes de construir el corpus definitivo.

## Ejecución

- Plataforma ejecutada: Crossref REST API.
- Fecha: 2026-11-10.
- Periodo filtrado: 2015-01-01 a 2026-11-10.
- Tipo: `journal-article`.
- Orden: relevancia descendente.
- Muestra recuperada: primeros 20 registros por familia.
- Evidencia: siete respuestas JSON, resumen CSV, candidatos CSV y candidatos deduplicados.

OpenAlex fue probado primero, pero la búsqueda anónima devolvió limitación temporal por carga y recomendó utilizar una clave gratuita. No se obtuvieron ni registraron resultados parciales de OpenAlex.

## Resultados cuantitativos

| Familia | Total informado por Crossref | Recuperados | Evaluación preliminar |
|---|---:|---:|---|
| B1 — BI y decisiones | 788.037 | 20 | Precisión baja; predominan BI general y trabajos no turísticos |
| B2 — Descriptiva e indicadores | 24.071 | 20 | Precisión baja a media; aparecen dashboards genéricos y algunos trabajos turísticos útiles |
| B3 — Predicción de demanda | 169.921 | 20 | Precisión alta en los primeros resultados; familia prometedora |
| B4 — Curvas de reserva | 23.918 | 20 | Precisión media; los primeros trabajos son pertinentes, luego aparecen estudios de intención de reserva |
| B5 — Operadores y salidas | 21.528 | 20 | Precisión baja; predominan paquetes, regulación y sistemas de reserva sin analítica |
| B6 — Español | 4.211.795 | 20 | Precisión muy baja; la consulta no preservó adecuadamente la combinación conceptual |
| B7 — Portugués | 4.211.968 | 20 | Precisión muy baja; amplia mezcla temática y solapamiento con B6 |

Se recuperaron 140 filas y 129 candidatos únicos. Hubo solapamientos visibles entre B2–B4 y B6–B7.

## Hallazgos metodológicos

1. Los totales informados no representan un corpus elegible y no se utilizarán como resultados bibliométricos.
2. `query.bibliographic` de Crossref resulta útil para localizar candidatos y verificar metadatos, pero el piloto no demostró precisión suficiente para usarlo como única fuente de descubrimiento con estas cadenas.
3. B3 puede conservarse como familia de alta utilidad, aunque deberá filtrarse por unidad, horizonte y variable objetivo.
4. B4 debe exigir términos de curva, ritmo o anticipación de reserva y excluir estudios centrados únicamente en intención de compra.
5. B1, B2 y B5 requieren búsqueda por campos o una plataforma que preserve de forma comprobable los operadores booleanos.
6. B6 y B7 deben ejecutarse en plataformas regionales o con búsquedas más cortas y específicas.
7. Los 129 candidatos quedan en estado `pending-screening`; su presencia en el archivo no implica inclusión.

## Decisión

- Conservar toda la evidencia del piloto.
- No fusionar todavía los candidatos con `evidence/literature-corpus.csv`.
- Mantener Crossref como verificador de DOI y metadatos.
- Utilizar OpenAlex como descubrimiento principal cuando exista una clave gratuita o acceso anónimo estable.
- Ejecutar SciELO y Redalyc para B6 y B7.
- Ajustar la estrategia definitiva mediante un ciclo posterior; el piloto ya superó su auditoría final.

