# Diseño de datos TO-BE

## Estado

`ESPECIFICADO` — 2026-11-12. No implementado.

## Unidad central: salida turística

`TourDeparture` representa una instancia programada de un paquete.

| Campo | Tipo lógico | Regla |
|---|---|---|
| `id` | identificador | estable y único |
| `tourPackageId` | referencia | obligatorio; paquete activo o históricamente válido |
| `startAt` / `endAt` | fecha-hora UTC | obligatorias; `endAt >= startAt` |
| `capacity` | entero | obligatorio y mayor que cero |
| `status` | enum | `draft`, `open`, `confirmed`, `completed`, `cancelled` |
| `salesOpenAt` / `salesCloseAt` | fecha-hora | opcionales; cierre no posterior al inicio |
| `guides` | referencias | lista opcional |
| `simulation` | objeto | procedencia, semilla y escenario cuando sea ficticia |
| `createdAt` / `updatedAt` | fecha-hora | auditoría |

La implementación podrá evolucionar `Date_Ranges` o migrar a una colección explícita. El contrato de dominio es independiente de esa decisión física.

## Entidades relacionadas

- `Booking`: salida, paquete, turistas, total, estado y timestamps.
- `Tourist`: persona asociada a una reserva; sus atributos se minimizan para analítica.
- `TourPackage`: destino, tipo, duración, precio e itinerario.
- `Payment`: reserva, monto, estado y fecha.
- `AnalyticsSnapshot`: salida, corte, variables calculadas y versión de preparación.
- `Prediction`: salida, corte, horizonte, estimación, rango, línea base, modelo y fecha de generación.

## Vocabulario canónico

Las reservas utilizan `pending`, `confirmed`, `cancelled` y `completed`. `paid` no será un estado de reserva: el pago se representa en `Payment`. Durante una transición deberá existir un mapeo explícito y verificable.

## Reglas de inclusión

- Demanda vigente: turistas de reservas `pending`, `confirmed` o `completed` según fecha de corte; excluye `cancelled`.
- Demanda final: turistas no cancelados conocidos al cierre de la salida.
- Ingreso reservado: `totalPrice` de reservas incluidas.
- Pago registrado: pagos válidos, sin inferir que equivalen a ingreso devengado.
- Una reserva cuenta una vez; sus turistas se suman por separado.

## Granularidades

- Operativa: una salida.
- Transaccional: una reserva o pago.
- Descriptiva: salida, día, semana o mes según indicador.
- Predictiva: una salida en una fecha de corte.

## Calidad y privacidad

Controles obligatorios: referencias existentes, fechas válidas, capacidad positiva, turistas positivos, ausencia de reservas posteriores al inicio cuando la regla lo impida, estados conocidos y unicidad. Edad o nacionalidad solo se agregan cuando existe una pregunta justificada; nombres, documentos e imágenes no ingresan al dataset predictivo.

## Simulación

Cada ejecución registra `generatorVersion`, semilla, rango temporal, escenarios y fecha. Los documentos simulados se marcan con `dataOrigin=simulated` y nunca se mezclan silenciosamente con evidencia real.

