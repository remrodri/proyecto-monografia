# Plan de bloque — T-807 datos simulados reproducibles

## Objetivo y trazabilidad

Implementar exclusivamente T-807 de la SPEC 008: un generador versionado de
datos históricos ficticios, coherentes y reproducibles que permita construir
posteriormente la analítica descriptiva y predictiva. Relación: RT-804;
RA-801 y RA-804.

No se inicia T-808. No se modifica autenticación, SPEC 007, frontend ni deuda
no relacionada.

## Entradas revisadas

- `AGENTS.md`, `docs/constitution.md`, `MEMORY.md` y `docs/change-status.md`.
- SPEC 008 completa: `spec.md`, `plan.md` y `tasks.md`.
- Diseño de datos, indicadores y predicción de SPEC 004, capítulo IV y anexos
  B, C y D.
- Evidencias y auditorías de T-804, T-805 y T-806.
- Base local `tourOperatorAPIDB` en modo solo lectura mediante MongoDB MCP.

## Estado Git de partida

### Backend (`tourOperatorExpress`, `feature/analitica-turistica`)

- Modificados sin confirmar de T-805: `.gitignore`, `package.json`, modelos,
  DTO, servicio y VO de `dateRange`, y DTO/servicio de `tourPackage`.
- Sin seguimiento de T-805/T-806: `src/modules/dateRange/domain/`,
  `src/database/migrations/` y `tests/dateRange/`.
- Se preservan íntegramente; T-807 solo añade archivos nuevos y ampliaciones
  aditivas de esquema.

### Frontend (`tourOperatorReactMui`, `feature/analitica-turistica`)

- Modificados sin confirmar de T-805 en reservas, tipos y formularios de
  salidas/paquetes.
- Sin seguimiento de T-805: normalizador de estados y pruebas.
- No se tocará el frontend en T-807.

## Decisiones de diseño

1. Los datos simulados se crean en las colecciones existentes con
   `dataOrigin: "simulated"` y un `simulationId` estable y verificable.
2. Los seis registros legados migrados por T-806 se conservan intactos. El
   generador solo inserta documentos nuevos y nunca actualiza ni elimina.
3. La semilla y el periodo son explícitos. La configuración por defecto queda
   versionada en código y puede sobreescribirse por CLI para pruebas.
4. Los identificadores se derivan de un hash SHA-256 determinista de la semilla
   y una clave natural estable; no se usa `Math.random`, `Date.now()` ni
   contadores de ejecución.
5. El generador es `dry-run` por defecto. `--apply` exige un respaldo fresco
   con las colecciones requeridas y menos de 24 horas de antigüedad.
6. La idempotencia se garantiza por `_id` determinista, `simulationId`,
   `simulationKey` y comparación estricta: un documento existente distinto se
   reporta como conflicto y detiene la aplicación.
7. Los estados de reserva generados se limitan a
   `pending`, `confirmed`, `cancelled` y `completed`; nunca se emite `paid`.
8. La ocupación no supera la capacidad. Solo un escenario de prueba
   explícitamente marcado puede habilitar la excepción.
9. Los turistas generados usan nombres, documentos, teléfonos y correos
   manifiestamente ficticios; no se usan datos personales reales.
10. El reporte solo publica conteos, hashes, configuraciones e identificadores
    técnicos; no expone PII.

## Configuración e invariantes

### Configuración por defecto (t807-v1)

- Semilla: `20261113`.
- Periodo: `2024-01-01` a `2026-12-31`.
- Momento de representación (`asOf`): `2026-11-13`.
- Escenario: `baseline`.
- Ocho paquetes simulados sobre destinos y tipos existentes.
- Salidas cada 21 días con desfase por paquete.
- Capacidad entre 12 y 30 turistas, entera y positiva.
- Variación de demanda por temporada, día de semana, paquete y ruido
  determinista.
- Reservas de 1 a 4 turistas, anticipación de 2 a 75 días y hasta dos pagos.
- Distribución de estados dependiente de si la salida ya ocurrió.

### Invariantes verificables

1. Misma semilla y configuración producen el mismo `datasetHash`.
2. Una segunda aplicación produce `0` inserciones, `0` actualizaciones, `0`
   eliminaciones y el mismo hash.
3. Otra semilla produce un dataset distinto pero válido.
4. Salidas: `startDate` y `endDate` normalizados, `endDate >= startDate`,
   inicio dentro del periodo y capacidad entera positiva.
5. Paquetes: referencias válidas a destino y tipo; `dateRanges` coincide
   exactamente con sus salidas simuladas.
6. Reservas: `dateRangeId` y `tourPackageId` coinciden; `touristsIds` y
   `paymentIds` existen; `sellerId` existe; estado canónico; sin `paid`.
7. Turistas: `bookingIds` contiene la reserva; sin PII real.
8. Pagos: `bookingId` referencia una reserva válida; sin duplicados; suma por
   reserva no superior al precio total; fechas posteriores a la reserva y no
   posteriores al momento representado.
9. Canceladas: `cancellationFee`, `refundAmount` y `refundedAt` coherentes con
   los pagos registrados.
10. Ocupación: turistas de reservas no canceladas nunca superiores a la
    capacidad, salvo escenario de prueba marcado.
11. Fechas de reserva y pago nunca posteriores a `asOf`; la reserva antecede a
    la salida.
12. Los seis registros legados de T-806 y el resto de documentos no simulados
    conservan conteo y hash antes/después.

## Archivos previstos

### Backend — nuevos

- `src/database/simulation/simulationConfig.ts`.
- `src/database/simulation/simulationRandom.ts`.
- `src/database/simulation/simulationPlan.ts`.
- `src/database/simulation/simulationValidation.ts`.
- `src/database/simulation/simulationApply.ts`.
- `src/database/simulation/simulationBackup.ts`.
- `src/database/simulation/runSimulation.ts`.
- `tests/simulation/simulationPlan.test.ts`.
- `tests/simulation/simulationApply.test.ts`.
- `tests/simulation/simulationBackup.test.ts`.

### Backend — ampliaciones aditivas

- `src/modules/dateRange/model/IDateRange.ts` y `DateRangeModel.ts`.
- `src/modules/booking/model/IBooking.ts` y `BookingModel.ts`.
- `src/modules/payment/model/IPayment.ts` y `PaymentModel.ts`.
- `src/modules/tourist/model/ITourist.ts` y `TouristModel.ts`.
- `src/modules/tourPackage/model/ITourPackage.ts` y `TourPackageModel.ts`.
- `package.json`, solo para un comando reproducible.

Los campos nuevos (`dataOrigin`, `simulationId`, `simulationVersion`,
`simulationSeed`, `simulationKey`) son opcionales y sin valor por defecto en las
colecciones distintas de `Date_Ranges`, para no reinterpretar registros legados.

### Gobierno y evidencia

- `evidence/spec-008-t807-simulation-plan.md` (este documento).
- `evidence/spec-008-t807-simulation-evidence.md`.
- `audits/spec-008-t807-initial-audit-2026-11-13.md`.
- `audits/spec-008-t807-final-audit-2026-11-13.md`.
- `tasks.md`, `docs/change-status.md` y `MEMORY.md` solo después de la
  auditoría final aprobada.

## Procedimiento de ejecución

1. Crear respaldo fresco con `mongodump` desde el contenedor `mongodb`.
2. Ejecutar `npm run build`.
3. Ejecutar `npm test -- --runInBand`.
4. Ejecutar el generador sin `--apply` y guardar el reporte `dry-run`.
5. Aplicar con `--apply --backup-path <respaldo>` y guardar el reporte.
6. Repetir la aplicación y comprobar `0` inserciones y `0` cambios.
7. Ejecutar `npm run build` y `npm test -- --runInBand` de cierre.
8. Auditar en modo de solo lectura; corregir solo hallazgos documentados.

## Pruebas obligatorias

- Determinismo con igual semilla y configuración.
- Segunda aplicación sin duplicados ni cambios.
- Semilla distinta con resultado diferente y válido.
- Relaciones sin referencias huérfanas.
- Capacidad y ocupación coherentes.
- Fechas y estados válidos.
- Pagos y reservas consistentes.
- `dataOrigin` correcto y ausencia de `paid`.
- Respaldo ausente, incompleto o vencido rechazado.
- Preservación de legados.
- Build y suite completa del backend.

## Condiciones de detención

- No aplicar si falta respaldo fresco, faltan colecciones requeridas o existe
  una relación inválida, capacidad inconsistente, fecha imposible o conflicto
  inesperado.
- No actualizar ni eliminar documentos existentes.
- No tocar los seis registros legados de T-806.
- No escribir desde MongoDB MCP; solo lectura para inspección.
- No ejecutar commit, push, despliegue, T-808, autenticación o SPEC 007.

## Criterios de aceptación

- Configuración, semilla y periodo versionados y visibles en el reporte.
- Datos con `dataOrigin: "simulated"` y separados de los legados.
- Invariantes aprobadas por pruebas y por el reporte de ejecución.
- Dos aplicaciones equivalentes: la segunda sin duplicados ni cambios.
- Evidencia con conteos antes/después y comandos con código de salida.
- Auditoría final sin hallazgos críticos ni importantes.
