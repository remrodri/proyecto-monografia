# Evidencia T-1203 — Formulario de planificación económica

## Resultado

El diálogo existente de creación y edición de salidas incorpora opcionalmente un formulario económico. Las salidas antiguas sin plan continúan editables y un plan existente se precarga completo sin perderse al modificar otros campos.

## Presentación

El formulario se organiza en cinco secciones comprensibles:

1. costos fijos de la salida;
2. costos por cada turista;
3. precio y mínimo operativo;
4. fechas de planificación;
5. resumen calculado.

Las ayudas explican costo fijo, costo por turista, margen, punto de equilibrio, mínimo operativo y fecha límite. Los importes se muestran en bolivianos y se aclara que son valores planificados, no registros contables ni rentabilidad real.

## Reglas verificadas

- Importes finitos, no negativos y con máximo dos decimales.
- Precio obligatorio mayor que cero.
- Mínimo operativo opcional, entero y positivo.
- Orden `planningStartedAt < decisionDeadline < startDate`.
- Campos opcionales iniciados en cero y requeridos sin valores inventados.
- Vista previa del mínimo económico y final, sin usar porcentaje de capacidad.
- Advertencias claras para margen no positivo y mínimo superior a capacidad.
- El formulario no envía moneda, versión, actualización ni procedencia; el backend asigna la procedencia manual.
- Un plan incompleto no se envía cuando la opción permanece desactivada.

## Caso de control

La interfaz reproduce costos fijos Bs 2.800, costo variable Bs 150, margen Bs 350 y mínimo económico/final de 8 turistas. Si la capacidad es 7, conserva 8 y explica la insuficiencia.

## Verificación

- Pruebas de esquema, cálculo, carga, compatibilidad y errores: 15/15.
- Pruebas de renderizado de secciones, resumen y advertencias: 2/2.
- Total específico T-1203: 17/17.
- Regresión frontend: 14 archivos, 69/69 pruebas.
- Build frontend: aprobado.
- Lint dirigido: 0 errores; 1 aviso preexistente de Fast Refresh en el contexto.
- Compatibilidad backend T-1202: 13/13 pruebas.

## Límites

No se cargaron planes en la base existente, no se generaron datos ficticios y no se incorporaron resultados económicos a Analítica. Esos trabajos corresponden a T-1204 y tareas posteriores. No existe validación empresarial ni verificación manual final en navegador en este corte.
