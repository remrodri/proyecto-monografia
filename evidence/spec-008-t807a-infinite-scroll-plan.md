# SPEC 008 — T-807A: plan de carga incremental

Fecha: 2026-11-16

## Propósito

Eliminar la descarga de las colecciones completas de Reservas y Turistas en el navegador, sin romper los flujos transaccionales, Reportes ni los contadores de salidas. La implementación se limita a estabilización de carga y no inicia T-808.

## Contrato

### Reservas

`GET /api/v1/bookings/feed`

- `limit`: 25 por defecto; entero entre 1 y 100.
- `cursor`: cadena opaca; inválida devuelve `400`.
- `status`: `pending`, `confirmed`, `cancelled` o `completed`.
- `bookingCode`: coincidencia exacta sin distinguir mayúsculas.
- `tourPackageId`, `dateRangeId`: identificadores exactos.
- Orden: `createdAt DESC, _id DESC`.
- Respuesta: `{ items, pagination: { nextCursor, hasMore } }`.
- Cada ítem conserva el contrato de `BookingVoV2` y sus pagos poblados.

### Turistas

`GET /api/v1/tourists/feed`

- `limit`: 50 por defecto; entero entre 1 y 100.
- `cursor`: cadena opaca; inválida devuelve `400`.
- `search`: texto libre sobre nombre, apellido, CI, pasaporte, correo y teléfono.
- Orden: `createdAt DESC, _id DESC`.
- Respuesta uniforme con `TouristVo`.

### Compatibilidad

- `GET /api/v1/bookings/:id/detail`: reserva con turistas y pagos.
- `GET /api/v1/tourists/by-ids?ids=...`: lote máximo de 100 turistas.
- `GET /api/v1/tourists/count`: total para GlobalStats.
- `GET /api/v1/bookings/report-summary`: agregados por paquete/mes, vendedor/paquete y día, más totales de reservas e ingresos.
- `GET /api/v1/bookings/date-range-summary?dateRangeId=&tourPackageId=`: conteo de reservas y turistas por salida.
- Los endpoints `GET /bookings` y `GET /tourists` permanecen sin cambios.

## Archivos previstos

### Backend

- `src/utils/pagination/cursorPagination.ts`
- `src/modules/booking/dto/BookingFeedQueryDto.ts`
- `src/modules/booking/dto/BookingSummaryQueryDto.ts`
- `src/modules/booking/repository/BookingRepository.ts`
- `src/modules/booking/service/BookingService.ts`
- `src/modules/booking/controller/bookingController.ts`
- `src/modules/booking/router/bookingRouter.ts`
- `src/modules/booking/model/BookingModel.ts`
- `src/modules/tourist/dto/TouristFeedQueryDto.ts`
- `src/modules/tourist/repository/TouristRepository.ts`
- `src/modules/tourist/service/TouristService.ts`
- `src/modules/tourist/controller/TouristController.ts`
- `src/modules/tourist/router/touristRouter.ts`
- `src/modules/tourist/model/TouristModel.ts`
- `tests/booking/bookingFeedContract.test.ts`
- `tests/tourist/touristFeedContract.test.ts`

### Frontend

- `src/features/booking/service/bookingService.ts`
- `src/features/tourist/service/touristService.ts`
- `src/features/booking/context/BookingContext.tsx`
- `src/features/tourist/context/TouristContext.tsx`
- `src/features/booking/components/showcase/BookingShowcaseContainer.tsx`
- `src/features/booking/components/showcase/BookingShowcase.tsx`
- `src/features/booking/components/showcase/filter/BookingFilterContainer.tsx`
- `src/features/booking/components/showcase/searchByCode/BookingSearchByCodeContainer.tsx`
- `src/features/tourist/components/showcase/TouristShowcase.tsx`
- `src/features/tourist/components/showcase/search/TouristSearchByCode.Container.tsx`
- `src/shared/hooks/useInfiniteScroll.ts` (o ubicación equivalente existente)
- `src/features/reports/context/DashboardContext.tsx`
- `src/features/reports/dashboard/globalStats/GlobalStatsContainer.tsx`
- `src/features/tourPackage/components/DateManager/card/DateManagerCardContainer.tsx`
- `src/features/tourPackage/components/DateManager/dateRangeBookingsDialog/DateRangeBookingsDialogContainer.tsx`

## Estrategia por pantalla

- Reservas: primer bloque de 25, filtros y búsqueda por código en servidor, scroll infinito y recarga desde el inicio al cambiar filtros.
- Turistas: primer bloque de 50, búsqueda con debounce en servidor, scroll infinito.
- Detalle/edición/pagos: cargar turistas faltantes por lote; no depender de la lista paginada.
- Login y pantallas sin datos transaccionales: sin solicitudes automáticas de reservas o turistas.
- Reportes: consumir `report-summary` y `tourists/count`; conservar gráficos y cifras sin descargar colecciones.
- DateManager: usar `date-range-summary` para el contador y `bookings/feed` filtrado para el diálogo de reservas de una salida.

## Riesgos y mitigaciones

| Riesgo | Mitigación |
|---|---|
| Cursores duplicados o filas saltadas | Cursor compuesto `createdAt + _id`, orden determinista y prueba de páginas consecutivas sin solapamiento. |
| Datos legacy sin `createdAt` | Verificado: 0 reservas y 0 turistas sin `createdAt`; la prueba cubre el orden actual. |
| Romper Reportes por falta de datos | Resumen agregado con los mismos totales usados por los gráficos y prueba de contrato. |
| Scroll duplicado por renders | Guardas de `loadingMore` y `hasMore`; observador con `root` del contenedor. |
| Búsquedas costosas | Límite máximo 100, debounce y filtros ejecutados en MongoDB. |
| Cambios colaterales | No se toca autenticación, T-807, T-808 ni endpoints legacy. |

## Condiciones de detención

- Si un cambio exige modificar autenticación, T-807 o T-808.
- Si el resumen no puede reproducir las cifras actuales sin introducir el módulo analítico.
- Si un endpoint legacy deja de responder o cambia su contrato.
- Si las pruebas de cursor, filtros o resúmenes fallan sin una corrección acotada.

## Pruebas

- Backend: `npm run build`; `npm test -- --runInBand`.
- Frontend: `npm run build`; `npm test -- --run`.
- Navegador: login, Reservas (primer bloque, scroll, filtros, búsqueda por código, detalle), Turistas (primer bloque, scroll, búsqueda), Reportes y DateManager.
- Evidencia de red: en Reservas/Turistas no se solicitan `/bookings` ni `/tourists` completos.

## Criterios de aceptación

1. Reservas inicia con 25 ítems y Turistas con 50.
2. El scroll agrega páginas sin duplicados hasta agotar datos.
3. Filtros y búsquedas reinician el cursor y consultan al backend.
4. Login y pantallas no relacionadas no disparan ambas colecciones.
5. Los flujos de detalle, edición, pagos, Reportes y DateManager siguen funcionando.
6. Builds y pruebas pasan; la auditoría final no deja hallazgos críticos ni importantes.
