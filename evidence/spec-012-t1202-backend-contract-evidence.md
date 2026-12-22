# Evidencia T-1202 — Contrato económico backend

## Resultado

T-1202 queda implementada y probada técnicamente. La colección `Date_Ranges` admite un plan económico opcional sin invalidar registros existentes. Esta tarea no cargó planes en la base de datos ni modificó el frontend.

## Contrato incorporado

- moneda fija BOB;
- costos fijos: transporte, guía, administración, hospedaje fijo y otros;
- costos variables por turista: alimentación, entradas, hospedaje, seguro y otros;
- precio por turista;
- mínimo operativo opcional, entero y positivo;
- `planningStartedAt < decisionDeadline < startDate`;
- procedencia manual o simulada, versión `t1202-v1` y actualización controlada por servidor.

Los importes admiten como máximo dos decimales, son finitos y no negativos; el precio es positivo. Transporte, guía, alimentación y entradas deben estar presentes, aunque puedan valer cero.

## Cálculo reproducible

El caso de control produjo:

| Concepto | Resultado |
|---|---:|
| Costos fijos totales | Bs 2.800 |
| Costo variable por turista | Bs 150 |
| Margen por turista | Bs 350 |
| Mínimo económico | 8 turistas |
| Mínimo final | 8 turistas |

También se verificaron redondeo hacia arriba, precedencia del mínimo operativo, margen no positivo, mínimo superior a capacidad y ausencia compatible de plan.

## Compatibilidad y seguridad

- Una salida antigua sin plan continúa disponible y expone `economic-data-missing`, sin inventar importes.
- Un mínimo mayor que la capacidad se conserva y expone `capacity-insufficient`.
- Un margen cero o negativo no publica un mínimo numérico.
- La fecha de actualización recibida del cliente se reemplaza por la fecha del servidor.
- El esquema de persistencia y la API exigen que el mínimo operativo sea entero.
- No se modificaron reservas, pagos, turistas, predicciones ni contratos analíticos cerrados.

## Verificación ejecutada

- Compilación backend: aprobada.
- Pruebas específicas de fórmula y contrato: 13/13 aprobadas.
- Regresión backend completa: 19 suites, 139/139 pruebas aprobadas.
- Auditoría inicial: dos hallazgos importantes corregidos.
- Auditoría final: aprobada sin hallazgos críticos ni importantes.

## Límites

El contrato está probado técnicamente sobre datos de prueba. La captura frontend corresponde a T-1203; la generación y migración de planes ficticios a T-1204; los resultados analíticos y recomendaciones a T-1205–T-1207. No existe validación empresarial.
