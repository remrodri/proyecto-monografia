# Evidencia de T-811 - Privacidad y rendimiento analítico

- Fecha: 2026-11-21
- Spec: SPEC 008
- Tarea: T-811, verificar privacidad y rendimiento de la capa analítica de T-808 a T-810.
- Estado declarado: `PROBADO` técnicamente; no `VALIDADO` a nivel empresarial.
- Datos: ficticios, MongoDB local `tourOperatorAPIDB`; `asOf` 2026-11-13; simulación `t807-v1`; no representan observaciones reales de una empresa.
- Repositorios:
  - Backend: `C:\Users\remrodri\Github\tourOperatorExpress`, rama `feature/analitica-turistica`, HEAD `2ea647a0e6ae9be5e7ee20c5fc8f00841994c39e`; cambios de T-811 sin commit.
  - Frontend: `C:\Users\remrodri\Github\tourOperatorReactMui`, limpio en `2c946678cdf7463fc138ff91c6c79f9bf08b81f9`; sin cambios de T-811.
  - Monografía: `C:\Users\remrodri\Github\proyecto-monografia`, sin repositorio Git.

## Alcance ejecutado

T-811 verificó las cinco superficies analíticas existentes: contrato base, resumen, lista de salidas, detalle y tendencias. La verificación cubrió autenticación y autorización, ausencia de PII, límites de paginación y ventana, tamaño de respuesta, errores controlados, uso de agregaciones e índices, tiempos locales y consumo frontend de agregados.

No se implementó T-812 ni el dataset predictivo. No se modificaron contratos, autenticación, roles, datos transaccionales ni la UI analítica. No hubo commit ni push.

## Datos de partida

| Colección | Documentos |
|---|---:|
| `Date_Ranges` | 425 |
| `Bookings` | 1480 |
| `Payments` | 1816 |
| `Tour_Packages` | 14 |
| `Tourists` | 3335 |
| `Roles` | 3 |

## Matriz de acceso

Los cinco endpoints exigieron token y el rol autorizado.

| Sujeto | Resultado esperado | Resultado observado |
|---|---|---|
| Sin token | `401` | `401` en los cinco endpoints |
| `guia de turismo` | `403` | `403` en los cinco endpoints |
| `administrador` | `200` | `200` en los cinco endpoints |
| `operador de ventas` | `200` | `200` en los cinco endpoints |

## Respuestas y límites

| Superficie | Estado | Bytes | Límite de bytes | Elementos o puntos | Mediana (mín-máx) |
|---|---:|---:|---:|---:|---:|
| `/analytics` | 200 | 1 044 | 5 120 | contrato fijo | 4,63 ms (3,37-5,26) |
| `/analytics/summary` | 200 | 886 | 5 120 | agregado único | 94,58 ms (93,69-103,32) |
| `/analytics/summary?dateRangeId=...` | 200 | 896 | 5 120 | agregado único | 8,16 ms (6,77-9,01) |
| `/analytics/departures?limit=100` | 200 | 58 748 | 256 000 | 100 | 126,85 ms (122,47-134,34) |
| `/analytics/departures/:id` | 200 | 1 137 | 10 240 | un documento | 9,45 ms (7,95-10,47) |
| `/analytics/trends` con 400 puntos | 200 | 105 994 | 256 000 | 400 | 11,81 ms (10,68-13,28) |

Se midieron cinco ejecuciones por endpoint después de calentar el servicio. Los tiempos son referencias locales; no se declara SLA.

## Privacidad

- El escaneo recursivo de respuestas exitosas no encontró claves prohibidas: `email`, `phone`, `ci`, `firstName`, `lastName`, `address`, `password`, `touristsIds`, `sellerId`, `notes`, `paymentProof`, `paymentProofImage`, `bookingCode`, `paymentIds`, `attendance`, `refundAmount`, `cancellationFee` ni `refundedAt`.
- No se encontraron correos ni teléfonos embebidos en cadenas.
- Las respuestas de error `400`, `401`, `403` y `404` no incluyeron trazas, `MongoServerError`, `MongooseError`, `CastError`, `ValidationError` ni nombres de colecciones.
- El JSON de evidencia no contiene tokens, cadenas de conexión, credenciales ni PII.
- El frontend analítico solo consume `/analytics`; no llama a `/bookings`, `/tourists`, `/payments` ni `/dateRanges` para recalcular indicadores.

## Límites y validación de entradas

- `limit` `0`, `101`, `1.5`, `-1` y `abc` devolvieron `400`.
- Un cursor inválido devolvió `400`.
- Los parámetros desconocidos devolvieron `400` en lista, resumen y tendencias.
- Una ventana de 400 puntos diarios se aceptó; 401 días, un rango excesivo o `to` posterior a `asOf` devolvieron `400`.
- Una granularidad inválida y un `dateRangeId` ausente o inválido devolvieron `400`.
- Un detalle con identificador inválido devolvió `400`; una salida inexistente devolvió `404`.

## Planes de ejecución

| Consulta | Cursor sobre `Date_Ranges` | Documentos examinados | Índices de `$lookup` | Escaneos de colección en `$lookup` |
|---|---|---:|---|---:|
| `summary` sin filtros | `COLLSCAN` | 425 | `Bookings`: `dateRangeId_1_tourPackageId_1`; `Payments`: `_id_` | 0 |
| `summary` filtrado | `EXPRESS_IXSCAN` `_id_` | 1 | `Bookings`: `dateRangeId_1_tourPackageId_1`; `Payments`: `_id_` | 0 |
| `departures` sin filtros | `COLLSCAN` | 425 | `Bookings`: `dateRangeId_1_tourPackageId_1`; `Payments`, `Tour_Packages`, `Tourist_Destinations`: `_id_` | 0 |
| `detail` | `EXPRESS_IXSCAN` `_id_` | 1 | `Bookings`: `dateRangeId_1_tourPackageId_1`; `Payments`, `Tour_Packages`, `Tourist_Destinations`: `_id_` | 0 |
| `trends` | `EXPRESS_IXSCAN` `_id_` | 1 | `Bookings`: `dateRangeId_1_tourPackageId_1`; `Tour_Packages`, `Tourist_Destinations`: `_id_` | 0 |

El orden de `departures` no usó disco: `usedDisk: false`, `spills: 0`, 101 documentos ordenados y cerca de 193 690 bytes de memoria rastreada. El máximo de 400 puntos se aplicó en DTO y servicio.

## Observación de rendimiento

`summary` y `departures` sin filtros recorren las 425 salidas con `COLLSCAN`, porque deben agregar todas las salidas antes de ordenar y paginar. En el volumen ficticio actual la mediana fue 94,58 ms y 126,85 ms, respectivamente; los `$lookup` usaron índices y no hubo escaneos de colecciones transaccionales completas.

No se añadió un índice sobre `Date_Ranges`: un índice de `startDate` no evita agregar todas las salidas cuando no hay filtro y añadiría costo de escritura. La consulta raíz acotada se acepta como deuda de escalabilidad para volúmenes mayores; una solución posterior podría evaluar agregados materializados o caché, fuera del alcance de T-811.

## Verificación directa

Método: servicio compilado y solicitudes `supertest` contra `mongodb://localhost:27017/tourOperatorAPIDB`, en modo de solo lectura, sin autenticación de aplicación y sin guardar credenciales. Se ejecutó dos veces el mismo script; ambas ejecuciones devolvieron `PASS`, los mismos conteos, límites y planes de ejecución. Los tiempos variaron dentro del margen local esperado.

- Evidencia JSON: `evidence/spec-008-t811-direct-verification.json`.
- Primera ejecución: `PASS`, sin fallos.
- Segunda ejecución: `PASS`, sin fallos; conteos, estados, límites y planes iguales.

## Pruebas automatizadas y builds

- Suite específica: `tests/analytics/analyticsPrivacyPerformance.test.ts`, 5/5 pruebas aprobadas.
- Suite backend completa: 14 suites, 96/96 pruebas aprobadas.
- Regresión frontend: 22/22 pruebas aprobadas.
- Build backend: `npm run build` aprobado.
- Build frontend: aprobado; solo se informó la advertencia preexistente de tamaño de chunk, no un fallo.

## Comandos reproducibles

```powershell
cd C:\Users\remrodri\Github\tourOperatorExpress
npm run build
npm test -- --runInBand tests/analytics/analyticsPrivacyPerformance.test.ts
npm test -- --runInBand
node scripts/verify-analytics-t811.js --out "C:\Users\remrodri\Github\proyecto-monografia\evidence\spec-008-t811-direct-verification.json"

cd C:\Users\remrodri\Github\tourOperatorReactMui
npm run build
npm test -- --run
```

## Limitaciones

- Los datos son ficticios; no existe validación empresarial.
- Los tiempos son locales y no constituyen un SLA.
- La consulta raíz sin filtros sobre `Date_Ranges` es lineal con el número de salidas; se acepta para 425 salidas y se registra como deuda de escalabilidad.
- No se implementó T-812 ni el dataset predictivo.
- No se modificó la UI analítica ni el consumo frontend.
- T-811 queda `PROBADA` técnicamente, no `VALIDADA` a nivel empresarial.

## Dictamen de auditoría

- Auditoría inicial: `audits/spec-008-t811-initial-audit-2026-11-21.md`.
- Auditoría final: `audits/spec-008-t811-final-audit-2026-11-21.md`.
