# Tareas — SPEC 009

## Bloque A — Contrato y formulación

- [x] **T-901. Construir y aprobar el contrato de SPEC 009.**
  - Requisitos: RA-901 a RA-921; RT-901 a RT-914.
- [x] **T-902. Aprobar la ficha definitiva de investigación.**
  - Requisitos: RA-902, RA-903, RA-910 a RA-914, RA-918; RT-906 a RT-911.
- [x] **T-903. Aprobar la matriz metodológica.**
  - Requisitos: RA-914 y RA-917; RT-901 a RT-914.
- [x] **T-904. Verificar técnicamente periodo, unidad, variable y horizonte predictivo.**
  - Requisitos: RA-911, RA-912; RT-907 a RT-911 y RT-914.

## Bloque B — Gobierno documental

- [x] **T-905. Actualizar constitución, memoria y estados.**
  - Evidencia: `README.md`, `AGENTS.md`, `docs/constitution.md`, `docs/change-status.md` y `MEMORY.md`.
- [x] **T-906. Marcar SPEC 007 como histórica y preservar SPEC 006–008.**
  - Evidencia: estado `HISTÓRICA — NO VIGENTE` en SPEC 007 y registro `docs/legacy-register.md`.
- [x] **T-907. Crear la fuente limpia del manuscrito.**
  - Evidencia: `docs/manuscrito-2026/`, separada de `docs/monografia/`.
- [x] **T-908. Registrar y comprobar la eliminación de bibliometría.**
  - Evidencia: `docs/control-eliminacion-bibliometria.md`; cero menciones del término excluido en la fuente limpia.
  - Dictamen conjunto: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes.

## Bloque C — Capítulos

- [x] **T-909. Redactar y auditar el Capítulo I.**
  - Incluye: estrategia y modelo de negocio acotados como instrumentos diagnósticos, árbol de problemas e Ishikawa.
  - Evidencia: `docs/manuscrito-2026/01-capitulo-i.md`, dos figuras SVG, registro provisional de fuentes y auditorías T-909.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes; referencias definitivas conciliadas posteriormente en T-910.
- [x] **T-910. Seleccionar y auditar el corpus final de máximo diez fuentes.**
  - Evidencia: `docs/manuscrito-2026/05-referencias.md`, `docs/corpus-final-spec009.md` y `docs/matriz-concepto-fuente-spec009.md`.
  - Resultado: diez fuentes, siete de 2022–2026, seis DOI verificados, dos fuentes normativas y dos fuentes complementarias de OKR.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes.
- [x] **T-911. Redactar y auditar el Capítulo II sin bibliometría.**
  - Evidencia: `docs/manuscrito-2026/02-capitulo-ii.md` y auditorías T-911.
  - Resultado: antecedentes, marco conceptual, marco específico, normativa y modelo integrado con las diez fuentes de T-910.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes.
- [x] **T-912. Redactar y auditar metodología y diagnóstico del Capítulo III.**
  - Evidencia: `docs/manuscrito-2026/03-capitulo-iii.md`, figura metodológica y auditorías T-912.
  - Resultado: metodología, matriz, preparación descriptiva/predictiva/OKR, privacidad, calidad y diagnóstico AS-IS conciliado con SPEC 008.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes.
- [x] **T-913. Desarrollar y auditar el modelo OKR y la analítica.**
  - Evidencia: `docs/manuscrito-2026/04-capitulo-iv.md`, figuras 04–06 y auditorías T-913.
  - Resultado: modelo TO-BE, 9 KR, 6 iniciativas, 13 KPI, ciclo, retrospectiva simulada, predicción, arquitectura, escenarios y evaluación.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes.
- [x] **T-914. Redactar y auditar resultados, conclusiones y recomendaciones.**
  - Evidencia: apartados 4.11 a 4.16 de `docs/manuscrito-2026/04-capitulo-iv.md`.
  - Resultado: interpretación por niveles, respuesta a OE-1 a OE-5, conclusión general y específicas, limitaciones y recomendaciones.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos, importantes ni menores abiertos.

## Bloque D — Recursos y composición

- [x] **T-915. Diseñar y auditar tablas y diagramas.**
  - Evidencia: 22 tablas, 10 figuras SVG y `docs/control-tablas-figuras-spec009.md`.
  - Resultado: secuencias completas, cuatro diagramas nuevos, control de función, introducción, explicación, atribución y render.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos abiertos después de corregir la introducción de las tablas 8 y 16.
- [x] **T-916. Completar resumen, introducción, referencias y anexos.**
  - Evidencia: `00-preliminares.md`, `05-referencias.md`, `06-anexos.md` y `docs/control-citas-referencias-spec009.md`.
  - Resultado: resumen de 237 palabras, cinco palabras clave, introducción general, diez referencias conciliadas y cinco anexos citados desde el cuerpo.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos abiertos después de retirar metatexto interno del manuscrito.
- [x] **T-917. Componer y verificar visualmente el DOCX.**
  - Evidencia: `deliverables/Monografia_Rodrigo_Tucuman_Alarcon_SPEC009.docx` y auditorías `spec-009-t917-*` del 2026-11-21.
  - Resultado: 83 páginas A4; índices actualizados; 31 tablas, 10 figuras y 151 encabezados estructurados; numeración preliminar romana y cuerpo arábigo.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes después de corregir navegación, cierre del Anexo E, corte de identificadores y texto alternativo.
- [x] **T-918. Ejecutar auditoría global, corrección y auditoría final.**
  - Evidencia: `audits/spec-009-t918-initial-audit-2026-11-21.md`, `audits/spec-009-t918-correction-2026-11-21.md`, `audits/spec-009-t918-final-audit-2026-11-21.md` y `deliverables/Monografia_Rodrigo_Tucuman_Alarcon_SPEC009_FINAL.docx`.
  - Resultado: coherencia transversal de título, pregunta, cinco objetivos, metodología, modelo OKR, analítica, estados, citas, referencias, tablas, figuras y anexos; 83 páginas revisadas después de la corrección.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos, importantes ni menores abiertos.

## Bloque E — Instrumentos OKR

- [x] **T-919. Conciliar y auditar el libro de trabajo OKR para el ciclo demostrativo Q3 2026.**
  - Requisitos: RA-910 a RA-914, RA-922 a RA-925; RT-901 a RT-905.
  - Evidencia: `evidence/PROYECTO_2_OperadoraTurismo_OKR_Analitica_Q3_2026.xlsx`, `docs/matriz-conciliacion-excel-okr-q3-2026.md` y auditorías asociadas.
  - Dictamen: `AUDITORÍA FINAL APROBADA`; 125 fórmulas preservadas, sin referencias 2027 y fechas de check-in dentro del Q3 2026.

- [x] **T-920. Depurar y actualizar la monografía definitiva.**
  - Requisitos: RA-902, RA-910 a RA-918, RA-920, RA-926 y RA-927.
  - Resultado: tutor confirmado; aplicación web subordinada al modelo OKR; estado vigente de analítica descriptiva, tendencias y predicción; eliminación de identificadores internos; nombre final limpio y revisión visual de 83 páginas.
  - Dictamen: `AUDITORÍA FINAL APROBADA`, sin hallazgos críticos ni importantes.

- [x] **T-921. Ampliar el árbol de problemas y el diagrama de Ishikawa.**
  - Resultado: el árbol representa causas raíz, causas directas, problema central, efectos directos y efectos finales; el Ishikawa desarrolla seis dimensiones causales con causas secundarias vinculadas al diagnóstico.
  - Evidencia: fuentes actualizadas en `docs/manuscrito-2026/figuras/`, texto explicativo conciliado en el Capítulo I y entregable `deliverables/Monografia_Rodrigo_Tucuman_Alarcon_diagramas_actualizados.docx`.
  - Dictamen: `AUDITORÍA FINAL APROBADA`; 83 páginas revisadas, figuras completas, legibles y sin recortes.

## Matriz requisito–tarea principal

| Requisitos | Tarea principal |
|---|---|
| RA-901 a RA-904 | T-901, T-906 a T-908 |
| RA-905 a RA-909 | T-910, T-911 y T-916 |
| RA-910 a RA-918 | T-902, T-903 y T-909 a T-914 |
| RA-919 y RA-920 | T-915 y T-917 |
| RA-921 | T-912 y T-916 |
| RA-922 a RA-924 | T-909 y T-913 |
| RA-925 | T-919 |
| RT-901 a RT-905 | T-903 y T-913 |
| RT-906 a RT-914 | T-904, T-912 y T-913 |

