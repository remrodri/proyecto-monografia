# Evidencia técnica — T-809

- Fecha: 2026-11-19
- Alcance: resumen, listado paginado y detalle descriptivo por salida.
- Datos: MongoDB local con registros ficticios simulados y legados preservados.
- Estado: implementado y probado técnicamente; no validado a nivel empresarial.

## Endpoints

- `GET /api/v1/analytics/summary`
- `GET /api/v1/analytics/departures`
- `GET /api/v1/analytics/departures/:id`

Contrato: `1.1.0`, release `t809-v1`, estado `descriptive`, `dataOrigin: "simulated"`.

## Comandos y resultados

### Backend

```text
cd C:/Users/remrodri/Github/tourOperatorExpress
npm run build
npm test -- --runInBand
```

Resultado:

- Build TypeScript: aprobado.
- Suite completa: 12 suites, 79/79 pruebas aprobadas.
- Suite T-809: 22/22 pruebas aprobadas.
- Incluye fórmulas, cancelaciones, alias `paid`, pagos deduplicados, sobrepago, capacidad inválida, sobrecapacidad, filtros, roles, paginación, cursor nulo, empates, vacío, `404`, consistencia y privacidad.

### Frontend de regresión

```text
cd C:/Users/remrodri/Github/tourOperatorReactMui
npm run build
npm test -- --run
```

Resultado:

- Build Vite/TypeScript: aprobado.
- 7 archivos y 22/22 pruebas aprobadas.
- No se implementó UI nueva de T-809; solo se verificó regresión.

## Verificación directa contra la base local

La salida completa está en `evidence/spec-008-t809-direct-verification.json`. No contiene tokens, credenciales ni PII.

| Endpoint | HTTP | Resultado |
|---|---|---|
| `/api/v1/analytics/summary` | `200` | 424 salidas, 2898 turistas, 1295 reservas, ocupación 50.03 %. |
| `/api/v1/analytics/departures?limit=3` | `200` | 3 elementos, `hasMore: true`, cursor estable. |
| `/api/v1/analytics/departures/b74b1d3525c393ceca26e99a` | `200` | Detalle de control correcto. |

### Caso de control

Salida `b74b1d3525c393ceca26e99a`, paquete `Paquete simulado uyuni-cultural`, destino `Salar de Uyuni`:

| Indicador | Valor |
|---|---|
| Capacidad | 14 |
| Reservas incluidas | 2 |
| Turistas | 5 |
| Tamaño medio | 2.5 |
| Ingreso reservado | 3500 |
| Pagos registrados | 3043 |
| Saldo pendiente | 457 |
| Cupos disponibles | 9 |
| Ocupación | 35.71 % |
| `capacityStatus` | `valid` |
| `pendingBalanceStatus` | `pending` |

El mismo detalle conserva `dataOrigin: "simulated"` y no expone turistas, pagos individuales, comprobantes ni datos personales.

## Datos observados

- `Date_Ranges`: 424 salidas incluidas en el resumen local.
- `Bookings`: 1480 documentos; 1454 simulados y 26 legados sin `dataOrigin`.
- `Payments`: 1816 documentos; 1784 simulados y 32 sin `dataOrigin`.
- Los pagos se cuentan por su vínculo con la reserva, no por `dataOrigin` del pago.
- Las capacidades actuales del conjunto local son válidas; los casos inválidos y de sobrecapacidad se cubren con fixtures de prueba.

## Casos de calidad cubiertos

- Reservas `cancelled` excluidas.
- `paid` tratado como alias legado.
- Turistas contados mediante `touristsIds`.
- Pagos deduplicados por `_id`.
- Sobrepago con saldo 0 y estado `overpaid`.
- Capacidad inválida sin ocupación ni cupos inventados.
- Sobrecapacidad con ocupación > 100 % y cupos 0.
- Salida sin reservas con ceros coherentes.
- Resumen sin datos con `no-data`.
- Redondeo a 2 decimales y ausencia de `NaN`/`Infinity`.
- Cursor con fechas nulas continúa hacia salidas fechadas.
- Filtros por fecha, paquete, destino y salida.
- `404` para referencias inexistentes y `400` para contradicciones.
- Ausencia de PII y campos de comprobantes en las tres respuestas.

## Límites

- No se implementaron tendencias, anticipación, ritmo, comparaciones ni predicción (T-810 a T-814).
- No se implementó la UI de resumen/filtros (T-815 a T-817).
- `/api/v1/analytics` conserva el contrato base `1.0.0`/`t808-v1`; su capacidad descriptiva sigue en `planned` como instantánea de T-808.
- Los resultados son técnicos y ficticios; no demuestran impacto empresarial.
- No se realizó commit ni push.
