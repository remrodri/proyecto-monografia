# Anexo C — Diccionario resumido de datos e indicadores

Este anexo reúne los elementos mínimos necesarios para interpretar las salidas analíticas de manera uniforme. Las definiciones corresponden al diseño TO-BE y no representan resultados calculados en una empresa real.

## C.1 Datos principales

Los datos se organizan alrededor de la salida turística. La tabla resume su finalidad analítica y las principales condiciones de calidad.

**Tabla C1**  
*Datos principales del diseño analítico*

| Dato | Unidad o tipo | Regla de calidad | Uso principal |
|---|---|---|---|
| Salida | identificador | único y asociado con un paquete | unidad central de análisis |
| Inicio y fin | fecha-hora | normalizados; fin no anterior al inicio | orden temporal y horizontes |
| Capacidad | turistas | entero positivo | ocupación y brecha |
| Estado de salida | categoría | vocabulario canónico | filtros y operación |
| Reserva | identificador | una sola salida y estado conocido | volumen y demanda |
| Turistas por reserva | turistas | entero positivo | demanda acumulada y final |
| Total reservado | moneda | valor no negativo y moneda explícita | seguimiento comercial |
| Pago | moneda y fecha | referencia válida y estado conocido | seguimiento de cobranza |
| Fecha de corte | fecha-hora | anterior al inicio de salida | preparación predictiva |
| Origen | categoría | `simulated` o `transactional` visible | interpretación y trazabilidad |

*Nota.* Elaboración propia. Los campos corresponden al contrato TO-BE.

## C.2 Indicadores

Cada indicador identifica fórmula, unidad y decisión asociada. Cuando un denominador no es válido, el resultado permanece no disponible en vez de sustituirse por cero.

**Tabla C2**  
*Diccionario resumido de indicadores*

| ID | Indicador | Fórmula o regla resumida | Unidad | Decisión apoyada |
|---|---|---|---|---|
| KPI-01 | Turistas vigentes | suma de turistas de reservas incluidas | turistas | observar demanda confirmada |
| KPI-02 | Reservas vigentes | conteo de reservas incluidas | reservas | observar volumen transaccional |
| KPI-03 | Tamaño medio de grupo | KPI-01 / KPI-02 | turistas/reserva | comprender composición |
| KPI-04 | Ingreso reservado | suma de precios incluidos | moneda | seguimiento comercial |
| KPI-05 | Pagos registrados | suma de pagos válidos al corte | moneda | seguimiento de cobranza |
| KPI-06 | Ocupación confirmada | KPI-01 / capacidad × 100 | porcentaje | evaluar uso actual del cupo |
| KPI-07 | Cupos disponibles | máximo(capacidad − KPI-01, 0) | turistas | valorar disponibilidad |
| KPI-08 | Anticipación | reserva a inicio de salida | días | analizar ventana de compra |
| KPI-09 | Ritmo de reservas | turistas añadidos / días de ventana | turistas/día | detectar aceleración |
| KPI-10 | Turistas esperados | salida del modelo para el corte | turistas | anticipar demanda final |
| KPI-11 | Ocupación esperada | KPI-10 / capacidad × 100 | porcentaje | anticipar utilización |
| KPI-12 | Brecha esperada | capacidad − KPI-10 | turistas | identificar presión o cupos ociosos |
| KPI-13 | MAE histórico | promedio de error absoluto | turistas | controlar precisión histórica |

*Nota.* Elaboración propia a partir del catálogo de indicadores especificado.

## C.3 Fichas de control

La ficha de calidad muestra fecha de evaluación, procedencia, completitud de campos obligatorios, fechas válidas, capacidad, estados, referencias y suficiencia histórica. La ficha del modelo muestra objetivo, corte, horizonte, versión, línea base, rango, MAE disponible, periodo de evaluación, fecha de generación y advertencias. Ambas fichas deben permanecer junto a la información que condicionan.

