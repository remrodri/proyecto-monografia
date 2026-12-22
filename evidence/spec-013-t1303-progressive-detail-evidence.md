# Evidencia T-1303 — Detalle con revelado progresivo

## Implementación

- El resumen administrativo y las cuatro métricas básicas permanecen visibles.
- `Demanda y estimación` agrupa tendencia, valores exactos, ritmo, horizonte y predicción.
- `Costos y punto de equilibrio` agrupa costos, aporte unitario, mínimos, faltantes y resultados.
- Ambas secciones están cerradas inicialmente y se controlan mediante botones con `aria-expanded` y `aria-controls`.
- La gráfica se adapta al ancho disponible y la tabla ya no usa una altura máxima con desplazamiento interno.
- No se eliminó contenido analítico.

## Pruebas dirigidas

La primera ejecución detectó dos fallos esperados en pruebas heredadas que consultaban controles ahora cerrados. Se corrigieron las pruebas para abrir primero `Demanda y estimación`.

La ejecución final aprobó 3 archivos y 16/16 pruebas. Incluye apertura/cierre, estado ARIA, foco, vínculo con paneles, tendencia, predicción y panel económico.

Las builds, regresión integral y revisión visual en tamaños representativos permanecen reservadas para T-1310.

