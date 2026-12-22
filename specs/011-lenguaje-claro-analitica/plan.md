# Plan — SPEC 011

## Estado

`COMPLETADO` — 2026-11-24. Build, regresión, confirmación visual del autor y auditoría final aprobados.

## Objetivo de ejecución

Transformar la presentación del módulo de Analítica en una experiencia comprensible para personas no técnicas, preservando sin cambios sus cálculos, contratos y resultados.

## Fases

1. **Inventario:** recorrer todas las vistas y estados del módulo y registrar textos, códigos, métricas, ayudas, filtros, gráficos, tablas y recomendaciones.
2. **Contrato de lenguaje:** definir el diccionario centralizado, niveles de importancia, estructura de explicación, terminología y formatos.
3. **Indicadores y navegación:** mejorar títulos, tarjetas, filtros dependientes, tablas, leyendas, estados de carga, vacíos y errores.
4. **Tendencias y predicción:** explicar periodos incompletos, confirmados, estimados, horizonte, corte, actualización, MAE y limitaciones.
5. **Orientación para la planificación:** incorporar recomendaciones graduales, incluida la proximidad sin cupo mínimo, solo cuando existan los datos y reglas necesarias.
6. **Accesibilidad y adaptación:** comprobar mouse, teclado, toque, contraste textual, tamaños de pantalla y comportamiento de ayudas emergentes.
7. **Pruebas y evidencia:** ejecutar pruebas específicas, regresión, builds y escenarios representativos; registrar capturas o evidencia reproducible cuando sea posible.
8. **Auditoría inicial:** revisar en modo de solo lectura el cumplimiento de la spec y clasificar hallazgos.
9. **Corrección condicional:** resolver hallazgos en orden de severidad sin ampliar el alcance silenciosamente.
10. **Auditoría final:** repetir las puertas de calidad y aprobar solo sin hallazgos críticos ni importantes.

## Decisiones previas necesarias durante el inventario

- Identificar dónde se almacena actualmente el cupo mínimo y, si no existe, registrar la dependencia sin inventarlo.
- Identificar si existe una fecha límite interna de decisión; si no existe, la interfaz no mostrará una fecha ficticia.
- Definir umbrales de proximidad como configuración o regla documentada antes de generar recomendaciones.
- Comprobar si las métricas del modelo pueden explicarse solo en ayudas secundarias para no sobrecargar la vista principal.
- Confirmar que el catálogo analítico actual permite derivar destino → paquete → salida sin consultar colecciones transaccionales completas; registrar cualquier ausencia de relación como dependencia antes de ampliar el backend.

## Archivos previstos

- Frontend: componentes, ayudas, catálogo de mensajes, utilidades de formato y pruebas del módulo de Analítica.
- Backend: sin cambios funcionales previstos; solo se tocará si resulta indispensable exponer un dato ya definido por el contrato y el alcance se actualiza primero.
- Documentación: SPEC 011, evidencia, auditorías, `docs/change-status.md` y `MEMORY.md`.

## Evidencia requerida

- Inventario completo con correspondencia entre código/concepto y texto visible.
- Pruebas que impidan la exposición de códigos técnicos crudos.
- Escenarios de periodo incompleto, sin datos, historial insuficiente, capacidad inválida, modelo desactualizado y predicción disponible.
- Pruebas de destino → paquete → salida, reinicio al cambiar una selección superior, conservación solo de selecciones todavía válidas y mensajes sin opciones compatibles.
- Escenario de proximidad sin cupo mínimo cuando existan los datos requeridos; de lo contrario, dependencia documentada.
- Verificación de ayudas con mouse, teclado y toque, y en tamaños de pantalla representativos.
- Builds, suites específicas y regresión completa.
- Auditoría inicial, correcciones trazables y auditoría final.

## Puertas de calidad aplicables

- Coherencia con SPEC 008, SPEC 009 y SPEC 010.
- Claridad para público no técnico.
- Rigor metodológico de las explicaciones predictivas.
- Compatibilidad de contratos y resultados.
- Accesibilidad, privacidad y ausencia de decisiones automáticas engañosas.
- Trazabilidad entre requisitos, tareas, pruebas y evidencia.

