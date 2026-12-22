# Tareas — SPEC 013

- [x] **T-1301. Congelar reglas temporales, estados y prioridad.** Relación: RT-1301, RT-1302, RT-1307, RT-1308; RA-1302.
  - Contrato documentado en `docs/analytics-decision-presentation-rules.md`: fechas diferenciadas, corte histórico, precedencia única, ocho grupos de prioridad, desempates reproducibles y diez casos de control. Implementación pendiente de tareas posteriores.
- [x] **T-1302. Consolidar el resumen administrativo y los mensajes.** Relación: RT-1303, RT-1305, RT-1311; RA-1303.
  - Resumen implementado antes del detalle con situación, evidencia, fecha, resultado firmado y acción; lectura histórica sin acciones vigentes y duplicaciones retiradas. Pruebas dirigidas 20/20 y auditoría final aprobada; build reservado para T-1310.
- [x] **T-1303. Reorganizar el detalle mediante revelado progresivo.** Relación: RT-1304, RT-1313, RT-1318; RA-1303.
  - Resumen visible y dos secciones plegables accesibles implementadas; contenido íntegro y desplazamientos internos retirados. Pruebas dirigidas 16/16 y auditoría final aprobada; revisión visual multidispositivo reservada para T-1310.
- [x] **T-1304. Inventariar y migrar nombres ficticios persistidos.** Relación: RT-1306, RT-1317; RA-1301, RA-1304.
  - Ocho nombres de paquetes simulados fueron respaldados y reemplazados mediante script determinista; reservas y actividades no requirieron cambios. La huella protegida de relaciones y metadatos se conservó, la segunda ejecución produjo cero cambios y la consulta transversal terminó con cero marcas visibles residuales. Auditoría final aprobada; builds reservadas para T-1310.
- [x] **T-1305. Corregir nombres visibles y formatos.** Relación: RT-1306, RT-1310, RT-1314; RA-1301.
  - El autor confirmó cero apariciones visibles de “simulado”. Los filtros usan `dd/mm/aaaa`, validan fechas reales y traducen a ISO solo al consultar; “Actualizado” fue sustituido por la fecha de generación de la consulta con aclaración explícita. La salida histórica conserva corte y ausencia de acciones vigentes. Pruebas dirigidas 9/9 y auditoría final aprobada; build reservado para T-1310.
- [x] **T-1306. Jerarquizar KPI, estados y listado de salidas.** Relación: RT-1307 a RT-1309, RT-1312, RT-1318.
  - Cuatro KPI operativos visibles y finanzas secundarias plegables; estados decisionales textuales calculados en backend, orden `Atención primero` reproducible y alternativa cronológica. Paginación por cursor de 20 filas, sin duplicados ni carga visible de 100 registros. Frontend 7/7, tipado backend/frontend aprobado y verificación directa sobre MongoDB; auditoría final aprobada. Builds reservadas para T-1310.
- [x] **T-1307. Simplificar el gráfico mensual de recaudación.** Relación: RT-1315, RT-1316, RT-1318.
  - Eje reducido a cero y máximo abreviados, tres guías, máximo adaptable y valores exactos accesibles por barra. Se corrigió `Recaudación`, se retiró la ayuda flotante superpuesta y se añadió estado sin datos. Pruebas 3/3, tipado aprobado y auditoría final sin hallazgos críticos ni importantes; build/revisión visual reservados para T-1310.
- [x] **T-1308. Verificar compatibilidad y exclusiones.** Relación: RT-1317; RA-1301 a RA-1304.
  - Fórmula económica, contrato descriptivo, orden cronológico, autenticación/roles, privacidad, decisión humana, predicción, opacidad, fondo y conteos de base preservados. Pruebas dirigidas 13/13 con una repetición aislada por lentitud, tipado backend/frontend aprobado y auditoría final sin hallazgos críticos ni importantes. Observación operativa: cambios backend T-1304/T-1306 aún locales, no afecta compatibilidad pero requiere commit/push del autor.
- [x] **T-1309. Ejecutar pruebas dirigidas y escenarios.** Relación: todos los requisitos.
  - Frontend 46/46 y backend 77/77 pruebas dirigidas aprobadas; 123/123 en total. El primer intento backend no inició MongoDB temporal dentro del entorno restringido y la repetición habilitada aprobó sin modificar código. Matriz de escenarios y auditorías registradas; builds reservadas para T-1310.
- [x] **T-1310. Ejecutar cierre integral.** Relación: todos los requisitos.
  - Regresión completa aprobada: backend 25 suites y 177/177 pruebas; frontend 17 archivos y 84/84 pruebas. Builds backend/frontend y lint dirigido aprobados. La revisión visual confirmó la escala legible de Reportes, la tabla analítica acotada y el comportamiento adaptable; se corrigieron el texto singular y la superposición en ancho reducido.
- [x] **T-1311. Realizar auditoría inicial, correcciones y auditoría final.** Relación: todos los requisitos.
  - La auditoría inicial detectó concordancia singular incorrecta y pérdida de legibilidad en ancho reducido. Ambas se corrigieron, probaron y verificaron visualmente. Auditoría final aprobada sin hallazgos críticos ni importantes; SPEC 013 queda implementada y probada técnicamente, no validada empresarialmente.

## Condición de cierre

SPEC 013 se cerrará cuando la interfaz priorice la decisión administrativa, conserve toda la evidencia y los contratos, el reporte sea legible, las exclusiones se mantengan intactas, las pruebas y builds finales aprueben y la auditoría final no deje hallazgos críticos ni importantes.

