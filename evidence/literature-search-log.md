# Bitácora de búsquedas — SPEC 002

## Instrucciones

Registrar una fila por ejecución. La cadena debe copiarse literalmente como fue utilizada. No reemplazar resultados anteriores: una repetición se registra como una nueva ejecución.

| ID | Fecha y hora | Plataforma | Familia | Cadena literal | Filtros | Resultados informados | Registros recuperados | Archivo/evidencia | Observaciones |
|---|---|---|---|---|---|---:|---:|---|---|
| SEED-001 | 2026-11-10 | Fuente aportada por el autor | Semilla previa | No aplica | Texto completo | 1 | 1 | `evidence/source-notes/F-004-vajirakachorn-chongwatpol-2017.md` | F-004 fue identificada antes del protocolo y se incorpora como fuente semilla, no como resultado de una búsqueda definitiva |
| PILOT-OA-001 | 2026-11-10 | OpenAlex API | B1 | Cadena B1 del protocolo | 2015-01-01 a 2026-11-10; article/review; 5 resultados solicitados | — | 0 | Mensaje de limitación observado durante la ejecución | Búsqueda anónima limitada temporalmente por carga; la API recomendó una clave gratuita; sin resultados incorporados |
| PILOT-OA-V1-V6 | 2026-11-10 | OpenAlex API | B1–B7 | Versiones v1 a v6 | Periodo 2015-01-01 a 2026-11-10; article/review; alcance y lenguaje según versión | Ver detalle | 517 | `literature-searches/2026-11-10/openalex-pilot-executions.csv` | 22 ejecuciones; ajuste iterativo documentado; ninguna credencial almacenada |
| OA-DEF-001 | 2026-11-10 | OpenAlex API | B1–B7 | Versiones aprobadas B1 v5, B2 v6, B3 v2, B4 v2, B5 v4, B6 v3, B7 v4 | 2015-01-01 a 2026-11-10; article/review; título y resumen; idioma en B6/B7 | 744 | 744 | `literature-searches/2026-11-10/openalex-definitive/` | Recuperación completa paginada; 738 después de primera deduplicación; pendiente depuración secundaria y cribado |
| CORE-010 | 2026-11-10 | Sitio de la revista | Rastreo y selección dirigida | Revisión de BI en organizaciones turísticas | Texto completo; acceso abierto | 1 | 1 | `source-files/F-010-ibrahim-handayani-2022.pdf` | F-010 seleccionada para cubrir funciones y problemas de BI; nota crítica disponible |
| CORE-011 | 2026-11-10 | Sitio editorial | Rastreo y selección dirigida | Plataforma BI para análisis turístico | Texto completo; acceso abierto | 1 | 1 | `source-files/F-011-bustamante-sebastia-onaindia-2020.pdf` | F-011 seleccionada para cubrir arquitectura e integración web; nota crítica disponible |
| CORE-002 | 2026-11-10 | Copia pública del autor | Selección dirigida | BI y big data en turismo y hospitalidad | Texto completo; versión aceptada | 1 | 1 | `source-files/F-002-mariani-et-al-2018.pdf` | F-002 revisada y valorada 9/10 |
| CORE-003 | 2026-11-10 | Redalyc | Selección regional dirigida | BI, SIG y decisiones turísticas | Texto completo; acceso abierto | 1 | 1 | `source-files/F-003-barrera-narvaez-et-al-2020.pdf` | F-003 valorada 8/10; tamaño de corpus omitido en el artículo |
| CORE-005 | 2026-11-10 | Repositorio institucional | Selección dirigida | Revisión de pronóstico de demanda turística | Texto completo; versión prepublicada | 1 | 1 | `source-files/F-005-song-qiu-park-2019.pdf` | F-005 revisada y valorada 9/10 |
| CORE-006 | 2026-11-10 | Biblioteca universitaria y editor | Selección dirigida | Deep learning para demanda turística | Texto completo público | 1 | 1 | `source-files/F-006-law-et-al-2019.pdf` | F-006 revisada y valorada 9/10 |
| CORE-007 | 2026-11-10 | Europe PMC | Selección dirigida | Deep learning para demanda y ocupación hotelera | Texto completo XML; acceso abierto | 1 | 1 | `source-files/F-007-dowlut-gobin-rahimbux-2023.xml` | F-007 revisada y valorada 9/10 |
| CORE-008 | 2026-11-10 | Copia pública del autor y repositorio institucional | Excepción fundacional | Horizonte y actualización de reservas | Texto completo HTML | 1 | 1 | `source-notes/F-008-haensel-koole-2011.md` | F-008 revisada y valorada 9/10; anterior a 2015 con justificación |
| CORE-009 | 2026-11-10 | ScienceDirect | Selección dirigida | Ventanas dinámicas de reserva | Texto completo HTML editorial | 1 | 1 | `source-notes/F-009-webb-et-al-2020.md` | F-009 revisada y valorada 10/10 |
| CORE-012 | 2026-11-11 | Repositorio URJC | Actualización de vigencia | BI y BA en turismo | Texto completo; versión publicada CC BY | 1 | 1 | `source-files/F-012-jimenez-partearroyo-et-al-2024.pdf` | F-012 valorada 9/10 y seleccionada |
| CORE-013 | 2026-11-11 | Repositorio PolyU | Actualización de vigencia | Reseñas y pronóstico turístico | Texto completo; manuscrito aceptado | 1 | 1 | `source-files/F-013-hu-et-al-2022.pdf` | F-013 valorada 9/10; conservada como reserva |
| CORE-014 | 2026-11-11 | Repositorio HES-SO | Actualización de vigencia | Curvas de reserva y pronóstico hotelero | Texto completo; prepublicación | 1 | 1 | `source-files/F-014-viverit-et-al-2023.pdf` | F-014 valorada 10/10 y seleccionada |
| CORE-015 | 2026-11-11 | SocArXiv/OSF | Actualización de vigencia | Transformer y pronóstico turístico | Texto completo; prepublicación | 1 | 1 | `source-files/F-015-li-et-al-2024.pdf` | F-015 valorada 10/10 y seleccionada |
| CORE-016 | 2026-11-11 | Portal oficial Conoce Bolivia | Selección dirigida normativa | Ley N.º 292 y conceptos turísticos bolivianos | Texto completo oficial | 1 | 1 | `source-notes/F-016-ley-292-turismo-bolivia.md` | F-016 valorada 9/10 y seleccionada; descarga local impedida por resolución temporal del dominio |
| PILOT-CR-B1 | 2026-11-10 | Crossref REST API | B1 | Cadena B1 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 788037 | 20 | `literature-searches/2026-11-10/pilot/crossref-b1.json` | Piloto; precisión baja |
| PILOT-CR-B2 | 2026-11-10 | Crossref REST API | B2 | Cadena B2 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 24071 | 20 | `literature-searches/2026-11-10/pilot/crossref-b2.json` | Piloto; precisión baja a media |
| PILOT-CR-B3 | 2026-11-10 | Crossref REST API | B3 | Cadena B3 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 169921 | 20 | `literature-searches/2026-11-10/pilot/crossref-b3.json` | Piloto; precisión alta en primeros resultados |
| PILOT-CR-B4 | 2026-11-10 | Crossref REST API | B4 | Cadena B4 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 23918 | 20 | `literature-searches/2026-11-10/pilot/crossref-b4.json` | Piloto; precisión media |
| PILOT-CR-B5 | 2026-11-10 | Crossref REST API | B5 | Cadena B5 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 21528 | 20 | `literature-searches/2026-11-10/pilot/crossref-b5.json` | Piloto; precisión baja |
| PILOT-CR-B6 | 2026-11-10 | Crossref REST API | B6 | Cadena B6 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 4211795 | 20 | `literature-searches/2026-11-10/pilot/crossref-b6.json` | Piloto; precisión muy baja |
| PILOT-CR-B7 | 2026-11-10 | Crossref REST API | B7 | Cadena B7 del protocolo | 2015-01-01 a 2026-11-10; journal-article; relevancia; primeros 20 | 4211968 | 20 | `literature-searches/2026-11-10/pilot/crossref-b7.json` | Piloto; precisión muy baja |
| SCIELO-REG-001 | 2026-11-11; hora no preservada | SciELO | R1–R5; B1–B7 adaptadas | Cinco cadenas literales y un control en `regional-search-executions.csv` | Buscador oficial; sin filtro adicional | 0 en cada búsqueda; control `tourism`: 63 | 0 | `literature-searches/2026-11-11/regional/` | Las cinco combinaciones exactas informaron cero; el control confirma respuesta del buscador; no se infiere ausencia de literatura |
| REDALYC-REG-001 | 2026-11-11 | Redalyc | R1–R5; B1–B7 adaptadas | Cinco cadenas literales en `regional-search-executions.csv` | Buscador oficial; sin filtro adicional | 183; 1263; 95; 9; 340 | 49 resultados visibles preservados | `literature-searches/2026-11-11/regional/` | Conteos solapados y búsqueda amplia; primeras páginas pendientes de deduplicación y cribado en T-205 |

**Estado:** se ejecutaron los pilotos Crossref B1–B7, la búsqueda definitiva OpenAlex OA-DEF-001 y las búsquedas regionales SciELO/Redalyc. T-204 queda pendiente de auditoría conjunta.

## Control de exportaciones

| Archivo | Plataforma | Ejecución | Formato | Fecha | Registros | Integridad/verificación |
|---|---|---|---|---|---:|---|
| PDF F-004 proporcionado por el autor | Fuente aportada | SEED-001 | PDF | 2026-11-10 | 1 | Texto completo legible; metadatos y DOI verificados en el documento |
| `literature-searches/2026-11-10/pilot/crossref-b1.json` a `crossref-b7.json` | Crossref | PILOT-CR-B1 a PILOT-CR-B7 | JSON | 2026-11-10 | 140 recuperaciones | Respuestas originales conservadas; 20 por familia |
| `literature-searches/2026-11-10/pilot/pilot-candidates-deduplicated.csv` | Derivado del piloto Crossref | PILOT-CR-B1 a PILOT-CR-B7 | CSV UTF-8 | 2026-11-10 | 129 únicos | Deduplicación por DOI o título normalizado; pendientes de cribado |
| `literature-searches/2026-11-10/openalex-pilot-executions.csv` | OpenAlex | PILOT-OA-V1-V6 | CSV UTF-8 | 2026-11-10 | 22 ejecuciones | Consultas, filtros, conteos y archivos de evidencia; sin credenciales |
| `literature-searches/2026-11-10/openalex-definitive/definitive-all-results.csv` | OpenAlex | OA-DEF-001 | CSV UTF-8 | 2026-11-10 | 744 | Todos los resultados recuperados; evidencia paginada disponible |
| `literature-searches/2026-11-10/openalex-definitive/definitive-deduplicated.csv` | Derivado de OpenAlex | OA-DEF-001 | CSV UTF-8 | 2026-11-10 | 738 | Deduplicación por DOI u OpenAlex ID; pendiente control por título |
| `literature-searches/2026-11-11/regional/regional-search-executions.csv` | SciELO y Redalyc | SCIELO-REG-001; REDALYC-REG-001 | CSV UTF-8 | 2026-11-11 | 10 búsquedas y 1 control | Cadenas, URLs, conteos y observaciones; SHA-256 conservado |
| `literature-searches/2026-11-11/regional/redalyc-first-page-candidates.csv` | Redalyc | REDALYC-REG-001 | CSV UTF-8 | 2026-11-11 | 49 candidatos visibles | Primera página de cada consulta; no equivale a selección; SHA-256 conservado |
| `source-files/F-010-ibrahim-handayani-2022.pdf` | Sitio de la revista | CORE-010 | PDF | 2026-11-10 | 1 | Texto completo legible; metadatos, método, resultados y limitaciones verificados |
| `source-files/F-011-bustamante-sebastia-onaindia-2020.pdf` | Sitio editorial | CORE-011 | PDF | 2026-11-10 | 1 | Texto completo legible; metadatos, arquitectura, implementación y limitaciones verificados |
| `source-files/F-002-mariani-et-al-2018.pdf` | Copia pública del autor | CORE-002 | PDF | 2026-11-10 | 1 | Texto completo legible y nota crítica disponible |
| `source-files/F-003-barrera-narvaez-et-al-2020.pdf` | Redalyc | CORE-003 | PDF | 2026-11-10 | 1 | Texto completo legible y nota crítica disponible |
| `source-files/F-005-song-qiu-park-2019.pdf` | Repositorio institucional | CORE-005 | PDF | 2026-11-10 | 1 | Texto completo legible y nota crítica disponible |
| `source-files/F-006-law-et-al-2019.pdf` | Biblioteca universitaria | CORE-006 | PDF | 2026-11-10 | 1 | Texto completo legible y nota crítica disponible |
| `source-files/F-007-dowlut-gobin-rahimbux-2023.xml` | Europe PMC | CORE-007 | XML | 2026-11-10 | 1 | Texto completo estructurado y nota crítica disponible |
| `source-files/F-012-jimenez-partearroyo-et-al-2024.pdf` | Repositorio URJC | CORE-012 | PDF | 2026-11-11 | 1 | 35 páginas; texto completo legible y nota crítica disponible |
| `source-files/F-013-hu-et-al-2022.pdf` | Repositorio PolyU | CORE-013 | PDF | 2026-11-11 | 61 páginas; texto completo legible y nota crítica disponible |
| `source-files/F-014-viverit-et-al-2023.pdf` | Repositorio HES-SO | CORE-014 | PDF | 2026-11-11 | 32 páginas; texto completo legible y nota crítica disponible |
| `source-files/F-015-li-et-al-2024.pdf` | SocArXiv/OSF | CORE-015 | PDF | 2026-11-11 | 33 páginas; texto completo legible y nota crítica disponible |

## Registro de cambios del protocolo

| Fecha | Cambio | Motivo | Efecto sobre búsquedas previas |
|---|---|---|---|
| 2026-11-10 | Creación del protocolo 0.1 | Inicio de SPEC 002 | No aplica |
| 2026-11-10 | Ejecución de pilotos Crossref y prueba OpenAlex | Evaluar precisión y acceso antes del corpus definitivo | Se preservan los resultados; no se incorporan automáticamente al corpus |
| 2026-11-10 | Ajuste OpenAlex v1–v6 | Cerrar hallazgos de precisión e idioma | Se selecciona una versión por familia y se actualiza el protocolo; todavía no se forma el corpus definitivo |
| 2026-11-10 | Recuperación completa OpenAlex | Construir el conjunto bruto de las versiones aprobadas | 744 recuperados y 738 después de primera deduplicación; depuración secundaria pendiente |
| 2026-11-11 | Búsquedas regionales R1–R5 en SciELO y Redalyc | Completar T-204 y explorar cobertura regional | Se preservan conteos y 49 resultados visibles; su deduplicación y cribado se difieren a T-205 |

