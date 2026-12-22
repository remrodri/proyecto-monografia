# SPEC 007 — Gestión de OKR apoyada por analítica

## Estado

`HISTÓRICA — NO VIGENTE` — sustituida por SPEC 009 el 2026-11-21. Se conserva íntegramente como registro de una formulación anterior, pero no controla el título, el problema, los objetivos, la estructura ni el manuscrito definitivo. Su orientación hacia una aplicación para gestionar OKR fue descartada; el contrato vigente diseña un modelo de planificación basado en OKR y subordina la aplicación como herramienta de apoyo.

## Regla de uso histórico

Este documento no debe utilizarse como fuente de requisitos vigentes ni copiarse al manuscrito nuevo. Solo puede consultarse para reconstruir la evolución de decisiones. Las SPEC 006 y 008 conservan su evidencia documental y técnica, mientras que cualquier incorporación académica se gobierna mediante SPEC 009.

## Título de trabajo

**Diseño de una aplicación web para la gestión de OKR apoyada en analítica descriptiva y predictiva para la planificación comercial y operativa de salidas turísticas en una operadora de turismo**

## Propósito

Diseñar un sistema web de formulación, alineación y seguimiento de objetivos y resultados clave (OKR) para la planificación comercial y operativa de salidas turísticas. La analítica descriptiva y predictiva aportará la evidencia necesaria para establecer líneas base, definir y medir resultados clave, anticipar desviaciones y orientar las revisiones del ciclo, sin automatizar la decisión humana ni presentar como implementado lo que permanece diseñado.

## Problema ampliado

La brecha principal es la dificultad para traducir prioridades comerciales y operativas en objetivos alineados, resultados medibles, iniciativas coordinadas y ciclos de revisión sustentados en evidencia. La disponibilidad limitada de indicadores, líneas base y estimaciones predictivas constituye una causa instrumental que debilita la formulación y el seguimiento de esos OKR. La propuesta situará el marco OKR como sistema de gestión y utilizará la analítica como herramienta de medición y anticipación, sin confundir KPI, resultados clave e iniciativas.

## Pregunta de investigación provisional

¿Cómo diseñar una aplicación web para la gestión de OKR, apoyada en analítica descriptiva y predictiva, que contribuya a la planificación comercial y operativa de salidas turísticas en una operadora de turismo?

## Objetivo general provisional

Diseñar una aplicación web para la gestión de OKR apoyada en analítica descriptiva y predictiva para la planificación comercial y operativa de salidas turísticas en una operadora de turismo.

## Objetivos específicos provisionales

1. Diagnosticar las brechas de priorización, alineación, medición y seguimiento que afectan la planificación comercial y operativa de salidas turísticas.
2. Fundamentar los conceptos de turismo, estrategia, KPI, OKR, analítica descriptiva y predictiva y sistemas de apoyo a decisiones pertinentes para la propuesta.
3. Diseñar el modelo de gestión OKR para formular, alinear y revisar objetivos estratégicos y tácticos aplicados a las salidas turísticas.
4. Diseñar los componentes de analítica descriptiva y predictiva que proporcionen líneas base, KPI, tendencias y estimaciones para los resultados clave.
5. Diseñar la aplicación web que integre ciclos, objetivos, resultados clave, iniciativas, responsables, guardarraíles, evidencia analítica y revisiones periódicas.
6. Validar el diseño mediante trazabilidad, consistencia técnica, prototipos y escenarios simulados, sin atribuir resultados a una empresa real.

## Alcance académico

- Trabajo aplicado, descriptivo y propositivo, con alcance principal de diseño.
- Caso de estudio construido sobre una aplicación transaccional y datos ficticios del autor.
- Marco OKR como eje principal para la planificación comercial y operativa de salidas turísticas.
- Analítica descriptiva y predictiva íntegra como herramienta de evidencia para formular y seguir los OKR.
- Un ciclo demostrativo compuesto por un OKR estratégico y dos OKR tácticos alineados: comercial y operativo.
- Validación documental y conceptual mediante trazabilidad, consistencia, prototipos y escenarios simulados.
- Bibliografía final de hasta 15 fuentes efectivamente citadas, con prioridad 2022–2026 y excepciones fundacionales justificadas.

## Requisitos académicos

- **RA-701:** la nueva versión se construirá en una fuente y entregables independientes; los archivos y entregables de la SPEC 006 permanecerán intactos.
- **RA-702:** título, pregunta, objetivo general, objetivos específicos, conclusiones y resumen deberán expresar el mismo alcance integrado.
- **RA-703:** el problema distinguirá la brecha analítica de la brecha de ejecución estratégica, sin afirmar efectos empresariales no medidos.
- **RA-704:** el documento conservará el diseño como compromiso principal y usará los estados definidos en `docs/change-status.md`.
- **RA-705:** no se reducirá el modelo descriptivo ni predictivo ya aprobado, pero se presentará como herramienta subordinada al ciclo de gestión OKR.
- **RA-706:** el marco conceptual distinguirá objetivo, resultado clave, KPI, iniciativa, indicador adelantado, indicador rezagado y guardarraíl.
- **RA-707:** los OKR propuestos deberán derivarse de prioridades de planificación; la evidencia analítica sustentará sus líneas base, métricas y revisiones sin sustituir la decisión estratégica.
- **RA-708:** la lista final tendrá entre 10 y 15 fuentes según necesidad; toda incorporación deberá tener uso definido, texto verificable y evaluación crítica.
- **RA-709:** el componente OKR utilizará al menos una fuente metodológica reciente y una fuente académica reciente; se priorizarán Schett (2026) y Silva y Santos (2024), sujetas a revisión crítica y conciliación APA 7.
- **RA-710:** las notas de clase y guías proporcionadas se usarán para alinear el enfoque con el módulo 5, pero no sustituirán el sustento bibliográfico publicado.
- **RA-711:** cada KR deberá declarar métrica, línea base, meta, plazo, fuente, responsable y relación causal esperada con el objetivo.
- **RA-712:** los escenarios y valores demostrativos se identificarán como simulados y no constituirán resultados de implementación.
- **RA-713:** ningún título o subtítulo continuará directamente con otro título; cada apartado incluirá texto introductorio sustantivo.
- **RA-714:** toda figura y tabla nueva se anunciará, interpretará y atribuirá conforme a APA 7 y la plantilla institucional.
- **RA-715:** la validación comprobará trazabilidad problema–objetivo–KPI–predicción–KR–iniciativa–decisión y no equivaldrá a validación empresarial.

## Requisitos funcionales y de diseño

- **RT-701:** representar ciclos, objetivos, KR, iniciativas, responsables, revisiones y dependencias.
- **RT-702:** vincular cada KR con uno o más KPI o salidas predictivas, sin confundir la métrica de seguimiento con el objetivo cualitativo.
- **RT-703:** incluir un OKR estratégico trimestral y dos OKR tácticos alineados, uno comercial y otro operativo.
- **RT-704:** combinar indicadores adelantados y rezagados cuando exista una relación defendible.
- **RT-705:** incorporar guardarraíles que eviten mejorar ocupación o ingresos a costa de cancelaciones, calidad o sobrecarga operativa.
- **RT-706:** mostrar línea base, meta, valor actual, tendencia, semáforo y confianza o limitación de los datos.
- **RT-707:** conservar la decisión humana; predicciones y semáforos apoyarán decisiones, pero no ejecutarán acciones comerciales u operativas automáticamente.
- **RT-708:** documentar la cadencia de formulación, revisión periódica y cierre con aprendizaje.
- **RT-709:** ampliar el modelo TO-BE y los prototipos sin declarar cambios implementados en frontend, backend o base de datos.

## Entregables previstos

1. Matriz de impacto de SPEC 006 a SPEC 007.
2. Plan y tareas trazables de SPEC 007.
3. Matriz bibliográfica ampliada y notas críticas de las nuevas fuentes.
4. Fuente Markdown independiente de la monografía integrada.
5. Modelo conceptual OKR–analítica.
6. Ficha del ciclo OKR y matriz de alineación estratégico–táctica.
7. Prototipos del módulo OKR y escenarios simulados.
8. Matriz de trazabilidad ampliada.
9. DOCX y PDF independientes de SPEC 007.
10. Auditorías iniciales, correcciones y auditorías finales de cada bloque.

## Exclusiones

- Modificar o sobrescribir los Markdown, DOCX, PDF, figuras y anexos aprobados en SPEC 006.
- Implementar el módulo OKR en el código durante la fase documental.
- Refactorizar autenticación u otros componentes no vinculados con el nuevo diseño.
- Presentar datos ficticios como observaciones reales de una operadora.
- Afirmar mejoras en ocupación, ingresos, precisión o coordinación sin evidencia ejecutada.
- Convertir todos los KPI operativos en KR o todo el trabajo habitual en OKR.
- Vincular el cumplimiento de OKR con remuneración o evaluación individual.
- Automatizar decisiones a partir de pronósticos o semáforos.

## Supuestos y dependencias

- La estructura institucional y los nombres oficiales permanecen sin cambios.
- El campo `TUTOR: Por definir` se mantiene hasta confirmación del autor.
- La aplicación y la base de datos funcionan como contexto técnico, pero la construcción de SPEC 007 no depende de modificar su código.
- Las fuentes nuevas se incorporarán solo después de verificar texto, metadatos, pertinencia y uso admisible.
- Los valores de línea base y meta del caso demostrativo serán simulados y se identificarán de forma visible.

## Riesgos y controles

| Riesgo | Control |
|---|---|
| Ampliación excesiva del alcance | Limitar OKR a planificación de salidas y a tres OKR demostrativos alineados. |
| Confundir KPI con KR | Exigir definición, propósito, línea base, meta y trazabilidad de cada elemento. |
| Presentar metas simuladas como resultados | Rotular escenarios y valores como simulados en texto, tablas y figuras. |
| Debilitar el componente predictivo | Mantener RA-705 y reutilizar sin recorte los artefactos aprobados como evidencia para OKR. |
| Bibliografía redundante | Incorporar fuentes solo mediante una matriz concepto–fuente–uso y un máximo de 15. |
| Convertir el diseño en una promesa de implementación | Aplicar los estados de cambio y auditar verbos, evidencias y conclusiones. |
| Duplicar o dañar la versión vigente | Trabajar en rutas y entregables independientes y verificar hashes o fechas antes del cierre. |

## Criterios de aceptación

- Existe una matriz completa que clasifica cada sección de la monografía vigente como conservar, ajustar, reemplazar o agregar.
- La nueva pregunta y los seis objetivos forman una cadena coherente y verificable.
- Cada requisito RA-701 a RA-715 y RT-701 a RT-709 tiene al menos una tarea asociada.
- El diseño incluye un OKR estratégico y dos tácticos con KPI, línea base, meta, fuente, responsable, iniciativas y guardarraíles.
- La propuesta explica cómo la analítica descriptiva y predictiva informa el seguimiento sin automatizar decisiones.
- La bibliografía contiene como máximo 15 referencias, todas citadas y sin referencias huérfanas.
- Los archivos de SPEC 006 permanecen sin cambios.
- Las auditorías finales no conservan hallazgos críticos ni importantes.

