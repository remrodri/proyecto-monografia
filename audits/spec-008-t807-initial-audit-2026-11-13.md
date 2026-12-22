# Auditoría inicial de T-807

Fecha: 2026-11-13
Modo: solo lectura

## Alcance

Revisión del generador versionado de datos simulados, su configuración,
validación, plan de aplicación, respaldo, CLI, ampliaciones aditivas de esquema,
pruebas y evidencia de ejecución contra RT-804, RA-801 y RA-804.

## Evidencia revisada

- `src/database/simulation/simulationConfig.ts`, `simulationRandom.ts`,
  `simulationPlan.ts`, `simulationValidation.ts`, `simulationApply.ts`,
  `simulationBackup.ts` y `runSimulation.ts`.
- Ampliaciones de `Date_Ranges`, `Tour_Packages`, `Tourists`, `Bookings` y
  `Payments`.
- `tests/simulation/simulationPlan.test.ts`,
  `simulationApply.test.ts` y `simulationBackup.test.ts`.
- Dry-run, primera aplicación, segunda aplicación y verificación directa en
  `tourOperatorAPIDB`.
- `evidence/spec-008-t807-simulation-evidence.md`.

## Resultado

El generador es determinista, aditivo e idempotente. La misma configuración y
semilla producen el mismo `simulationId` y `datasetHash`; la segunda aplicación
insertó 0 documentos y dejó 6973 sin cambios. Los documentos legados
conservaron conteo y hash. El dry-run no escribe y la aplicación exige un
respaldo fresco. Las referencias, capacidades, fechas, estados, pagos,
cancelaciones y datos ficticios cumplen las invariantes de T-807.

## Puertas verificadas

- Configuración visible y versionada: `t807-v1`, semilla `20261113`, periodo
  `2024-01-01` a `2026-12-31`, `asOf` `2026-11-13`.
- Ocho paquetes simulados sobre 6 destinos y 5 tipos de tour existentes.
- 418 salidas, 8 paquetes, 3309 turistas, 1454 reservas y 1784 pagos; total
  6973 documentos simulados.
- `dataOrigin: "simulated"` y trazabilidad completa en todos los documentos
  simulados; 0 documentos simulados sin trazabilidad.
- Sin referencias simuladas a salidas, reservas o turistas legados.
- Sin estado `paid`; estados canónicos `pending`, `confirmed`, `cancelled` y
  `completed`.
- Ocupación máxima 1; 0 salidas sobre capacidad.
- Pagos posteriores a `asOf`: 0. Pagos anteriores al periodo: 76, todos
  anticipados, posteriores a su reserva y asociados a salidas de 2024.
- Códigos de reserva duplicados: 0; sobrepagos: 0.
- Preservación de legados: conteos y hashes idénticos antes y después.
- Build con código 0; 8 suites y 35 pruebas aprobadas.
- Sin cambios en frontend, autenticación, SPEC 007 ni T-808.

## Hallazgos

### Menor

1. `parseSeed` usaba `Number.parseInt` sin validar la cadena completa; valores
   como `12abc` se aceptaban como `12`. No afectaba la configuración por
   defecto ni el dataset, pero debilitaba la validación de la CLI. Se corrigió
   con una validación estricta de entero completo y seguro.

### Observaciones no bloqueantes

1. `departuresWithBookings` del resumen cuenta salidas con cualquier reserva,
   incluidas las canceladas (384), mientras que la consulta de ocupación
   excluye canceladas (383). Es una diferencia de definición, no una
   inconsistencia de datos.
2. `refundedAt` permanece tipado como `string` en `IBooking` aunque los
   documentos simulados no cancelados persisten `null`. Es una deuda de tipos
   preexistente, ajena al alcance de T-807 y sin cambios de consumidores.
3. La validación del respaldo comprueba los archivos `.bson` requeridos, no los
   `.metadata.json`. Para T-807 es suficiente porque se verifica la presencia de
   las colecciones y la base se respalda completa.

## Dictamen

`AUDITORÍA INICIAL APROBADA CON CORRECCIÓN MENOR`. No se encontraron hallazgos
críticos ni importantes. Corresponde aplicar la corrección de `parseSeed`,
repetir build, pruebas y dry-run, y ejecutar la auditoría final.
