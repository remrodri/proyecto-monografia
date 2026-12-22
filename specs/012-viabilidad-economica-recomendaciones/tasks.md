# Tareas — SPEC 012

- [x] **T-1201. Auditar contrato económico y decisiones pendientes.** Relación: todos los requisitos.
  - Reglas congeladas en `docs/economic-planning-rules.md`; auditoría inicial corrigió el uso ambiguo de `createdAt`; auditoría final aprobada.
- [x] **T-1202. Evolucionar la salida y contratos backend.** Relación: RT-1201 a RT-1208, RT-1212, RT-1214.
  - `Date_Ranges` admite una instantánea económica opcional; el backend valida importes, mínimo operativo y secuencia temporal, calcula punto de equilibrio y conserva registros legados como `economic-data-missing`. Build, 13/13 pruebas específicas y 139/139 pruebas totales aprobadas. Auditoría final sin hallazgos críticos ni importantes.
- [x] **T-1203. Incorporar formulario de planificación económica.** Relación: RT-1201 a RT-1208, RT-1215.
  - Plan (2026-11-23): extender el tipo de salida del frontend con la instantánea y la evaluación económicas de T-1202; crear esquema de validación (importes BOB con dos decimales, precio positivo, mínimo operativo entero, orden `planningStartedAt < decisionDeadline < startDate`); añadir utilidades puras de precarga, construcción de carga y vista previa de cálculo; incorporar cinco secciones con ayudas claras y resumen en el diálogo existente de creación/edición de salidas (`DateManager` → `DateSelectorForm`); conservar salidas sin plan y no enviar planes incompletos; propagar errores backend de forma comprensible; cubrir 15 pruebas mínimas; ejecutar build, regresión, lint dirigido y regresión backend proporcional; auditar inicial y finalmente.
  - Cierre: formulario integrado en creación y edición, con 17/17 pruebas específicas, 69/69 frontend, build aprobado, lint sin errores y 13/13 pruebas proporcionales backend. Auditoría final aprobada; no se inició T-1204.
- [x] **T-1204. Generar y migrar datos ficticios económicos.** Relación: RT-1212, RT-1213; RA-1202.
  - Generador `t1204-v1` aplicado a 418 salidas simuladas con respaldo, semilla estable y huella `8ee500df...2204`; segunda aplicación con cero cambios. Verificación persistida: 418 planes y cero inválidos. Build y 145/145 pruebas backend aprobadas; auditoría final sin hallazgos críticos ni importantes.
- [x] **T-1205. Implementar cálculo y endpoints de viabilidad.** Relación: RT-1204 a RT-1209, RT-1212.
  - Endpoint aditivo `GET /api/v1/analytics/departures/:id/economics` con contrato `1.4.0`/`t1205-v1`; separa confirmados y estimación vigente, mínimo, faltantes y resultado planificado. Build, 9/9 pruebas específicas y 154/154 totales aprobadas. Auditoría final sin hallazgos críticos ni importantes.
- [x] **T-1206. Implementar recomendación gradual configurable.** Relación: RT-1208 a RT-1211; RA-1203, RA-1204.
  - Contrato económico elevado a `1.5.0`/`t1206-v1`; combina viabilidad y urgencia separadas con umbrales validados 50 %/25 %, corte reproducible y cinco niveles, siempre con decisión humana. Build, 18/18 pruebas específicas y 163/163 totales aprobadas; auditoría final sin hallazgos críticos ni importantes.
- [x] **T-1207. Integrar la presentación frontend.** Relación: RT-1209 a RT-1211, RT-1215.
  - El detalle de salida consume el contrato económico `1.5.0` con el mismo horizonte de predicción, distingue resultados confirmados y estimados, explica costos y mínimos en lenguaje claro y presenta fecha de referencia, días restantes y acciones a evaluar sin decisiones automáticas. Build aprobado, 74/74 pruebas frontend y lint dirigido sin errores. La auditoría inicial detectó una referencia temporal ambigua; fue corregida y la auditoría final aprobó T-1207 sin hallazgos críticos ni importantes.
- [x] **T-1208. Ejecutar escenarios, regresión y verificación integral.** Relación: todos los requisitos.
  - Escenarios económicos y temporales aprobados; se añadió prueba HTTP de autenticación, roles, parámetros, contrato, privacidad y decisión humana. Backend: 24 suites, 167/167 y build; frontend: 15 archivos, 74/74 y build. El autor confirmó previamente la presentación visual y solicitó no repetir la navegación. Auditoría final sin hallazgos críticos ni importantes.
- [x] **T-1209. Realizar auditoría inicial, correcciones y auditoría final.** Relación: todos los requisitos.
  - Auditoría integral T-1201–T-1208 aprobada. RT-1201 a RT-1217 y RA-1201 a RA-1204 trazados; CAM-015 implementado y probado técnicamente con datos ficticios, no validado empresarialmente.

## Condición de cierre

SPEC 012 quedó cerrada técnicamente el 2026-11-24 con fórmulas y estados reproducibles, datos ficticios trazables, compatibilidad preservada, pruebas y builds aprobados y auditoría final sin hallazgos críticos ni importantes. La validación empresarial permanece pendiente y fuera de este cierre.

