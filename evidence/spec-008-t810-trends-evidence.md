# Evidencia de T-810 — Tendencias y ritmo por salida

- Fecha: 2026-11-21
- Spec: SPEC 008
- Contrato: `1.2.0` / `t810-v1`
- Endpoint: `GET /api/v1/analytics/trends`
- Estado declarado: `IMPLEMENTADO` y `PROBADO` técnicamente; no `VALIDADO` a nivel empresarial.
- Datos: ficticios, MongoDB local `tourOperatorAPIDB`; no representan observaciones reales de una empresa.
- Repositorios:
  - Backend: `C:\Users\remrodri\Github\tourOperatorExpress`, base limpia `7bdf157` antes de T-810; cambios de T-810 sin commit.
  - Frontend: `C:\Users\remrodri\Github\tourOperatorReactMui`, limpio en `2c94667`; sin cambios de T-810.
  - Monografía: `C:\Users\remrodri\Github\proyecto-monografia`, sin repositorio Git.

## Alcance ejecutado

T-810 entrega la serie temporal de reservas y turistas de una salida, la curva acumulada y el ritmo por día observado. La ventana se define por `booking.createdAt`, no por la fecha de inicio de la salida. No se implementaron anticipación de reserva ni comparaciones entre salidas, paquetes, destinos o tipos; no se inició T-811.

## Contrato implementado

- `dateRangeId` obligatorio.
- `from` y `to` opcionales y conjuntos; límites inclusivos por día UTC.
- `to` no puede superar `asOf` 2026-11-13.
- `granularity`: `day`, `week` o `month`; por defecto `day`.
- Máximo 400 puntos; ventana excedida devuelve `400`.
- Filtros de paquete y destino conservan las reglas de T-808/T-809.
- Roles: `administrador` y `operador de ventas`; `guia de turismo` recibe `403`.
- Estados de reserva incluidos: `pending`, `confirmed`, `paid` (alias legado) y `completed`.
- Estado excluido: `cancelled`.
- Turistas: `touristsIds.length`.
- Ingreso reservado: `totalPrice`.
- No se usan pagos ni `paymentDate`.
- No se devuelve PII.

## Fórmulas verificadas

- `state`: `available` con dos o más días de evento; `insufficient-history` con un día; `no-activity` sin reservas incluidas.
- `cumulativeBookings`, `cumulativeTourists` y `cumulativeReservedRevenue`: acumulados desde `from`.
- `touristsPerDay` por bucket: `tourists / observedDays`.
- `rhythm.bookingsPerDay`: `bookings / observedDays`.
- `rhythm.touristsPerDay`: `tourists / observedDays`.
- `rhythm.window.status`: `closed` si la ventana alcanza el inicio de la salida; `open` si termina antes; `indeterminate` si no hay fecha de inicio.
- Buckets con límites `[intervalStart, intervalEnd)` y marcas `complete`/`observedDays`.

## Verificación directa

Método: servicio compilado ejecutado contra `mongodb://localhost:27017/tourOperatorAPIDB`, sin autenticación de aplicación y en modo de solo lectura.

| Salida | Inicio | Estado de la serie | Reservas | Turistas | Ingreso | Días de evento | Puntos | Ventana | Ritmo |
|---|---|---|---:|---:|---:|---:|---:|---|---|
| `b74b1d3525c393ceca26e99a` | 2026-11-28 | `available` | 2 | 5 | 3500 | 2 | 41 | 2026-10-04 a 2026-11-13, `open` | 0.05 reservas/día; 0.12 turistas/día |
| `e962d231b2127f7265cabc2f` | 2025-11-26 | `available` | 8 | 15 | 14250 | 8 | 63 | 2025-09-25 a 2025-11-26, `closed` | 0.13 reservas/día; 0.24 turistas/día |

El caso `b74b1d3525c393ceca26e99a` coincide con el detalle T-809 en 2 reservas, 5 turistas e ingreso reservado 3500. T-809 conserva su contrato `1.1.0`/`t809-v1`.

## Pruebas automatizadas

- Suite específica: `tests/analytics/analyticsTrends.test.ts`, 12/12 pruebas aprobadas.
- Suite backend completa: 13 suites, 91/91 pruebas aprobadas.
- Regresión frontend sin cambios de UI en T-810: build aprobado y 22/22 pruebas aprobadas.
- Cobertura funcional de la suite específica:
  - token ausente y rol no autorizado;
  - serie diaria por defecto;
  - alias `paid` y exclusión de `cancelled`;
  - ventana sin actividad;
  - cierre de ventana en la fecha de inicio de la salida;
  - historial insuficiente;
  - filtro explícito `from`/`to`;
  - granularidades semanal y mensual con buckets parciales;
  - `createdAt` inválido y eventos posteriores a `asOf`;
  - `dateRangeId` ausente o inválido, fechas incompletas o invertidas, `to` posterior a `asOf`, granularidad inválida, parámetro desconocido, límite de puntos y contradicción paquete/salida;
  - salida inexistente y destino que no corresponde;
  - ausencia de PII en la respuesta.
- Build backend: `npm run build` aprobado.

## Comandos reproducibles

```powershell
cd C:\Users\remrodri\Github\tourOperatorExpress
npm run build
npm test -- --runInBand tests/analytics/analyticsTrends.test.ts
npm test -- --runInBand

cd C:\Users\remrodri\Github\tourOperatorReactMui
npm run build
npm test -- --run
```

La verificación directa se realizó con un script temporal de solo lectura sobre el servicio compilado y la base ficticia local. No se guardaron cadenas de conexión ni credenciales.

## Limitaciones

- Los datos son ficticios y no existe validación empresarial.
- El volumen y la estacionalidad no permiten inferencias causales.
- La salida `b74b1d3525c393ceca26e99a` aún no había iniciado en el corte, por lo que su ventana por defecto es parcial y el ritmo se informa como preliminar.
- Comparaciones y anticipación permanecen pendientes.
- No se implementó consumo frontend de la serie.

## Dictamen de auditoría

- Auditoría inicial: ver `audits/spec-008-t810-initial-audit-2026-11-21.md`.
- Auditoría final: ver `audits/spec-008-t810-final-audit-2026-11-21.md`.

