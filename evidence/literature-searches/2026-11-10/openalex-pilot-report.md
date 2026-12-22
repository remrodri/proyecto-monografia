# Informe del piloto OpenAlex — versiones v1 a v6

## Estado

`AUDITORÍA FINAL APROBADA` el 2026-11-10.

## Propósito

Evaluar y ajustar las familias B1–B7 utilizando la búsqueda booleana de OpenAlex antes de recuperar el corpus definitivo.

## Seguridad y acceso

- Se utilizó una clave proporcionada por el autor únicamente como encabezado de autorización.
- La clave no se almacenó en scripts, JSON, CSV, Markdown ni archivos de configuración.
- El registro `openalex-pilot-executions.csv` conserva consultas, filtros, fechas, conteos y archivos, pero no credenciales.
- Se recomienda rotar la clave porque fue compartida en la conversación.

## Evolución

### v1 — búsqueda amplia

Se ejecutaron B1–B7 sobre título, resumen, texto completo y palabras clave. Se recuperaron 175 filas y 163 candidatos únicos. B3 y B4 fueron pertinentes; B1, B5 y B7 conservaron demasiado ruido.

### v2 — título y resumen

Se restringieron las siete familias a título y resumen. B1–B4 mejoraron, pero B5 siguió mezclando gestión general de operadores y B7 mezcló idiomas.

### v3 — operadores e idiomas

Se retiró `booking` como término general de B5 y se aplicaron filtros `language:es` y `language:pt` a B6 y B7. Los idiomas quedaron correctos, pero B7 permaneció conceptualmente amplia.

### v4 — especialización B5 y B7

B5 se limitó a pronóstico, analítica y apoyo a decisiones en operadores o salidas. B7 se limitó a inteligencia de negocios o previsión de demanda turística. B7 quedó con cuatro resultados, lo que obliga a complementar la cobertura regional con SciELO y Redalyc.

### v5 — especialización B1 y B2

B1 se centró en BI turística/hospitalaria y apoyo a planificación turística, reduciéndose a 175 resultados. B2 continuó amplia.

### v6 — dashboards turísticos

B2 se limitó a frases específicas de dashboard turístico y quedó en 20 resultados recuperables y cribables.

## Configuración seleccionada para la búsqueda definitiva

| Familia | Versión elegida | Alcance OpenAlex | Total informado |
|---|---|---|---:|
| B1 | v5 | Título y resumen | 175 |
| B2 | v6 | Título y resumen | 20 |
| B3 | v2 | Título y resumen | 351 |
| B4 | v2 | Título y resumen | 51 |
| B5 | v4 | Título y resumen | 121 |
| B6 | v3 | Título y resumen; idioma español | 21 |
| B7 | v4 | Título y resumen; idioma portugués | 4 |

La suma bruta es 743 registros antes de deduplicación. No representa el corpus final: los resultados deberán recuperarse completos, deduplicarse y cribarse por título y resumen.

## Decisiones

- OpenAlex queda propuesto como fuente principal de descubrimiento para B1–B7.
- Crossref verificará DOI y metadatos de las fuentes preseleccionadas.
- SciELO y Redalyc complementarán B6 y B7.
- La posición por relevancia no será un criterio de inclusión.
- No se limitará el corpus definitivo a los primeros 25; se paginarán todos los resultados de las versiones elegidas.
- La disponibilidad abierta informada por OpenAlex deberá comprobarse antes de registrar texto completo revisado.

## Evidencia

- `openalex-pilot-executions.csv`: 22 ejecuciones trazables.
- Carpetas `openalex-pilot` y `openalex-pilot-v2` a `openalex-pilot-v6`.
- Script reproducible `evidence/scripts/run-openalex-pilot.ps1`.
- Auditoría inicial `audits/openalex-pilot-audit-2026-11-10.md`.

