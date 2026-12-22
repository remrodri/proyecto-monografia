# Protocolo de búsqueda y selección — SPEC 002

## Control

- Versión: 0.1.
- Fecha de cierre metodológico: 2026-11-10.
- Fecha de corte de la búsqueda: 2026-11-10.
- Estado: `AUDITORÍA FINAL APROBADA` el 2026-11-10; búsquedas piloto habilitadas.

## Objetivo

Identificar, depurar y analizar literatura pertinente para fundamentar la analítica descriptiva y predictiva aplicada a la planificación comercial y operativa de salidas turísticas, con énfasis en datos, indicadores, demanda, reservas, capacidad, ocupación, predicción e integración web.

## Preguntas de revisión

1. ¿Cómo se emplean la analítica descriptiva, la inteligencia de negocios y la visualización para apoyar decisiones turísticas?
2. ¿Qué indicadores y variables permiten analizar demanda, reservas, turistas, capacidad y ocupación?
3. ¿Qué métodos se utilizan para predecir demanda turística y qué métricas se emplean para evaluarlos?
4. ¿Cómo se utilizan curvas, ritmo o anticipación de reservas en problemas de pronóstico?
5. ¿Qué criterios evitan fuga de información al estimar resultados futuros?
6. ¿Cómo se integran datos, analítica, backend y frontend en sistemas de apoyo a decisiones?
7. ¿Qué brecha permanece respecto de la estimación de turistas por salida en una operadora de turismo?

## Cobertura temporal

- Corpus principal: publicaciones desde el 1 de enero de 2015 hasta el 10 de noviembre de 2026.
- Excepciones anteriores a 2015: trabajos fundacionales o metodológicamente indispensables identificados mediante rastreo de referencias y citaciones.
- Toda excepción deberá registrar el motivo de inclusión; no se incorporará solo por ser muy citada.

## Idiomas

- Inglés.
- Español.
- Portugués.

Una fuente en otro idioma podrá permanecer en el corpus de mapeo si sus metadatos y resumen son suficientes para clasificarla, pero no ingresará al corpus de síntesis sin un texto comprensible y revisado.

## Fuentes de información y función

| Fuente | Función en el protocolo |
|---|---|
| OpenAlex | Fuente principal de descubrimiento y metadatos para el corpus de mapeo |
| Crossref | Verificación de DOI, autores, título, año, revista y tipo documental |
| SciELO | Descubrimiento y texto completo de literatura iberoamericana de acceso abierto |
| Redalyc | Descubrimiento complementario de literatura latinoamericana |
| Google Scholar | Rastreo complementario de citas, versiones y literatura no recuperada; sus conteos estimados no se usarán como tamaño reproducible del corpus |
| Repositorios institucionales y sitios editoriales | Recuperación legal y verificación del texto completo |

## Familias de búsqueda

Las expresiones se adaptarán a la sintaxis de cada plataforma sin cambiar sus bloques conceptuales. Cada adaptación quedará registrada literalmente en la bitácora.

### B1 — Inteligencia de negocios y decisiones en turismo

```text
("business intelligence" AND (tourism OR hospitality))
OR ("decision support system" AND "tourism planning")
```

### B2 — Analítica descriptiva e indicadores

```text
"tourism dashboard" OR "tourism performance dashboard"
OR "tourism analytics dashboard" OR "tour operator dashboard"
```

### B3 — Predicción de demanda turística

```text
("tourism demand forecasting" OR "tourist arrivals forecasting" OR "tourism demand prediction")
AND ("machine learning" OR regression OR "time series" OR forecasting)
```

### B4 — Curvas y anticipación de reservas

```text
("booking curve" OR "booking pace" OR "pickup forecasting" OR "advance booking")
AND (tourism OR hotel OR travel OR tour)
```

### B5 — Operadores, paquetes y salidas

```text
("tour operator" AND ("demand forecasting" OR analytics OR "decision support"))
OR ("tour departure" AND (forecasting OR occupancy OR capacity))
```

### B6 — Búsqueda en español

```text
(("inteligencia de negocios" OR "analítica de datos") AND turismo)
OR ("pronóstico de demanda" AND turismo)
```

Aplicar `language:es` en OpenAlex.

### B7 — Búsqueda en portugués

```text
("inteligência de negócios" AND turismo)
OR ("previsão de demanda" AND turismo)
```

Aplicar `language:pt` en OpenAlex.

En OpenAlex, B1–B7 se ejecutarán sobre título y resumen. Las adaptaciones regionales para SciELO o Redalyc deberán conservar los bloques conceptuales y registrarse literalmente.

## Tipos documentales

### Corpus bibliométrico de mapeo

- Artículos de revista.
- Artículos de revisión.
- Trabajos de congreso con revisión académica cuando sean directamente pertinentes y tengan metadatos suficientes.

### Fuentes complementarias fuera del conteo bibliométrico principal

- Libros o capítulos académicos fundacionales.
- Normas y documentación técnica oficial.
- Estadísticas y documentos de organismos oficiales.
- Tesis únicamente cuando cubran una brecha regional o metodológica no satisfecha por publicaciones arbitradas.

Las fuentes complementarias podrán sustentar el marco teórico, pero no se mezclarán con los conteos del corpus principal.

## Criterios de inclusión

Una publicación ingresará al corpus de mapeo si:

1. se relaciona con turismo, hospitalidad, operadores, viajes o eventos turísticos;
2. aborda al menos uno de los núcleos: BI, analítica descriptiva, indicadores, demanda, reservas, capacidad, ocupación, predicción, apoyo a decisiones o integración analítica;
3. pertenece al periodo o tiene una excepción fundacional justificada;
4. posee metadatos suficientes para identificarla y deduplicarla;
5. su tipo documental corresponde al alcance declarado.

Para ingresar al corpus de síntesis deberá además:

6. contar con texto completo legalmente obtenido y realmente revisado;
7. superar la valoración de calidad o tener una excepción debidamente argumentada;
8. respaldar al menos un concepto, decisión metodológica, variable, indicador o brecha del estudio.

## Criterios de exclusión

- Tema turístico meramente incidental sin relación con los núcleos analíticos.
- Editoriales, noticias, resúmenes sin documento, presentaciones comerciales o entradas de blog.
- Duplicados o versiones anteriores cuando exista una versión publicada más completa.
- Metadatos insuficientes para identificar la publicación.
- Resultados centrados exclusivamente en recomendación de destinos, sentimiento o segmentación sin aporte transferible al problema de planificación.
- Fuentes cuyo texto no respalda la afirmación para la que se pretendía utilizar.
- Retracciones o publicaciones con alertas editoriales incompatibles con su uso.

## Proceso de selección

1. Ejecutar cada búsqueda y registrar plataforma, cadena literal, filtros, fecha y cantidad recuperada.
2. Exportar o registrar los resultados sin sobrescribir la evidencia original.
3. Normalizar DOI, título, autores, año y fuente.
4. Deduplicar primero por DOI y luego por coincidencia normalizada de título, año y primer autor.
5. Revisar título y resumen contra los criterios.
6. Recuperar el texto completo de los candidatos para síntesis.
7. Evaluar calidad y uso admisible.
8. Registrar inclusión, exclusión y motivo.
9. Realizar rastreo hacia atrás y hacia adelante de las fuentes nucleares.
10. Congelar una versión fechada de ambos corpus antes de calcular resultados.

## Valoración de calidad

Cada fuente del corpus de síntesis recibirá de 0 a 2 puntos en cinco criterios:

| Criterio | 0 | 1 | 2 |
|---|---|---|---|
| Autoridad/publicación | No verificable | Fuente académica o institucional con dudas menores | Publicación arbitrada u organismo competente claramente verificable |
| Pertinencia | Tangencial | Aporte parcial | Responde directamente a una pregunta o componente |
| Transparencia metodológica | No permite valorar el método | Información parcial | Diseño, datos y procedimiento suficientemente descritos |
| Actualidad o vigencia | Obsoleta para el uso previsto | Vigencia parcial o fundacional justificada | Actual o plenamente vigente para la afirmación |
| Correspondencia | No respalda la afirmación | Respaldo indirecto | Respaldo directo |

- Umbral ordinario: 6 de 10 puntos y ningún cero en autoridad o correspondencia.
- Las fuentes fundacionales pueden exceptuar actualidad, con justificación expresa.
- La puntuación no sustituye el juicio crítico ni convierte el conteo de citas en medida de calidad.

## Corpus en dos niveles

### Corpus de mapeo

Incluye registros identificados, depurados e incluidos mediante metadatos. Sirve para describir volumen, evolución y características generales.

### Corpus de síntesis

Subconjunto con texto completo revisado, valoración de calidad y uso concreto. Sirve para redactar el marco teórico y sustentar decisiones.

No se afirmará haber leído una fuente por pertenecer únicamente al corpus de mapeo.

## Indicadores previstos

Obligatorios si la completitud del corpus lo permite:

- registros identificados, duplicados, excluidos e incluidos;
- publicaciones por año;
- distribución por fuente o revista;
- distribución por idioma;
- distribución temática manual;
- métodos analíticos estudiados;
- variables objetivo y unidades de análisis reportadas;
- proporción con texto completo revisado.

Condicionales según calidad de metadatos y tamaño:

- autores y afiliaciones más frecuentes;
- países de afiliación;
- conteos de citación tomados de una única fuente y fecha de corte;
- coocurrencia de palabras clave.

No se calcularán índices de autor o revista ni rankings interpretados como calidad para un corpus pequeño y temáticamente focalizado.

## Herramientas y formatos

- CSV UTF-8 como tabla maestra de corpus.
- Markdown para bitácora, notas críticas y matriz conceptual.
- OpenAlex como fuente base para los conteos reproducibles.
- Crossref para conciliación de DOI y metadatos.
- Análisis reproducible mediante un script o notebook versionado cuando se calculen los resultados.
- Gráficos exportados con su tabla de origen y fecha de generación.

## Limitaciones declaradas

- La cobertura no equivale a Scopus o Web of Science y no se presentará como exhaustiva.
- Google Scholar se utilizará como apoyo, pero sus conteos estimados no definirán el tamaño del corpus.
- El acceso abierto puede introducir sesgo de disponibilidad en el corpus de síntesis.
- El rastreo manual y las búsquedas regionales pueden identificar trabajos fuera del corpus base; se registrará su procedencia.
- Los indicadores dependerán de la completitud real de los metadatos recuperados.

## Criterio de cierre de búsqueda

La búsqueda podrá cerrarse cuando:

- todas las familias se hayan ejecutado y registrado;
- se hayan revisado las referencias de las fuentes nucleares;
- nuevas búsquedas de control no añadan conceptos o métodos relevantes no cubiertos;
- las limitaciones y fuentes cerradas prioritarias estén documentadas;
- ambos corpus hayan sido congelados con versión y fecha.

