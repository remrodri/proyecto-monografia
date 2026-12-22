# Evidencia de T-807 — datos simulados reproducibles

Fecha: 2026-11-13
Estado: implementado y probado sobre la base ficticia local; no constituye
validación empresarial.

## Alcance ejecutado

- Generador versionado `t807-v1` con semilla `20261113`, periodo
  `2024-01-01` a `2026-12-31` y corte `asOf` `2026-11-13`.
- Inserción aditiva en `Date_Ranges`, `Tour_Packages`, `Tourists`, `Bookings` y
  `Payments` con `dataOrigin: "simulated"` y trazabilidad
  `simulationId`/`simulationVersion`/`simulationSeed`/`simulationKey`.
- Sin actualizaciones ni eliminaciones. Los documentos no simulados se
  conservaron con el mismo conteo y hash.
- Sin cambios en frontend, autenticación, SPEC 007 ni T-808.

## Entorno y respaldo

- Backend: `C:\Users\remrodri\Github\tourOperatorExpress`, rama
  `feature/analitica-turistica`.
- Base: `tourOperatorAPIDB` en el contenedor local `mongodb`.
- Respaldo: `.local-backups/t807-20261113` (excluido de Git).
- Comando de respaldo: `mongodump --db tourOperatorAPIDB` dentro del
  contenedor y copia a la ruta local. Código de salida: `0`.
- Colecciones respaldadas: `Date_Ranges` (6), `Tour_Packages` (6), `Tourists`
  (26), `Bookings` (26), `Payments` (32), además de las demás colecciones de la
  base.

## Build y pruebas

| Comando | Resultado |
|---|---|
| `npm run build` | código `0` |
| `npm test -- --runInBand` | código `0`; 8 suites y 35 pruebas aprobadas |
| `npx jest --runInBand tests/simulation` | código `0`; 3 suites y 18 pruebas aprobadas |

Las pruebas de simulación cubren determinismo, semilla distinta, referencias,
capacidad, fechas, estados, pagos, cancelaciones, asistencia, trazabilidad,
respaldo ausente/incompleto/vencido, idempotencia, conflictos, documentos
inesperados y preservación de legados.

## Dry-run

Comando: `npm run simulate:data`. Código de salida: `0`.

- `simulationId`: `sim_f12700f935143b4c838d99dc`.
- `datasetHash`:
  `5e1459b7ac8efdc488d6b7a7fce6dbffaa5f5188415730016fd49aadf677c512`.
- Referencias: 6 destinos, 8 tipos de tour, 4 vendedores y 3 guías.
- Documentos esperados: `Date_Ranges` 418, `Tour_Packages` 8, `Tourists` 3309,
  `Bookings` 1454, `Payments` 1784; total 6973.
- Reservas por estado: `pending` 22, `confirmed` 29, `cancelled` 184,
  `completed` 1219.
- Pagos por método: `cash` 868, `bank_transfer` 916.
- Salidas: 418; con reservas 384; sin reservas 34.
- Ocupación: mínima 0, mediana 0.5294, máxima 1, promedio 0.5038.
- Variedad: 6 destinos, 5 tipos de tour y 36 meses de salida.
- Primera salida `2024-01-01`; última salida `2026-12-30`.
- Primer pago `2023-10-20`; último pago `2026-11-13`.
- Plan: 6973 inserciones, 0 sin cambios, 0 conflictos, 0 documentos inesperados.
- Validación: aprobada; todas las comprobaciones en `passed: true`.
- Advertencias: ninguna.
- Conteos antes: `Date_Ranges` 6/0/6, `Tour_Packages` 6/0/6, `Tourists`
  26/0/26, `Bookings` 26/0/26 y `Payments` 32/0/32
  (total/simulados/legados).

Hashes legados antes de aplicar:

| Colección | Conteo | Hash SHA-256 |
|---|---:|---|
| `Date_Ranges` | 6 | `b8e05d8698c42457fe494da5eb92367c48a26b2d773a7f5e27bdf5cd0b605595` |
| `Tour_Packages` | 6 | `550758d02cd89a90cca78bd62ba6229b690a238775f4649540ba0c9929eea67a` |
| `Tourists` | 26 | `5cc76b1e43faff4c693a6330b37067e88e513c130073e5d35d742cbbb0bb1458` |
| `Bookings` | 26 | `2777263f701e84a45bcb0545a2d198625c020c5846ddf9759359c690a81ba18f` |
| `Payments` | 32 | `cdfa9c6df1e7467c55bceb1a28652321b58aedb74fc6b55966836a07a14a2606` |

## Primera aplicación

Comando:
`npm run simulate:data -- --apply --backup-path ".local-backups\t807-20261113"`.
Código de salida: `0`.

- Respaldo válido: `true`; antigüedad máxima aceptada: 24 horas.
- Inserciones: `Date_Ranges` 418, `Tour_Packages` 8, `Tourists` 3309,
  `Bookings` 1454, `Payments` 1784; total 6973.
- Conteos después (total/simulados/legados):
  - `Date_Ranges`: 424/418/6.
  - `Tour_Packages`: 14/8/6.
  - `Tourists`: 3335/3309/26.
  - `Bookings`: 1480/1454/26.
  - `Payments`: 1816/1784/32.
- `legacyPreserved`: `true`; los conteos y hashes legados coincidieron con los
  del dry-run.
- Verificación posterior: `passed: true`, `issues: []`, 6973 documentos sin
  cambios, 0 inserciones pendientes, 0 conflictos y 0 documentos inesperados.

## Segunda aplicación

Mismo comando. Código de salida: `0`.

- Inserciones: 0 en las cinco colecciones; `totalInserted`: 0.
- Conteos después: idénticos a la primera aplicación.
- `legacyPreserved`: `true`.
- Verificación posterior: `passed: true`, 6973 documentos sin cambios, 0
  inserciones, 0 conflictos y 0 documentos inesperados.

Esto demuestra idempotencia: dos ejecuciones equivalentes no duplican documentos
ni alteran los existentes.

## Verificación directa en MongoDB

Consulta de solo lectura con `mongosh` sobre `tourOperatorAPIDB`.

- Documentos simulados sin campos de trazabilidad: 0 en las cinco colecciones.
- Documentos legados con `dataOrigin` distinto de `simulated`: solo los 6
  `Date_Ranges` con `legacy`; el resto no tiene el campo, como estaba previsto.
- `simulationId` distinto por colección: solo
  `sim_f12700f935143b4c838d99dc`.
- Versión: solo `t807-v1`; semilla: solo `20261113`.
- Reservas simuladas sobre salidas legadas: 0.
- Pagos simulados sobre reservas legadas: 0.
- Reservas simuladas con turistas legados: 0.
- Códigos de reserva duplicados: 0.
- Campos `paid` en reservas simuladas: 0.
- Pagos posteriores a `asOf`: 0.
- Reservas creadas después de `asOf`: 0.
- Pagos antes del inicio del periodo: 76, entre `2023-10-20` y `2023-12-31`;
  todos son pagos anticipados de salidas de 2024, posteriores a la creación de
  su reserva y anteriores a `asOf`. No contradicen la invariante de T-807.
- Reservas con pagos: 1359; sobrepagos: 0; pagos que cubren exactamente el
  total: 985.
- Ocupación de salidas con reservas no canceladas: mínima 0.0769, máxima 1,
  promedio 0.5498; salidas sobre capacidad: 0.
- Estados por momento: `completed` solo en salidas pasadas (1219); `pending` y
  `confirmed` solo en salidas futuras (22 y 29); `cancelled` en pasadas (166) y
  futuras (18).
- Rango de salidas: `2024-01-01` a `2027-01-01` para el fin de la última salida
  (la salida inicia dentro del periodo; el fin puede excederlo por duración).
- Paquetes: 8, distribuidos en 6 destinos y 5 tipos de tour existentes.

## Cierre posterior a la corrección menor

La auditoría inicial detectó que `--seed` aceptaba cadenas con sufijos
numéricos, por ejemplo `12abc`, como `12`. Se endureció la validación para
exigir un entero completo y seguro. El cambio solo afecta la lectura de la CLI;
no modifica la configuración por defecto ni el dataset generado.

- `npm run build`: código `0`.
- `npm test -- --runInBand`: código `0`; 8 suites y 35 pruebas aprobadas.
- Dry-run de cierre: código `0`; mismo `simulationId`
  `sim_f12700f935143b4c838d99dc` y mismo `datasetHash`
  `5e1459b7ac8efdc488d6b7a7fce6dbffaa5f5188415730016fd49aadf677c512`.
- Plan de cierre: 0 inserciones, 6973 documentos sin cambios, 0 conflictos y 0
  documentos inesperados.
- Validación de cierre: aprobada; sin advertencias.

## Auditorías

- Inicial: `audits/spec-008-t807-initial-audit-2026-11-13.md`.
- Final: `audits/spec-008-t807-final-audit-2026-11-13.md`; aprobada.

## Interpretación y límites

- Los datos son ficticios y reproducibles; no representan observaciones de una
  empresa real.
- La evidencia demuestra implementación y prueba técnica local, no validación
  empresarial ni desempeño de modelos predictivos.
- No se ejecutaron commit, push, despliegue, T-808 ni cambios de autenticación.
- El respaldo local permite revertir la base si fuera necesario; no se almacena
  en Git.
