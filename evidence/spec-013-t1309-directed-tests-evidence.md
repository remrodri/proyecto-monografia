# Evidencia T-1309 — Pruebas dirigidas y escenarios

## Alcance

Se verificaron conjuntamente los bloques modificados por T-1302 a T-1308 sin ejecutar las builds reservadas para T-1310. La comprobación cubrió resumen decisional, lectura histórica, revelado progresivo, fechas locales, filtros dependientes, KPI, estados y prioridad, paginación, viabilidad económica, tendencias, predicción, privacidad, nombres visibles y gráfico mensual de recaudación.

## Resultados

- Frontend: 8 archivos de prueba, 46/46 casos aprobados.
- Backend: 8 suites, 77/77 casos aprobados.
- Total dirigido: 123/123 casos aprobados.
- No se modificó código funcional ni base de datos durante T-1309.
- No se ejecutaron builds, conforme al acuerdo de reservarlas para T-1310.

## Escenarios cubiertos

| Grupo | Evidencia comprobada |
|---|---|
| Decisión y temporalidad | Resumen único, lectura histórica, ausencia de acción vigente y resultado económico con signo. |
| Evidencia progresiva | Resumen visible, apertura accesible de demanda y costos, navegación por teclado y conservación del contenido. |
| Filtros y fechas | Formato local, validación de periodo, jerarquía destino → paquete → salida y limpieza de selecciones incompatibles. |
| Listado y KPI | Cuatro KPI primarios, finanzas secundarias, orden de atención, cursor y carga acotada. |
| Demanda y predicción | Tendencias diaria/semanal/mensual, horizontes 30/14/7, historia insuficiente, capacidad inválida y modelo vencido. |
| Viabilidad | Déficit, mínimo alcanzado, margen no positivo, capacidad insuficiente, urgencia gradual y decisión humana. |
| Privacidad y acceso | Autenticación, roles permitidos y ausencia de información personal o comprobantes en contratos analíticos. |
| Presentación | Nombres realistas visibles, recaudación correctamente escrita, eje simplificado, valores exactos accesibles y estado sin datos. |

## Incidencia de ejecución

El primer intento del backend falló antes de ejecutar los casos porque MongoDB temporal no pudo iniciarse dentro del entorno restringido, primero con 5 segundos y luego con 30 segundos. La repetición fuera de esa restricción inició la misma dependencia y aprobó 77/77 casos. Se clasifica como incidencia del entorno de ejecución, no como regresión del producto.

## Conclusión

Los escenarios dirigidos de SPEC 013 aprobaron sin fallos funcionales. T-1309 aporta evidencia suficiente para habilitar el cierre integral T-1310.
