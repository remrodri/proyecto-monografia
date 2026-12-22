# Auditoría inicial — Nombre de paquete en Reservas

**Fecha:** 2026-11-27  
**Alcance:** contrato paginado de reservas y presentación de cada fila  
**Tipo:** auditoría técnica de solo lectura

## Diagnóstico

La carga incremental de Reservas dejó de descargar la colección completa de paquetes, pero cada fila continuó intentando resolver el nombre mediante el contexto global de paquetes. Como ese contexto no estaba hidratado, la columna `Nombre del paquete` quedaba vacía.

## Cambio auditado

- Resolución en lote de los nombres correspondientes únicamente a los paquetes de la página solicitada.
- Campo compatible `tourPackageName` añadido al elemento del feed, sin modificar `tourPackageId`.
- Transformación y presentación directa del nombre en el frontend.
- Prueba del contrato backend y prueba de presentación frontend.

## Evidencia ejecutada

- Backend: `bookingFeedContract.test.ts`, 5/5 pruebas aprobadas.
- Frontend: `BookingCardV2.test.tsx`, 1/1 prueba aprobada.

## Hallazgos

### MENOR-01 — Dependencia de turista ya innecesaria en la fila

La tarjeta todavía recibe `mainTouristInfo`, aunque el nombre del paquete ya no depende de la hidratación del turista. Mantener esa propiedad oscurece el nuevo contrato y conserva trabajo innecesario en el contenedor.

## Dictamen

No existen hallazgos críticos ni importantes. Se recomienda retirar la dependencia obsoleta y repetir las verificaciones afectadas antes de la auditoría final.

