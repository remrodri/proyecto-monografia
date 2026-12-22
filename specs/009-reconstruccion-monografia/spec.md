# SPEC 009 — Reconstrucción integral de la monografía

## Estado

`AUDITORÍA FINAL APROBADA` — 2026-11-21. Contrato, formulación, gobierno documental, capítulos, corpus, instrumentos, anexos y composición DOCX están completados. T-918 cerró la revisión transversal sin hallazgos críticos, importantes ni menores abiertos.

## Título confirmado

**Diseño de un modelo de planificación de salidas turísticas basado en OKR apoyado por analítica descriptiva y predictiva para una operadora de turismo**

## Decisión de reconstrucción

La monografía definitiva se redactará en una fuente nueva. La versión anterior se conservará como archivo histórico y evidencia interna, pero no controlará la estructura, el argumento ni la redacción. La única estructura formal será `ESTRUCTURA BASE DE LA MONOGRAFIA.docx`, adaptada mediante la eliminación de bibliometría autorizada por el docente.

La fuente nueva se ubica en `docs/manuscrito-2026/`. La fuente anterior permanece intacta en `docs/monografia/` y se registra como legado. SPEC 007 queda histórica y no vigente; SPEC 006 y SPEC 008 conservan su valor como evidencia visual y técnica.

## Problema de investigación

Una operadora de turismo puede registrar paquetes, salidas, reservas, turistas y pagos sin disponer de un modelo que convierta esos datos en prioridades, resultados medibles, acciones coordinadas y revisiones periódicas para planificar sus salidas. Esta brecha dificulta anticipar la demanda, interpretar la ocupación esperada, priorizar iniciativas y ajustar decisiones con evidencia. El problema no es la ausencia de una aplicación web ni de un tablero aislado, sino la falta de un modelo de planificación que articule dirección, medición, predicción, acción y aprendizaje.

El caso de estudio utiliza datos simulados y reproducibles. Por tanto, permite diagnosticar condiciones de información, diseñar y demostrar el modelo, pero no afirmar mejoras observadas en una empresa real.

## Pregunta de investigación

¿Cómo diseñar un modelo de planificación de salidas turísticas basado en OKR y apoyado por analítica descriptiva y predictiva para una operadora de turismo?

## Objetivo general

Diseñar un modelo de planificación de salidas turísticas basado en OKR y apoyado por analítica descriptiva y predictiva para una operadora de turismo.

## Objetivos específicos

1. Caracterizar el proceso y las condiciones de información relevantes para la planificación de salidas turísticas en el caso de estudio.
2. Definir indicadores descriptivos que permitan establecer líneas base, monitorear demanda, ocupación y comportamiento de las salidas, y aportar evidencia a los resultados clave.
3. Diseñar la estructura y el ciclo de planificación basado en OKR, incluyendo objetivo, resultados clave, iniciativas, responsables, check-ins semanales y retrospectiva trimestral.
4. Diseñar un componente predictivo que estime la cantidad final de turistas no cancelados por salida en cortes de 30, 14 y 7 días antes de su inicio, con evaluación temporal y límites de uso explícitos.
5. Integrar y evaluar la coherencia del modelo mediante trazabilidad, escenarios simulados, métricas analíticas y una demostración funcional, sin atribuir validación empresarial real.

## Delimitación

### Contexto

Caso de estudio de una operadora de turismo dentro del contexto normativo del Estado Plurinacional de Bolivia, sustentado en una aplicación transaccional desarrollada por el autor y una base de datos simulada. El caso no se atribuye a una empresa, domicilio o unidad organizacional real.

### Unidad de análisis

Cada salida turística programada, identificada por una evolución explícita de `Date_Ranges`, con paquete, fechas, capacidad, reservas, turistas y pagos relacionados.

### Periodo

- Periodo total de la simulación: 2024-01-01 a 2026-12-31.
- Fecha de corte de información: 2026-11-13.
- Periodo histórico elegible para diagnóstico y evaluación: 2024-01-01 a 2026-11-13, respetando disponibilidad temporal.
- Salidas posteriores a la fecha de corte: uso prospectivo y demostrativo; no forman parte de resultados históricos observados.

### Horizonte predictivo

Estimación de turistas finales no cancelados por salida en cortes de 30, 14 y 7 días. El horizonte principal para apoyo anticipado será 30 días; los cortes de 14 y 7 días permitirán evaluar actualización y estabilidad.

### Ciclo OKR

- Ciclo de planificación: trimestral.
- Check-in: semanal.
- Cierre: retrospectiva al finalizar el trimestre.
- Alcance: planificación de salidas; no implantación integral de OKR en toda la organización.

## Estructura institucional adaptada

1. **Capítulo I — Introducción y antecedentes del tema de investigación:** antecedentes, caracterización del problema, pregunta, objetivos, justificación y alcance.
2. **Capítulo II — Marco teórico:** antecedentes investigativos, marco teórico conceptual, marco teórico específico y marco normativo. Se elimina bibliometría por indicación del docente.
3. **Capítulo III — Marco práctico:** metodología, matriz metodológica, fuentes, preparación prevista de datos y diagnóstico AS-IS. Explica cómo se obtendrá y analizará la evidencia.
4. **Capítulo IV — Marco conclusivo:** modelo teórico adaptado, aplicación del método, resultados descriptivos y predictivos, modelo OKR, evaluación, conclusiones y recomendaciones.
5. **Anexos:** instrumentos, matrices, evidencia técnica y material complementario.

La numeración de la plantilla se normalizará sin alterar sus bloques obligatorios. Todo título o subtítulo tendrá un párrafo introductorio sustantivo antes de otro título.

## Requisitos académicos

- **RA-901:** construir una fuente documental nueva y conservar intacta la versión anterior como `legacy`.
- **RA-902:** mantener el título confirmado en portada, resumen, pregunta, objetivo general y cierre.
- **RA-903:** hacer que el problema de planificación dirija el modelo OKR, la analítica y la herramienta tecnológica.
- **RA-904:** eliminar bibliometría de estructura, objetivos, método, resultados, figuras y anexos.
- **RA-905:** aplicar APA 7, subordinada a los requisitos formales de la plantilla institucional.
- **RA-906:** limitar la lista final a un máximo de diez fuentes efectivamente citadas, incluidas fuentes normativas si aparecen en referencias.
- **RA-907:** priorizar fuentes recientes y justificar cualquier fuente fundacional o normativa anterior.
- **RA-908:** usar las presentaciones oficiales del módulo como base pedagógica de OKR y el libro de Schett como complemento publicado.
- **RA-909:** verificar vigencia, número y fuente oficial de toda norma antes de citarla.
- **RA-910:** diferenciar hechos, resultados, interpretaciones, propuestas y supuestos.
- **RA-911:** identificar siempre los datos y escenarios como simulados, minimizar datos personales y presentar resultados analíticos de forma agregada.
- **RA-912:** no atribuir impacto, causalidad ni validación empresarial real.
- **RA-913:** mantener separados diagnóstico AS-IS y propuesta TO-BE.
- **RA-914:** asegurar trazabilidad entre problema, pregunta, objetivos, método, resultados y conclusiones.
- **RA-915:** introducir, numerar, explicar y atribuir cada tabla y figura.
- **RA-916:** impedir títulos consecutivos sin texto introductorio sustantivo.
- **RA-917:** distinguir diseño, prototipo, implementación, prueba y validación según evidencia.
- **RA-918:** tratar la aplicación web como herramienta de apoyo y no como objeto central.
- **RA-919:** construir aproximadamente diez diagramas centrales y no superar doce sin justificación.
- **RA-920:** registrar como tutor a Gonzalo Ramos Ureña y no modificar nombres oficiales institucionales.
- **RA-926:** utilizar exclusivamente `aplicación web` cuando el manuscrito se refiera a la herramienta tecnológica del caso; evitar sinónimos que alteren su papel.
- **RA-927:** excluir del manuscrito final identificadores internos de especificaciones, tareas, archivos de seguimiento, versiones, hashes y detalles de desarrollo que no aporten al argumento académico.
- **RA-921:** documentar procedencia, privacidad, tratamiento ético y límites de uso de los datos, aun cuando sean simulados.
- **RA-922:** utilizar estrategia y modelo de negocio únicamente como instrumentos diagnósticos pertinentes para demostrar la problemática de planificación.
- **RA-923:** identificar propósito, visión, elecciones estratégicas y modelo de negocio como supuestos del caso simulado cuando no exista evidencia empresarial real.
- **RA-924:** derivar la cantidad y jerarquía de OKR del problema, el alcance y la evidencia; las propuestas conversacionales y ejercicios de clase no se copiarán automáticamente.
- **RA-925:** conciliar el libro de trabajo OKR con el ciclo demostrativo Q3 2026, rotular sus cifras como simuladas, preservar sus fórmulas y tratar los niveles comercial y operativo como contribuciones internas sujetas al diagnóstico, no como ejes independientes del título.

## Requisitos del modelo

- **RT-901:** representar la prioridad de planificación, el objetivo, los KR, KPI e iniciativas sin confundir sus funciones.
- **RT-902:** declarar para cada KR indicador, línea base, meta, periodo, fuente, responsable y relación esperada.
- **RT-903:** utilizar un ciclo trimestral con check-ins semanales y retrospectiva de cierre.
- **RT-904:** incluir en el check-in avance, confianza, obstáculos, hipótesis, acciones y responsables.
- **RT-905:** priorizar iniciativas mediante criterios reproducibles de impacto, confianza y facilidad.
- **RT-906:** usar analítica descriptiva para líneas base, estado, tendencias y comparaciones.
- **RT-907:** estimar turistas finales no cancelados por salida en cortes de 30, 14 y 7 días.
- **RT-908:** derivar ocupación esperada a partir de turistas estimados y capacidad válida.
- **RT-909:** preservar el orden temporal y evitar fugas de información.
- **RT-910:** comparar el modelo predictivo con una línea base sencilla y utilizar MAE como métrica principal.
- **RT-911:** exponer incertidumbre, horizonte, fecha de cálculo, versión, suficiencia y advertencias.
- **RT-912:** conservar la decisión humana y evitar acciones automáticas basadas en pronósticos.
- **RT-913:** integrar indicadores, predicción, iniciativas y aprendizaje en una sola historia coherente.
- **RT-914:** admitir insuficiencia de datos como resultado válido y no fabricar predicciones.

## Validación prevista

- Coherencia entre problema, pregunta y objetivos.
- Trazabilidad `objetivo → KR → KPI/predicción → iniciativa → decisión`.
- Revisión de consistencia de fórmulas y contratos.
- Escenarios simulados de baja demanda, alta ocupación, ausencia de reservas, capacidad inválida e historia insuficiente.
- Separación temporal y comparación predictiva con línea base si el prototipo lo permite.
- Demostración funcional del módulo como evidencia de viabilidad técnica.
- Auditorías documentales; no equivalen a validación empresarial.

## Exclusiones

- Bibliometría.
- Copiar o adaptar la redacción de la monografía usada anteriormente como ejemplo.
- Diseñar una plataforma genérica para administrar OKR.
- Implantar OKR en toda la organización.
- Evaluar desempeño individual o remuneración mediante OKR.
- Automatizar decisiones de capacidad, promoción o cancelación.
- Presentar datos simulados como registros reales.
- Afirmar mejoras empresariales no observadas.
- Refactorizar autenticación o deuda técnica no relacionada.

## Dependencias y pendientes controlados

- Verificar las normas en fuentes oficiales; el archivo denominado DS 2906 parece contener el DS 2609.
- Seleccionar el corpus final de máximo diez fuentes después de evaluar pertinencia y actualidad.
- Confirmar la suficiencia efectiva de salidas históricas para cada corte predictivo durante el desarrollo analítico.
- Mantener el nombre confirmado del tutor, Gonzalo Ramos Ureña, en la portada definitiva.
- Utilizar `docs/material-estudio-orientaciones-docente-okr-2026-11-19.md` como orientación contextual trazable, no como cita textual ni como sustituto de bibliografía académica.

## Criterios de aceptación

- La ficha de investigación contiene título, problema, pregunta, objetivos, unidad, periodo, datos, alcance y exclusiones coherentes.
- La matriz metodológica asigna una evidencia, método y producto verificable a cada objetivo específico.
- La bibliometría desaparece del contrato nuevo.
- La aplicación queda subordinada al modelo de planificación.
- La variable, el horizonte, los cortes y la fecha de disponibilidad de datos están definidos.
- Todos los RA y RT tienen una tarea principal asociada.
- La auditoría final no conserva hallazgos críticos ni importantes.
- El libro de trabajo conciliado no contiene ciclos 2027, conserva sus fórmulas, usa fechas del Q3 2026 y diferencia candidatos, demostraciones simuladas y resultados empresariales observados.

