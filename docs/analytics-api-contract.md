# Contrato de datos analíticos — T-808 a T-814

Versión base: `1.0.0` (`t808-v1`)  
Versión descriptiva: `1.1.0` (`t809-v1`)  
Versión de tendencias: `1.2.0` (`t810-v1`)  
Versión del dataset predictivo: `t812-v1`  
Versión de evaluación predictiva: `t813-v1`  
Versión de API predictiva: `1.3.0` (`t814-v1`)  
Estado: base del módulo, corte descriptivo de resumen, lista y detalle por salida, tendencias y ritmo por salida, y dataset temporal predictivo reproducible. La predicción por API y frontend permanece fuera de este contrato.

## Alcance

`GET /api/v1/analytics` expone la disponibilidad y el contrato común de la base analítica T-808. No calcula indicadores, no entrega series y no ejecuta predicciones.

`GET /api/v1/analytics/summary`, `GET /api/v1/analytics/departures` y `GET /api/v1/analytics/departures/:id` implementan el corte descriptivo T-809: indicadores agregados, listado paginado y detalle por salida. Calculan en el backend y solo devuelven agregados e identificadores técnicos; no incluyen datos personales, credenciales, comprobantes, turistas ni reservas individuales.

La base `/api/v1/analytics` conserva `contractVersion: "1.0.0"`, `release: "t808-v1"` y la capacidad descriptiva en estado `planned` como instantánea de T-808. Los consumidores descriptivos deben usar los endpoints T-809 y el endpoint de tendencias T-810.

El dataset predictivo T-812 no es un endpoint HTTP: se genera por CLI desde MongoDB y se escribe como JSON versionado para T-813. No entrena modelos, no calcula MAE y no modifica la API descriptiva.

## Autenticación y roles

- Requiere `Authorization: Bearer <token>`.
- Roles permitidos: `administrador` y `operador de ventas`.
- `guia de turismo` recibe `403`.
- Se reutilizan el token y los roles existentes; no se rediseña autenticación.

## Filtros comunes

| Parámetro | Tipo | Regla |
|---|---|---|
| `from` | Fecha ISO-8601 o `YYYY-MM-DD` | Debe enviarse junto con `to`; no puede ser posterior a `to`. |
| `to` | Fecha ISO-8601 o `YYYY-MM-DD` | Debe enviarse junto con `from`; se normaliza a ISO UTC. |
| `tourPackageId` | ObjectId | Debe existir y no estar eliminado. |
| `destinationId` | ObjectId | Debe existir y no estar eliminado. |
| `dateRangeId` | ObjectId | Debe existir; si se combina con paquete, debe pertenecer a él. |

Los parámetros desconocidos se rechazan con `400`. Las combinaciones contradictorias de paquete/destino o paquete/salida también se rechazan con `400`.

## Respuesta exitosa

`200 OK`

El sobre conserva `statusCode` y `message`, e incorpora `data`, `meta` y `warnings`, conforme al contrato común de SPEC 008. `meta` declara periodo, filtros, fecha de cálculo y versión.

```json
{
  "statusCode": 200,
  "message": "Analytics foundation retrieved successfully",
  "data": {
    "filters": {
      "from": "2026-01-01T00:00:00.000Z",
      "to": "2026-01-31T00:00:00.000Z",
      "tourPackageId": "673f00000000000000000001",
      "destinationId": "673f00000000000000000002",
      "dateRangeId": "673f00000000000000000003"
    },
    "capabilities": {
      "descriptive": {
        "status": "planned",
        "task": "T-809",
        "description": "Este endpoint base no incluye indicadores; el resumen y el detalle están disponibles en los endpoints descriptivos T-809."
      },
      "predictive": {
        "status": "planned",
        "task": "T-812",
        "description": "La estimación de turistas por salida se incorporará en tareas posteriores."
      }
    },
    "access": {
      "roles": ["administrador", "operador de ventas"]
    },
    "privacy": {
      "dataOrigin": "simulated",
      "aggregatesOnly": true,
      "includesPii": false,
      "calculationLayer": "backend"
    }
  },
  "meta": {
    "module": "analytics",
    "contractVersion": "1.0.0",
    "release": "t808-v1",
    "status": "foundation",
    "generatedAt": "2026-11-18T00:00:00.000Z",
    "scope": "Base de contratos para analítica descriptiva y predictiva",
    "period": {
      "from": "2026-01-01T00:00:00.000Z",
      "to": "2026-01-31T00:00:00.000Z"
    },
    "filters": {
      "from": "2026-01-01T00:00:00.000Z",
      "to": "2026-01-31T00:00:00.000Z",
      "tourPackageId": "673f00000000000000000001",
      "destinationId": "673f00000000000000000002",
      "dateRangeId": "673f00000000000000000003"
    }
  },
  "warnings": [
    "Módulo base T-808: no incluye indicadores ni predicciones.",
    "Los análisis posteriores se calcularán en el backend sobre datos simulados identificados como tales."
  ]
}
```

Sin filtros, `data.filters` y `meta.filters` son `{}` y `meta.period` contiene `null` en `from` y `to`.

## Contrato descriptivo T-809

### Endpoints

| Método y ruta | Resultado |
|---|---|
| `GET /api/v1/analytics/summary` | Resumen agregado del conjunto filtrado. |
| `GET /api/v1/analytics/departures` | Listado paginado por cursor con orden cronológico o por atención. |
| `GET /api/v1/analytics/departures/:id` | Detalle descriptivo de una salida. |

Los tres endpoints requieren `Authorization: Bearer <token>` y los roles `administrador` u `operador de ventas`. `guia de turismo` recibe `403`.

### Filtros y metadatos

Se reutilizan los filtros comunes de T-808. En el detalle, `dateRangeId` debe coincidir con `:id`; si no coincide, la respuesta es `400`. El detalle incorpora `dateRangeId` en `meta.filters` aunque no se haya enviado en la consulta.

Las respuestas T-809 usan `meta` con `contractVersion: "1.1.0"`, `release: "t809-v1"`, `status: "descriptive"`, `dataOrigin: "simulated"`, periodo, filtros y `generatedAt`. Incluyen la advertencia común de datos ficticios, incluso cuando el conjunto contiene registros legados preservados.

### Indicadores

| Campo | Regla |
|---|---|
| `tourists` | Suma de `touristsIds.length` de reservas incluidas. |
| `bookings` | Cantidad de reservas incluidas. |
| `averageGroupSize` | `tourists / bookings`; `null` si no hay reservas. |
| `reservedRevenue` | Suma de `totalPrice` de reservas incluidas. |
| `registeredPayments` | Suma de pagos vinculados por `booking.paymentIds`, deduplicados por `_id`. |
| `pendingBalance` | `max(reservedRevenue - registeredPayments, 0)`, redondeado a 2 decimales. |
| `capacity` | Capacidad positiva entera; `null` si la salida no tiene capacidad válida. |
| `availableSlots` | `max(capacity - tourists, 0)`; `null` si la capacidad es inválida. |
| `occupancy` | `tourists / capacity * 100`, redondeado a 2 decimales; `null` si la capacidad es inválida. |

Estados de reserva incluidos: `pending`, `confirmed`, `paid` (alias legado) y `completed`. `cancelled` se excluye. Los importes y conteos no producen `NaN` ni `Infinity`.

### Lista y paginación

- `limit`: entero entre 1 y 100; por defecto 20.
- `cursor`: cadena opaca base64url; un cursor inválido devuelve `400`.
- `order`: `chronological` por compatibilidad o `attention`; por defecto conserva `chronological`.
- El orden cronológico estable usa `startDate ASC, _id ASC`. Las salidas sin `startDate` se ordenan primero y la paginación continúa hacia las salidas fechadas.
- `attention` devuelve primero información inválida, decisión requerida, revisión prioritaria, acción comercial, seguimiento/faltantes, mínimo alcanzado, capacidad completa e históricas. Desempata por fecha límite, inicio e identificador; las históricas usan inicio descendente.
- La respuesta incluye `data.items`, `data.pagination.limit`, `data.pagination.hasMore` y `data.pagination.nextCursor`.
- Cada elemento añade `attention` con prioridad, ciclo temporal, etiqueta, mínimo, faltantes, urgencia y fecha límite. Es una ampliación compatible: los indicadores descriptivos existentes no cambian.

### Detalle

- `:id` debe ser un ObjectId válido; de lo contrario, `400`.
- Una salida inexistente o que no cumple los filtros devuelve `404`.
- Una salida sin reservas devuelve ceros coherentes, `averageGroupSize: null`, `pendingBalanceStatus: "no-bookings"` y ocupación 0 si la capacidad es válida.

### Estados de capacidad y saldo

| Estado | Valores | Regla |
|---|---|---|
| `capacityStatus` de salida | `valid`, `invalid`, `overcapacity` | `invalid` si no hay capacidad positiva entera; `overcapacity` si `tourists > capacity`. En sobrecapacidad, `occupancy` se conserva y `availableSlots` es 0. |
| `capacityStatus` de resumen | `valid`, `invalid`, `partial`, `no-data` | `partial` si hay capacidades válidas e inválidas; `invalid` si todas son inválidas; `no-data` si no hay salidas. En `partial` e `invalid`, capacidad, cupos y ocupación agregados son `null`. |
| `averageGroupSizeStatus` | `available`, `no-bookings` | `no-bookings` si no hay reservas incluidas. |
| `pendingBalanceStatus` | `pending`, `settled`, `overpaid`, `no-bookings` | `overpaid` si los pagos superan el ingreso reservado; el saldo se informa como 0. |

Las advertencias usan códigos estables: `NO_DATA`, `INVALID_CAPACITY`, `OVERCAPACITY` y `OVERPAID`. La lista informa advertencias de los elementos de la página solicitada.

### Ejemplo de resumen

```json
{
  "statusCode": 200,
  "message": "Analytics summary retrieved successfully",
  "data": {
    "summary": {
      "departures": 424,
      "tourists": 2898,
      "bookings": 1295,
      "averageGroupSize": 2.24,
      "averageGroupSizeStatus": "available",
      "reservedRevenue": 1570740,
      "registeredPayments": 1438714,
      "pendingBalance": 132026,
      "pendingBalanceStatus": "pending",
      "capacity": 5793,
      "availableSlots": 2895,
      "occupancy": 50.03,
      "capacityStatus": "valid",
      "invalidCapacityDepartures": 0,
      "overcapacityDepartures": 0,
      "overpaidDepartures": 0
    }
  },
  "meta": {
    "module": "analytics",
    "contractVersion": "1.1.0",
    "release": "t809-v1",
    "status": "descriptive",
    "dataOrigin": "simulated",
    "generatedAt": "2026-11-20T01:03:27.360Z",
    "scope": "Resumen descriptivo de salidas turísticas",
    "period": { "from": null, "to": null },
    "filters": {}
  },
  "warnings": [
    "Datos ficticios: el conjunto incluye registros simulados y legados preservados; no representan observaciones reales de una empresa."
  ]
}
```

El ejemplo corresponde a la verificación local sobre datos ficticios y no representa resultados de una empresa real.

## Contrato de tendencias y ritmo T-810

### Endpoint y parámetros

`GET /api/v1/analytics/trends` devuelve la serie temporal y el ritmo de reservas de una salida. Requiere `Authorization: Bearer <token>` y los roles `administrador` u `operador de ventas`; `guia de turismo` recibe `403`.

| Parámetro | Regla |
|---|---|
| `dateRangeId` | Obligatorio; ObjectId de la salida. Si no existe, `404`. |
| `from` | Opcional; inicio inclusivo de la ventana de eventos. Debe enviarse con `to`. |
| `to` | Opcional; fin inclusivo de la ventana de eventos. Debe enviarse con `from` y no puede superar `asOf`. |
| `granularity` | Opcional; `day`, `week` o `month`; por defecto `day`. |
| `tourPackageId` | Opcional; la salida debe pertenecer al paquete. |
| `destinationId` | Opcional; la salida debe pertenecer al destino. |

En T-810, `from` y `to` delimitan la ventana de eventos según `Booking.createdAt`. No filtran la fecha de inicio de la salida como en T-808/T-809. Se rechazan parámetros desconocidos, fechas incompletas, rangos invertidos, `to` posterior a `asOf`, granularidad inválida, contradicciones de paquete/destino y ventanas con más de 400 puntos.

### Ventana y buckets

- Zona horaria: UTC.
- `asOf`: `2026-11-13T23:59:59.999Z`.
- Solo se incluyen eventos con `createdAt` válido y `createdAt <= asOf`.
- Límites de ventana inclusivos por día UTC.
- Si `from` o `to` incluyen hora, se normalizan al día UTC correspondiente.
- Buckets con límites semiabiertos `[intervalStart, intervalEnd)`.
- `day`: día calendario UTC.
- `week`: semana ISO que inicia lunes en UTC.
- `month`: mes calendario UTC.
- El primer y el último bucket pueden ser parciales; se informan con `complete: false` y `observedDays`.
- Sin `from`/`to`, la ventana termina en `min(asOf, día de inicio de la salida)` y comienza en el primer evento válido. Sin eventos, usa 30 días. La ventana por defecto se acota a 365 días.

### Datos y fórmulas

Se incluyen reservas `pending`, `confirmed`, `paid` (alias legado) y `completed`; se excluye `cancelled`. Los turistas se cuentan mediante `touristsIds.length`. No se usan pagos ni fechas de pago.

| Campo | Regla |
|---|---|
| `bookings` | Reservas incluidas cuyo `createdAt` cae en el bucket. |
| `tourists` | Suma de `touristsIds.length` en el bucket. |
| `reservedRevenue` | Suma de `totalPrice` en el bucket. |
| `cumulativeBookings`, `cumulativeTourists`, `cumulativeReservedRevenue` | Acumulados desde `from` hasta el bucket. |
| `touristsPerDay` | `tourists / observedDays` del bucket; `0` si no hay días observados. |
| `rhythm.bookingsPerDay` | `bookings / observedDays` de la ventana, redondeado a 2 decimales. |
| `rhythm.touristsPerDay` | `tourists / observedDays` de la ventana, redondeado a 2 decimales. |
| `rhythm.window.observedDays` | Días calendario UTC entre `from` y `to`, ambos inclusivos. |
| `rhythm.window.status` | `closed` si la ventana alcanza el inicio de la salida; `open` si termina antes; `indeterminate` si la salida no tiene fecha de inicio. |

`state` puede ser `available` con al menos dos días de evento, `insufficient-history` con actividad en un solo día o `no-activity` sin reservas incluidas en la ventana. No se producen `NaN` ni `Infinity`.

Las advertencias usan códigos estables: `NO_ACTIVITY`, `INSUFFICIENT_HISTORY`, `PARTIAL_WINDOW`, `PARTIAL_BUCKET`, `INVALID_BOOKING_DATE`, `EVENTS_AFTER_AS_OF` y `DEFAULT_WINDOW_TRUNCATED`.

`meta` declara `contractVersion: "1.2.0"`, `release: "t810-v1"`, `status: "descriptive"`, `dataOrigin: "simulated"`, período, filtros normalizados, granularidad, zona UTC, `asOf`, regla de observación y `generatedAt`. No incluye PII.

Las comparaciones entre salidas, paquetes, destinos o tipos y la anticipación de reserva no forman parte de este corte. No se declaran implementadas.

### Ejemplo de respuesta

```json
{
  "statusCode": 200,
  "message": "Analytics departure trends retrieved successfully",
  "data": {
    "departure": {
      "id": "b74b1d3525c393ceca26e99a",
      "startDate": "2026-11-28T00:00:00.000Z",
      "endDate": "2026-11-29T00:00:00.000Z",
      "state": "pending",
      "dataOrigin": "simulated",
      "capacity": 14,
      "tourPackage": {
        "id": "adf14207b066ab5f71cb1182",
        "name": "Paquete simulado uyuni-cultural"
      },
      "destination": {
        "id": "690d25a448e72f6cd5c06c39",
        "name": "Salar de Uyuni"
      }
    },
    "state": "available",
    "totals": {
      "bookings": 2,
      "tourists": 5,
      "reservedRevenue": 3500,
      "eventDays": 2
    },
    "series": {
      "granularity": "day",
      "timeZone": "UTC",
      "points": [
        {
          "intervalStart": "2026-10-04T00:00:00.000Z",
          "intervalEnd": "2026-10-05T00:00:00.000Z",
          "complete": true,
          "observedDays": 1,
          "bookings": 1,
          "tourists": 3,
          "reservedRevenue": 2100,
          "cumulativeBookings": 1,
          "cumulativeTourists": 3,
          "cumulativeReservedRevenue": 2100,
          "touristsPerDay": 3
        }
      ]
    },
    "rhythm": {
      "window": {
        "from": "2026-10-04T00:00:00.000Z",
        "to": "2026-11-13T00:00:00.000Z",
        "observedDays": 41,
        "status": "open"
      },
      "bookingsPerDay": 0.05,
      "touristsPerDay": 0.12
    }
  },
  "meta": {
    "module": "analytics",
    "contractVersion": "1.2.0",
    "release": "t810-v1",
    "status": "descriptive",
    "dataOrigin": "simulated",
    "granularity": "day",
    "timeZone": "UTC",
    "asOf": "2026-11-13T23:59:59.999Z"
  },
  "warnings": [
    "Datos ficticios: el conjunto incluye registros simulados y legados preservados; no representan observaciones reales de una empresa.",
    "PARTIAL_WINDOW: la ventana termina antes del inicio de la salida; el ritmo corresponde a una observación parcial."
  ]
}
```

El ejemplo se abrevia en `series.points` y `meta`; corresponde a la verificación local con datos ficticios y no representa resultados de una empresa real.

## Dataset predictivo T-812

El dataset predictivo se genera fuera de la API HTTP, con el comando:

```powershell
npm run dataset:predictive -- --output <ruta.json> [--departure-id <ObjectId>] [--generated-at <ISO-8601>] [--help]
```

- Versión: `t812-v1`.
- Base admitida: `tourOperatorAPIDB`; la generación solo lee y no escribe en MongoDB.
- `--generated-at` fija la marca de generación para comparar dos ejecuciones; no forma parte del hash.
- `--departure-id` imprime en la salida estándar las filas de una salida; no altera el dataset.
- `--output` es opcional; si se omite, solo se imprime el resumen.

### Grano y horizontes

- Una fila por `departureId` y fecha de corte.
- Horizontes: `30`, `14` y `7` días antes del inicio de la salida.
- `asOf`: `2026-11-13T23:59:59.999Z`.
- Zona horaria: UTC.
- `cutoffAt`: `startDate - horizonDays` a las `00:00:00.000Z`.
- `cutoffDate`: fecha UTC `YYYY-MM-DD` de `cutoffAt`.

### Universo y descartes

- Universo candidato: todas las salidas de `Date_Ranges`.
- Solo se admite `dataOrigin = "simulated"`; `legacy` o `manual` se descartan como `non-simulated-origin`.
- También se descartan `missing-dates`, `invalid-capacity`, `missing-package`, `outcome-unavailable` e `invalid-cutoff`.
- `outcome-unavailable` aplica cuando `endDate >= asOf`.
- Los descartes se informan por horizonte y en el total de salidas.
- Una salida sin reservas previas al corte conserva una fila válida con demanda cero.

### Predictores y etiqueta

- Predictores: reservas y turistas no cancelados con `createdAt` válido y estrictamente anterior a `cutoffAt`.
- Estados incluidos: `pending`, `confirmed`, `paid` (alias legado) y `completed`; `cancelled` se excluye.
- Turistas: `touristsIds.length`.
- Ritmo: ventanas de 7 y 14 días con tasas por día.
- Contexto: antigüedad de venta, días hasta la salida, mes, semana ISO, día de la semana, temporada, paquete, destino, tipo, duración, precio, capacidad y ocupación final promedio de salidas del mismo paquete finalizadas estrictamente antes del corte.
- La ocupación histórica usa solo reservas conocidas antes del corte; no incorpora reservas posteriores al corte de salidas históricas.
- Etiqueta `labelFinalTourists`: suma de turistas de todas las reservas no canceladas de la salida, incluidas las posteriores al corte. Es el resultado final, no un predictor.
- No se incluyen pagos, estado final, reservas posteriores al corte en features ni eventos externos.

### Partición temporal

- Orden cronológico por fecha de inicio de salida.
- Agrupación por fecha de inicio para no separar salidas de la misma fecha.
- Reparto objetivo: 70 % entrenamiento, 15 % validación y 15 % prueba.
- Los tres horizontes de una misma salida conservan la misma partición.
- Si el volumen no permite tres particiones no vacías, se informa la composición real.

### Claves, hash y resumen

- `key`: `departureId:horizonDays`, única y determinista.
- `recordHash`: SHA-256 del registro canónico sin el propio hash.
- `datasetHash`: SHA-256 de versión, `asOf`, horizontes, ratios y hashes de registros ordenados.
- El orden de lectura de MongoDB no altera el resultado.
- El resumen informa candidatos, incluidos, descartes por causa, turistas etiquetados y filas sin reservas previas por horizonte; también filas, salidas, primera y última fecha de inicio por partición.
- La salida incluye advertencias de datos ficticios, alcance y ausencia de eventos externos.

Ejemplo abreviado del sobre generado:

```json
{
  "datasetVersion": "t812-v1",
  "generatedAt": "2026-11-23T00:00:00.000Z",
  "asOf": "2026-11-13T23:59:59.999Z",
  "timeZone": "UTC",
  "dataOrigin": "simulated",
  "horizons": [30, 14, 7],
  "summary": {
    "departures": { "candidates": 0, "included": 0, "discarded": {} },
    "horizons": {},
    "splits": {},
    "rows": 0
  },
  "records": [],
  "datasetHash": "<sha256>",
  "warnings": []
}
```

Los valores concretos dependen de la base local y se registran en la evidencia de T-812.

## Evaluación predictiva T-813

T-813 tampoco incorpora un endpoint HTTP. Entrena y evalúa localmente las líneas base y los modelos candidatos mediante:

```powershell
npm run model:predictive -- --output <ruta.json> [--generated-at <ISO-8601>] [--help]
```

El comando genera `t812-v1` en memoria, comprueba su versión y conserva su `datasetHash`. Solo lee `tourOperatorAPIDB`; no escribe en MongoDB, no expone datos personales y no modifica la API existente.

### Protocolo

- Horizontes independientes: 30, 14 y 7 días.
- Línea base 1: turistas acumulados al corte.
- Línea base 2: máximo entre acumulado y ocupación histórica media por capacidad.
- Candidato A: regresión ridge con `lambda` en `0.1`, `1` y `10`.
- Candidato B: árbol de regresión con profundidad máxima `2`, `3` o `4` y mínimo 12 registros por hoja.
- Selección: entrenamiento en `train`, ajuste de configuración y recomendación exclusivamente con `validation`.
- Evaluación final: reentrenamiento en `train + validation` y una única medición en `test`.
- Métrica primaria: MAE en turistas. Secundarias: RMSE y WAPE; WAPE es `null` si la demanda real total es cero.
- Salidas: conteos enteros no negativos. La predicción no se limita silenciosamente a la capacidad.

La recomendación es conservadora: se recomienda un modelo solo cuando supera ambas líneas base en validación. Si no las supera, permanece la mejor línea base de validación. La partición `test` informa generalización y no decide predictor ni hiperparámetros.

### Artefacto

El JSON registra `modelVersion`, `datasetVersion`, `datasetHash`, `dataOrigin`, configuración, métricas de validación/prueba, modelos ajustados, recomendación por horizonte, `runHash` y advertencias. `generatedAt` no altera `runHash`. Los resultados son evidencia técnica sobre datos ficticios, no validación empresarial.

T-813 no publica estimaciones por salida. Los contratos HTTP, estados de suficiencia, vigencia y contexto de predicción corresponden a T-814.

## API predictiva T-814

### Endpoints

| Método y ruta | Resultado |
|---|---|
| `GET /api/v1/analytics/departures/:id/prediction?horizonDays=30|14|7` | Predicción contextual de una salida y corte. |
| `GET /api/v1/analytics/predictions/metrics` | Métricas, recomendación y versiones por horizonte. |

Ambas rutas requieren token y rol `administrador` u `operador de ventas`. La guía recibe `403`. Los parámetros desconocidos se rechazan con `400`; `:id` debe ser ObjectId y una salida inexistente devuelve `404`.

### Predicción por salida

La respuesta usa contrato `1.3.0`, release `t814-v1`, `status: predictive`, `asOf: 2026-11-13T23:59:59.999Z` y artefacto `t813-v1`. Incluye:

- salida, corte y horizonte;
- turistas confirmados al corte;
- predictor recomendado y turistas finales estimados;
- banda `test-mae-band`, calculada como estimación ± MAE de prueba;
- capacidad y ocupación esperada;
- métricas históricas del predictor;
- `datasetVersion`, `datasetHash`, `modelVersion` y `runHash`;
- origen del artefacto (`dataOrigin`) y origen independiente de la salida (`departureDataOrigin`).

La banda MAE es una referencia de error histórico y no un intervalo probabilístico. La predicción se limita a cero, pero no a la capacidad; una ocupación esperada superior a 100 % se conserva y genera `EXPECTED_OVERCAPACITY`.

### Estados

| Estado | Regla |
|---|---|
| `available` | Corte observado, datos mínimos, capacidad válida y artefacto vigente. |
| `no-data` | Salida no simulada, fechas o paquete ausentes, o predictores no reproducibles. |
| `insufficient-history` | El corte es posterior al `asOf` o el artefacto no evaluó el horizonte. |
| `invalid-capacity` | Capacidad ausente, no entera o no positiva; ocupación y predicción son `null`. |
| `stale-model` | Han transcurrido más de 90 días desde `modelGeneratedAt`; no se publica estimación vigente. |

Los estados controlados responden `200` porque describen disponibilidad analítica. Un error de parámetros, autorización, recurso o ejecución mantiene `400`, `401`, `403`, `404` o `500`.

### Métricas

`/predictions/metrics` publica únicamente agregados de T-813: línea base y candidato, configuración, MAE/RMSE/WAPE de validación y prueba, recomendación por horizonte y estabilidad. No publica coeficientes, nodos del árbol, identificadores de categorías ni datos personales.

La identidad esperada es:

- modelo `t813-v1`;
- dataset `t812-v1`;
- `datasetHash` `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`;
- `runHash` `84328dfb399b39e8f9a1abef5c97aafa625fca4af977d838c19a675d6280aa5d`.

El backend valida esta identidad y los tres horizontes al arrancar el servicio. Un artefacto alterado o incompatible produce error técnico y no se publica.

### Rendimiento y límites

El navegador recibe una sola predicción o métricas agregadas. Para cada predicción, el backend reconstruye en memoria los predictores temporales desde las colecciones analíticas; con el volumen ficticio actual de 425 salidas es aceptable, pero queda como deuda de escalabilidad y no constituye SLA empresarial.

## Errores

Todos los errores conservan el sobre global:

```json
{
  "statusCode": 400,
  "message": "Datos inválidos enviados",
  "data": [
    {
      "field": "to",
      "message": "from y to deben enviarse juntos"
    }
  ]
}
```

| Código | Caso |
|---|---|
| `400` | Filtros inválidos, fechas incompletas, rango invertido, ObjectId inválido, parámetro desconocido, cursor inválido, límite fuera de 1–100 o combinación contradictoria. |
| `400` | En detalle, `dateRangeId` distinto de `:id`. |
| `400` | En tendencias, `dateRangeId` ausente o inválido, `to` posterior a `asOf`, granularidad inválida o ventana con más de 400 puntos. |
| `401` | Token ausente o inválido. |
| `403` | Rol no autorizado. |
| `404` | Paquete, destino o salida filtrada inexistente; salida de detalle o tendencias inexistente o que no coincide con los filtros. |
| `500` | Error técnico no controlado. |

En errores de negocio, `data` es `null`. En errores de validación Zod, `data` contiene la lista de campos y mensajes.

## Privacidad y rendimiento

- Los endpoints no descargan colecciones completas hacia el navegador.
- Resumen, lista, detalle y tendencias calculan en MongoDB y devuelven agregados; la lista aplica cursor y `limit + 1`.
- Las comprobaciones de filtros son consultas puntuales por identificador.
- Tendencias agrupa eventos en MongoDB por día UTC antes de devolver la serie y no descarga reservas individuales.
- No se exponen turistas, correos, teléfonos, comprobantes de pago ni identificadores de vendedores.
- El dataset predictivo usa `touristsIds.length` y no incluye datos personales, credenciales, comprobantes ni identificadores de vendedores.
- El dataset predictivo no escribe en MongoDB y se genera en un archivo local versionado por hash.
- Los datos son ficticios; los registros legados preservados se identifican y no se presentan como observaciones reales.
# Extensión económica T-1205–T-1206

`GET /api/v1/analytics/departures/:id/economics?horizonDays=7|14|30`

- Contrato vigente: `1.5.0`.
- Release vigente: `t1206-v1`.
- Acceso: administrador y operador de ventas; conserva el guard analítico.
- Demanda confirmada: turistas de reservas incluidas en el agregado descriptivo.
- Demanda estimada: solo se utiliza cuando la predicción está en estado `available`; cualquier otro estado produce valores estimados `null`, nunca cero inventado.
- Estados: `economic-data-missing`, `non-positive-contribution`, `capacity-insufficient`, `below-break-even`, `expected-viable` y `break-even-reached`.
- Resultados: costos fijos, costo variable y margen unitario, mínimos económico/operativo/final, turistas faltantes, resultado confirmado y resultado estimado.
- Recomendación: conserva viabilidad y urgencia como ejes separados; usa `asOf` reproducible `2026-11-13T23:59:59.999Z`, umbrales demostrativos validados de 50 % y 25 %, explicación y acciones a evaluar.
- Seguridad decisional: `automaticDecision` siempre es `false`; el sistema no mantiene, promociona, reprograma ni cancela automáticamente.

Los importes son cálculos planificados simplificados en BOB sobre datos ficticios; no representan utilidad contable ni validación empresarial.

## Extensión predictiva de mínimo T-1403–T-1405

El contrato predictivo `1.4.0`/`t1404-v1` conserva la estimación de turistas y añade `minimumAchievement` a la respuesta de `GET /api/v1/analytics/departures/:id/prediction`.

- `state`: `available` o `minimum-unavailable`.
- `probability` y `probabilityPercent`: probabilidad orientativa calculada por regresión logística.
- `finalMinimum`: mayor valor entre mínimo económico y mínimo operativo.
- `classification`: `likely-to-reach` o `attention-required`, según el umbral congelado en validación.
- `classifierVersion`: `t1403-v1`.
- `metrics`: log-loss, Brier score, ROC-AUC cuando es calculable, precisión, sensibilidad, F1 y matriz de confusión agregada.

La etiqueta de entrenamiento es `turistas finales >= mínimo final`. Los predictores corresponden exclusivamente a la información disponible 30, 14 o 7 días antes. La selección de regularización usa Brier score de validación; el umbral equilibra sensibilidad y especificidad en validación y se congela antes de prueba. Las salidas sin mínimo válido no reciben probabilidad. El resultado es complementario a la estimación de turistas, no una orden automática.

