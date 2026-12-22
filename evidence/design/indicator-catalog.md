# Catálogo de indicadores

## Estado

`ESPECIFICADO` — 2026-11-12. Fórmulas de diseño, no resultados observados.

| ID | Indicador | Fórmula / regla | Unidad | Decisión apoyada |
|---|---|---|---|---|
| KPI-01 | Turistas vigentes | suma de turistas en reservas incluidas al corte | turistas | demanda confirmada/acumulada |
| KPI-02 | Reservas vigentes | conteo de reservas incluidas al corte | reservas | volumen transaccional |
| KPI-03 | Tamaño medio de grupo | KPI-01 / KPI-02; nulo si no hay reservas | turistas/reserva | comprender composición de demanda |
| KPI-04 | Ingreso reservado | suma de `totalPrice` de reservas incluidas | moneda | seguimiento comercial, no rentabilidad |
| KPI-05 | Pagos registrados | suma de pagos válidos hasta el corte | moneda | seguimiento de cobranza |
| KPI-06 | Ocupación confirmada | KPI-01 / capacidad × 100 | porcentaje | uso actual del cupo |
| KPI-07 | Cupos disponibles | máximo(capacidad − KPI-01, 0) | turistas | acciones comerciales u operativas |
| KPI-08 | Anticipación | diferencia entre creación de reserva e inicio | días; mediana y promedio | ventana de compra |
| KPI-09 | Ritmo de reservas | turistas añadidos en ventana / días de ventana | turistas/día | detectar aceleración o desaceleración |
| KPI-10 | Turistas esperados | salida del modelo para el corte | turistas | estimar demanda final |
| KPI-11 | Ocupación esperada | KPI-10 / capacidad × 100 | porcentaje | planificar recursos y cupos |
| KPI-12 | Brecha esperada | capacidad − KPI-10 | turistas | riesgo de baja ocupación o sobrecapacidad |
| KPI-13 | Error histórico MAE | promedio de `abs(real − predicción)` en prueba | turistas | monitorear precisión |

## Dimensiones y filtros

Periodo de salida, fecha de reserva, paquete, destino, tipo de tour, estado de salida y horizonte. El filtro temporal debe indicar si usa fecha de reserva o fecha de salida.

## Reglas de presentación

- Mostrar numerador y denominador en ocupación.
- No calcular ocupación si la capacidad es nula o inválida.
- Diferenciar confirmado de esperado.
- Mostrar moneda y periodo.
- Indicar corte, actualización y filtros activos.
- No etiquetar ingreso como utilidad o rentabilidad sin costos.

