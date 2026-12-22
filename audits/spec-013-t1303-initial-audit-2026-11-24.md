# Auditoría inicial — SPEC 013 T-1303

## Alcance

Revisión de solo lectura de las secciones progresivas del detalle contra RT-1304, RT-1313, RT-1318 y RA-1303.

## Evidencia

- El resumen y las cuatro métricas permanecen visibles.
- `Demanda y estimación` y `Costos y punto de equilibrio` son acordeones cerrados inicialmente.
- Los encabezados son botones con `aria-expanded` y `aria-controls`.
- 16/16 pruebas dirigidas aprobadas después de adaptar dos pruebas antiguas al nuevo flujo.

## Hallazgos

### IMPORTANTE — Persisten desplazamientos internos dentro de la sección plegable

La gráfica mantiene `overflowX: auto` y un ancho mínimo de 520 px; la tabla de tendencia conserva `maxHeight: 220`. Al abrir la sección pueden aparecer desplazamientos horizontal y vertical dentro de una página que ya posee desplazamiento principal, en contradicción con RT-1313.

**Corrección requerida:** permitir que la gráfica se adapte al ancho disponible y retirar la altura máxima de la tabla en este detalle.

### MENOR — Evidencia accesible incompleta

La prueba comprueba apertura por clic y estado `aria-expanded`, pero no comprueba explícitamente que los encabezados sean enfocables y estén vinculados con sus paneles.

**Corrección requerida:** añadir aserciones de elemento botón, foco posible y `aria-controls` correspondiente. La verificación manual en tamaños y dispositivos representativos permanece para T-1310.

## Dictamen

`AUDITADO — REQUIERE CORRECCIÓN`.

No existen hallazgos críticos. Debe cerrarse el hallazgo importante antes de aprobar T-1303.

