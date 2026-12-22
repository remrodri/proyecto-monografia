# Auditoría inicial — SPEC 013 / T-1311

Fecha: 2026-11-25

## Dictamen inicial

Requiere correcciones antes del cierre.

## Hallazgos

1. **Importante — legibilidad adaptable:** en ancho reducido, las tarjetas de Reportes conservaban una altura y distribución de escritorio que podía superponerlas con el gráfico; el encabezado analítico también podía comprimir la fecha de generación.
2. **Menor — concordancia:** el estado con una persona faltante mostraba `Faltan 1 turistas` en la tabla y en el resumen.
3. **Observación no bloqueante:** el build frontend advierte que el paquete principal supera el tamaño recomendado.

## Correcciones requeridas

- Convertir la estructura de Reportes y encabezados analíticos a una distribución adaptable.
- Mantener desplazamiento horizontal explícito en la tabla cuando el ancho no sea suficiente.
- Aplicar singular y plural según la cantidad de turistas faltantes.
- Conservar la advertencia de tamaño como deuda técnica sin mezclarla con el cierre funcional.
