# Plan — SPEC 006

## Objetivo

Producir el documento DOCX final mediante un ciclo controlado de continuidad editorial, construcción visual, composición, renderizado y auditoría.

## Fases

1. Auditar la continuidad entre títulos y contenido.
2. Corregir todos los niveles sin párrafo introductorio.
3. Inventariar tablas, figuras y artefactos de diseño reutilizables.
4. Completar la matriz interna de control con número, ubicación, fuente, objetivo y estado de cada recurso.
5. Incorporar la declaración de aporte, matriz de decisiones, fichas de calidad/modelo y anexos C/D a partir del diseño aprobado.
6. Auditar que estos recursos no amplíen el alcance ni presenten resultados simulados como reales.
7. Construir las figuras 3 a 9 en SVG y versión insertable, sin introducir funcionalidades o resultados nuevos.
8. Seleccionar y formalizar las tablas esenciales.
9. Insertar figuras, tablas e índices en el DOCX institucional.
10. Aplicar formato APA 7 y reglas institucionales de portada, márgenes, jerarquía, metadatos y ortografía.
11. Revisar siglas, unidades, denominadores, enlaces, DOI, rutas internas y campos provisionales.
12. Renderizar el documento completo y revisar cada página, incluidas viudas, huérfanas, cortes y páginas vacías.
13. Comparar DOCX y PDF de comprobación.
14. Corregir hallazgos de contenido, legibilidad o composición.
15. Ejecutar la auditoría final y registrar el dictamen.

## Evidencias

- `evidence/visual-resource-plan.md`.
- Figuras fuente y versiones insertables.
- DOCX final.
- Render de revisión.
- Auditorías inicial y final de la SPEC 006.

## Riesgos y controles

- **Exceso visual:** limitar los recursos a los que expliquen relaciones relevantes.
- **Texto ilegible:** usar páginas horizontales y verificar el renderizado.
- **Confusión entre diseño y resultados:** identificar prototipos y datos simulados explícitamente.
- **Índices desactualizados:** actualizar campos en Word antes de la auditoría final.
- **Pérdida de contenido aprobado:** construir desde las fuentes Markdown y verificar recuentos y secciones.
- **Requisitos preliminares desconocidos:** no incorporar páginas nuevas sin confirmación; registrar el pendiente sin bloquear la composición.
- **Tutor no confirmado:** conservar `Por definir` como campo explícitamente pendiente.

## Puertas de calidad

- Continuidad expositiva.
- Correspondencia entre texto y recurso visual.
- Cumplimiento APA 7 e institucional.
- Legibilidad página por página.
- Coherencia transversal con las SPEC 001 a 005.
- Equivalencia entre DOCX y PDF de comprobación.
- Ausencia de datos internos, rutas de trabajo y campos técnicos en el entregable.

