# SPEC 002 — Bibliometría y marco teórico

## Estado

`AUDITORÍA FINAL APROBADA` el 2026-11-12. T-201 a T-212 están completadas; el Capítulo II versión 1.0, sus diez referencias y la evidencia bibliométrica quedaron conciliados.

## Propósito

Definir el método, alcance, fuentes y criterios con los que se construirá el Capítulo II, de modo que la bibliometría y el marco teórico sustenten el problema, los objetivos y el diseño posterior de la aplicación web analítica.

## Relación con el problema y los objetivos

Esta spec desarrolla el sustento conceptual requerido por la SPEC 000 y aporta principalmente a:

- **OE-2**: determinar datos, variables e indicadores descriptivos.
- **OE-3**: diseñar la arquitectura, el componente descriptivo y las interfaces.
- **OE-4**: diseñar el componente predictivo para estimar turistas por salida.
- **OE-5**: establecer criterios para valorar coherencia, utilidad y viabilidad.

No sustituye el diagnóstico AS-IS ni presenta como resultados los componentes TO-BE.

## Estructura objetivo del Capítulo II

### 2.1 Bibliometría

Presentará un análisis documentado del conjunto de literatura recuperado para el tema. Como mínimo incluirá:

- objetivo y preguntas de búsqueda;
- bases, repositorios o buscadores consultados;
- cadenas o combinaciones de búsqueda;
- periodo, idiomas y fecha de consulta;
- criterios de inclusión, exclusión y depuración;
- cantidad de registros identificados, depurados e incluidos;
- distribución temporal y temática;
- autores, fuentes o trabajos relevantes cuando los datos lo permitan;
- síntesis de tendencias y brechas vinculadas con la investigación.

La sección se denominará bibliometría solo si existe un corpus y un procedimiento reproducible. Si la evidencia disponible permite únicamente una revisión estructurada, se declarará esa limitación y no se presentarán indicadores bibliométricos no calculados.

### 2.2 Marco teórico conceptual

Definirá y relacionará los conceptos generales necesarios para comprender el estudio:

- turismo, producto turístico y operadora de turismo;
- salida turística y planificación comercial y operativa;
- dato, información, indicador y toma de decisiones;
- analítica descriptiva y visualización de datos;
- analítica predictiva, predicción y pronóstico;
- aplicación web y sistema de apoyo a decisiones;
- calidad de datos y uso de datos simulados.

### 2.3 Marco teórico específico

Desarrollará los fundamentos directamente aplicables a la solución:

- demanda turística y sus particularidades;
- reservas, turistas, capacidad y ocupación por salida;
- anticipación y curvas de reserva;
- indicadores comerciales y operativos para salidas turísticas;
- variables temporales, de producto y de comportamiento;
- preparación de datos para analítica;
- diseño de un problema predictivo por salida;
- fuga de información y definición del momento de predicción;
- líneas base, métricas de evaluación e interpretabilidad;
- arquitectura de integración entre datos, backend, analítica y frontend.

## Preguntas orientadoras de revisión

1. ¿Cómo se emplean la analítica descriptiva y predictiva para apoyar decisiones en turismo?
2. ¿Qué indicadores y variables son pertinentes para planificar demanda, capacidad y ocupación?
3. ¿Qué enfoques se utilizan para predecir demanda turística y trabajar con curvas o anticipación de reservas?
4. ¿Qué criterios metodológicos evitan fuga de información y permiten evaluar una predicción de turistas por salida?
5. ¿Qué principios permiten integrar resultados analíticos en una aplicación web orientada a decisiones?
6. ¿Qué brecha permanece respecto de la planificación de salidas concretas en una operadora de turismo?

## Requisitos académicos

- **RA-201**: LA REVISIÓN deberá declarar un procedimiento de búsqueda y selección reproducible.
- **RA-202**: CADA resultado bibliométrico deberá derivarse de un corpus registrado y verificable.
- **RA-203**: EL MARCO CONCEPTUAL deberá definir los términos centrales sin convertirse en un glosario desconectado.
- **RA-204**: EL MARCO ESPECÍFICO deberá relacionar teoría, problema, objetivos y decisiones del diseño.
- **RA-205**: LAS AFIRMACIONES teóricas y factuales deberán tener fuentes pertinentes y recuperables.
- **RA-206**: LAS CITAS y referencias deberán cumplir `docs/citation-policy.md` y APA 7.
- **RA-207**: LA LITERATURA deberá sustentarse principalmente en estudios recientes y pertinentes de 2021–2026, con prioridad para 2023–2026; las fuentes anteriores se conservarán solo como complemento o fundamento justificado.
- **RA-210**: Cada eje temático deberá contar con al menos una fuente de 2021–2026 y la mayoría de las fuentes académicas utilizadas en la versión final pertenecerá a ese intervalo.
- **RA-208**: LA REVISIÓN deberá incorporar, cuando existan fuentes adecuadas, evidencia latinoamericana o boliviana sin forzar una representación artificial.
- **RA-209**: LAS BRECHAS deberán derivarse de la literatura revisada y no de la ausencia de una fuente aislada.
- **RA-211**: EL CAPÍTULO no deberá presentar el diseño propuesto, los datos simulados ni el prototipo como resultados validados.

## Requisitos de evidencia

- **RE-201**: Cada fuente incluida tendrá una ficha mínima con metadatos, enlace o DOI, uso previsto y afirmación respaldada.
- **RE-202**: Las búsquedas se registrarán con fecha, plataforma, cadena y cantidad obtenida.
- **RE-203**: La selección conservará motivo de inclusión o exclusión al nivel necesario para reproducir el corpus final.
- **RE-204**: Las cifras, tablas y gráficos bibliométricos conservarán el archivo o cálculo que permita verificarlos.
- **RE-205**: Las notas de lectura distinguirán paráfrasis, interpretación propia y cita textual.
- **RE-206**: Toda cita del capítulo tendrá su referencia y toda referencia listada será utilizada en el texto.
- **RE-207**: Cada fuente seleccionada tendrá una valoración proporcional a su tipo que considere autoridad, pertinencia, rigor o transparencia metodológica, actualidad cuando sea relevante y correspondencia con la afirmación respaldada.

## Delimitaciones

- La bibliometría apoyará la comprensión y delimitación del tema; no será un estudio bibliométrico independiente de alcance exhaustivo mundial.
- El corpus bibliométrico conservará su tamaño derivado del protocolo; F-002 a F-015 constituyen un banco de fuentes académicas evaluadas. Para la redacción se seleccionarán las fuentes académicas y oficiales necesarias dentro del máximo total, por cobertura, calidad, vigencia y pertinencia, no por frecuencia de citación.
- La bibliografía final tendrá un máximo operativo de **10 referencias totales**, incluida la fuente oficial F-001. Una fuente reciente se incorporará preferentemente mediante reemplazo de otra menos adecuada.
- La mayoría de las fuentes académicas pertenecerá a 2021–2026. Las fuentes oficiales o normativas podrán ser anteriores cuando continúen vigentes y sean necesarias para definir el contexto boliviano.
- No se utilizarán blogs comerciales como sustento teórico principal.
- Los repositorios propios serán evidencia técnica, no bibliografía conceptual.
- No se afirmará representatividad exhaustiva si las bases accesibles o el procedimiento no la garantizan.
- La definición detallada de indicadores, modelo de datos, arquitectura y componente predictivo corresponderá a specs posteriores; aquí se fundamentarán sus principios.

## Entregables

1. Protocolo de búsqueda y selección.
2. Registro ampliado de fuentes y notas de lectura.
3. Corpus depurado, trazable y con valoración de calidad.
4. Resultados bibliométricos reproducibles acordes con el corpus.
5. Matriz concepto–fuente–objetivo–uso en el diseño.
6. Capítulo II redactado con sus tres secciones institucionales.
7. Lista de referencias actualizada y conciliada.
8. Auditoría inicial, correcciones y auditoría final del capítulo.

## Criterios de aceptación

- El protocolo permite repetir razonablemente la búsqueda y selección.
- Ninguna cifra bibliométrica carece de corpus o cálculo verificable.
- Los conceptos elegidos responden al problema y a por lo menos un objetivo específico.
- El marco específico fundamenta los indicadores, datos y predicción sin adelantar el diseño detallado.
- La literatura seleccionada es pertinente, recuperable y suficientemente diversa para el alcance declarado.
- La calidad y el uso admisible de cada fuente están documentados con criterios acordes con su tipo.
- Se documentan limitaciones de cobertura, acceso, idioma y periodo cuando existan.
- Citas y referencias están conciliadas en ambos sentidos.
- El Capítulo II supera la auditoría final sin hallazgos críticos ni importantes.

## Riesgos

- Confundir bibliometría con una lista narrativa de antecedentes.
- Construir gráficos o cifras sin conservar el corpus utilizado.
- Acumular definiciones sin conectarlas con el problema.
- Usar literatura de demanda agregada como si validara directamente la predicción por salida.
- Mezclar reservas, turistas, demanda y ocupación como variables equivalentes.
- Elegir métricas o algoritmos antes de definir unidad de análisis y momento de predicción.
- Incorporar referencias no utilizadas o citas que no respaldan la afirmación.

## Dudas abiertas

- Bases bibliográficas efectivamente accesibles para ejecutar el protocolo.
- Periodo definitivo de búsqueda y combinación de idiomas.
- Herramienta que se utilizará para depuración y resultados bibliométricos.
- Alcance cuantitativo viable de la bibliometría según el corpus recuperado.

