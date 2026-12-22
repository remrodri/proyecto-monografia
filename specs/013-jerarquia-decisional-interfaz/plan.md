# Plan — SPEC 013

## Estado

`PLANIFICADO — CAMBIO DE ALCANCE CON AUDITORÍA FINAL APROBADA` — 2026-11-24. Construcción no iniciada.

## Objetivo de ejecución

Mejorar la jerarquía administrativa y la legibilidad de Analítica y Reportes sin cambiar los resultados ni la identidad visual aprobada.

## Fases

1. **Congelar reglas:** documentar corte histórico, precedencia de estados, orden de prioridad, desempates y superficies donde deben desaparecer marcas visibles de simulación.
2. **Resumen decisional:** crear la orientación principal y consolidar mensajes repetidos.
3. **Revelado progresivo:** reorganizar detalle en resumen, demanda/estimación y costos/punto de equilibrio.
4. **Tabla y KPI:** jerarquizar indicadores, aplicar estados decisionales, prioridad y carga acotada.
5. **Formato y adaptación:** fechas locales, resultados con signo, actualización adaptable y eliminación de desplazamientos internos innecesarios.
6. **Reporte de recaudación:** simplificar eje, líneas guía y etiquetas; conservar valores exactos accesibles y corregir textos.
7. **Migración de nombres ficticios:** inventariar campos y registros, crear respaldo, ejecutar `dry-run`, aplicar una transformación determinista e idempotente y verificar relaciones, metadatos y marcas residuales.
8. **Presentación de nombres:** comprobar que todas las superficies incluidas consumen los nombres persistidos sin reconstruir prefijos técnicos.
9. **Pruebas parciales:** ejecutar pruebas dirigidas después de cada bloque; reservar las builds y la regresión integral para el cierre.
10. **Auditoría inicial:** revisar en modo de solo lectura contra requisitos, evidencia y compatibilidad.
11. **Corrección condicional:** resolver hallazgos por severidad sin ampliar el alcance silenciosamente.
12. **Cierre integral:** ejecutar pruebas completas, builds de frontend y backend y revisión visual de tamaños representativos.
13. **Auditoría final:** aprobar únicamente sin hallazgos críticos ni importantes.

## Orden de implementación recomendado

El trabajo comenzará por el contrato temporal y los estados, porque determinan los textos y el orden de presentación. Después se modificará el detalle analítico y, finalmente, la vista general y Reportes. La opacidad no se tocará durante ninguna fase.

## Evidencia requerida

- Matriz de salidas históricas, próximas, sin mínimo, con déficit, con mínimo y completas.
- Pruebas de precedencia de estados y orden reproducible.
- Pruebas de corte temporal y ausencia de recomendación vigente en salidas históricas.
- Pruebas del resumen, secciones progresivas, fechas y resultados económicos.
- Pruebas de tabla acotada y ausencia de marcas visibles `simulado`.
- Inventario de colecciones/campos, respaldo, `dry-run`, conteos y huellas antes/después, segunda aplicación sin cambios y consulta final con cero marcas residuales dentro del alcance.
- Verificación del gráfico con cero, máximo, pocas guías y valor exacto accesible.
- Verificación con mouse, teclado y tamaños representativos.
- Regresión integral y builds al cierre.
- Auditorías inicial y final.

## Archivos previstos

- Frontend: componentes, formatos, estados, gráficos, tablas y pruebas de Analítica y Reportes.
- Backend: se prevé añadir el comando o script versionado necesario para inventario, respaldo lógico, `dry-run`, migración y verificación; no se modificarán rutas, contratos ni servicios de producción salvo actualización previa de esta spec.
- Datos: migración persistida de campos descriptivos ficticios mediante un proceso determinista, idempotente, respaldado y verificable; se preservarán identificadores, relaciones y metadatos de procedencia.
- Documentación: SPEC 013, reglas congeladas, evidencia, auditorías, `docs/change-status.md` y `MEMORY.md`.

## Riesgos y controles

- **Riesgo temporal:** mezclar actualización actual con corte histórico. Control: contrato temporal y casos de prueba.
- **Riesgo de simplificación excesiva:** ocultar evidencia necesaria. Control: revelado progresivo, no eliminación.
- **Riesgo de estados contradictorios:** aplicar etiquetas simultáneas. Control: precedencia única documentada.
- **Riesgo de modificar identidad visual:** tocar transparencia o fondo. Control: exclusión expresa y revisión de diff.
- **Riesgo de regresión:** alterar cálculos o contratos. Control: cliente tipado, pruebas existentes y builds finales.
- **Riesgo de pérdida de trazabilidad:** borrar la procedencia ficticia junto con los nombres visibles. Control: lista cerrada de campos, respaldo, preservación de metadatos y comparación antes/después.
- **Riesgo de afectar registros manuales:** aplicar una sustitución textual global. Control: seleccionar únicamente registros ficticios mediante metadatos verificables y abortar ante procedencia ambigua.

## Puertas de calidad

- Coherencia con SPEC 009, SPEC 011 y SPEC 012.
- Trazabilidad de RT/RA/tareas/evidencia.
- Coherencia temporal y decisión humana.
- Conservación de contenido, cálculos, contratos y procedencia ficticia.
- Claridad, accesibilidad y adaptación.
- Separación entre prueba técnica y validación empresarial.

