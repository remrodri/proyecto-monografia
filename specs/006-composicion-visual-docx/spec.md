# SPEC 006 — Composición visual y edición final del DOCX

## Estado

`AUDITORÍA FINAL APROBADA` — 2026-11-12. Documento DOCX y PDF de comprobación compuestos y revisados.

## Propósito

Transformar la versión académica aprobada en Markdown en un documento final legible, coherente y presentable conforme a la plantilla institucional, la guía metodológica y APA 7, sin alterar el alcance ni presentar el diseño como implementación.

## Entradas

- Manuscrito Markdown aprobado.
- Plantilla institucional de carátula y estructura.
- Guía metodológica del docente.
- Artefactos de diseño de las SPEC 001 a 005.
- Plan de recursos visuales.

## Requisitos académicos y editoriales

- **RA-601:** ningún título o subtítulo deberá estar seguido inmediatamente por otro título; cada apartado tendrá un párrafo introductorio sustantivo.
- **RA-602:** toda figura y tabla deberá cumplir una función explicativa o probatoria y estar mencionada e interpretada en el texto.
- **RA-603:** figuras y tablas llevarán numeración, título y nota de fuente o elaboración propia conforme a APA 7 y a la plantilla institucional.
- **RA-604:** el documento incluirá índice general, índice de figuras e índice de tablas actualizables.
- **RA-605:** los diagramas anchos utilizarán orientación horizontal o una composición que garantice su legibilidad.
- **RA-606:** los anexos deberán ser comprensibles desde el documento entregable y no depender exclusivamente de rutas internas del repositorio.
- **RA-607:** la composición conservará la separación entre AS-IS y TO-BE y los estados reales de los componentes.
- **RA-608:** la versión final será renderizada y revisada página por página antes de aprobarse.
- **RA-609:** la portada conservará sin modificaciones los nombres institucionales oficiales y mostrará el campo `TUTOR: Por definir` hasta recibir el nombre confirmado.
- **RA-610:** las figuras usarán una estética sobria, legible en color y escala de grises, sin depender exclusivamente del color y con texto no menor a 9 puntos en el DOCX final.
- **RA-611:** cada figura conservará una fuente SVG editable y una versión insertable de alta resolución cuando Word la requiera.
- **RA-612:** las tablas repetirán encabezados, evitarán dividir filas y usarán orientación horizontal cuando su ancho lo exija.
- **RA-613:** cada figura y tabla será anunciada antes de aparecer e interpretada después, sin quedar separada de su título o nota.
- **RA-614:** el archivo final tendrá metadatos de título y autor, revisión ortográfica en español, enlaces comprobados y ausencia de rutas internas o campos provisionales no declarados.
- **RA-615:** el DOCX se verificará en Microsoft Word y se generará un PDF de comprobación con contenido equivalente.
- **RA-616:** la introducción y el cierre declararán explícitamente el aporte original como diseño integral orientado a decisiones, sin presentarlo como implementación.
- **RA-617:** el documento incluirá una matriz que relacione indicador, predicción, interpretación y acción posible, preservando la decisión humana.
- **RA-618:** la propuesta mostrará fichas de calidad de datos y del modelo con advertencias, vigencia, horizonte, error y límites de uso.
- **RA-619:** la trazabilidad integrará problema, objetivos, datos, indicadores, componentes, interfaces, decisiones y validación.
- **RA-620:** los anexos C y D documentarán el diccionario resumido y escenarios simulados autocontenidos, sin atribuir resultados a una empresa real.

## Recursos visuales previstos

1. Diagrama de Ishikawa.
2. Árbol de problemas.
3. Flujo de selección bibliográfica.
4. Procedimiento de investigación.
5. Comparación AS-IS/TO-BE.
6. Modelo de datos objetivo.
7. Arquitectura analítica.
8. Flujo predictivo por cortes.
9. Interfaces principales.

Las tablas principales se conservarán y formalizarán según `evidence/visual-resource-plan.md`. No se agregarán recursos decorativos ni gráficos simulados que puedan confundirse con resultados empíricos.

## Exclusiones

- Modificación del título, pregunta, objetivos o alcance de la investigación.
- Implementación del módulo analítico.
- Incorporación de resultados empíricos no ejecutados.
- Ampliación del máximo aprobado de diez referencias.
- Inclusión automática de dedicatoria, agradecimientos, resumen en inglés, cronograma o lista de abreviaturas sin requisito institucional confirmado.
- Automatización de decisiones comerciales u operativas a partir de predicciones.
- Incorporación de nuevas variables, modelos o funcionalidades fuera de los artefactos aprobados.

## Decisiones editoriales confirmadas

- No se agregarán páginas preliminares nuevas mientras no exista una exigencia institucional confirmada.
- Se mantendrá el orden preliminar disponible: carátula, resumen, índice general, índice de figuras, índice de tablas e introducción.
- Los nombres oficiales de universidad, facultad, dirección y diplomado se conservarán tal como aparecen en la plantilla aprobada.
- La portada reservará el campo `TUTOR: Por definir`.
- La tabla de control de recursos será evidencia interna del proyecto y no formará parte del cuerpo de la monografía.
- La numeración de páginas seguirá la plantilla y se comprobará durante la composición, sin imponer una convención no confirmada.

## Criterios de aceptación

- La detección automática encuentra cero títulos consecutivos sin texto.
- Las figuras previstas que se mantengan en el documento son legibles y trazables a contenido aprobado.
- Todas las tablas y figuras incluidas tienen número, título, nota y referencia en el texto.
- Los tres índices se actualizan correctamente.
- No existen tablas, imágenes o párrafos cortados, superpuestos o fuera de márgenes.
- Citas y referencias conservan correspondencia y formato legible.
- El DOCX se abre correctamente y su renderizado final no presenta defectos visuales.
- La auditoría final no conserva hallazgos críticos ni importantes.
- La versión entregable no contiene viudas, huérfanas, títulos aislados al final de página ni páginas vacías producidas por la composición.
- Las siglas se definen en su primera aparición y los indicadores expresan unidad y denominador cuando corresponde.
- El DOCX y el PDF de comprobación contienen las mismas secciones, figuras y tablas.

## Estado de los entregables

- Continuidad expositiva: `CORREGIDA Y AUDITADA`.
- Ishikawa y árbol de problemas: `CONSTRUIDOS Y AUDITADOS` en fuente.
- Figuras 3 a 9: `CONSTRUIDAS Y AUDITADAS`.
- Normalización de tablas: `COMPLETADA Y AUDITADA`.
- DOCX actualizado: `COMPUESTO`.
- Auditoría visual final: `APROBADA`.

