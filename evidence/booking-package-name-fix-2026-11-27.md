# Evidencia técnica — Nombre de paquete en Reservas

**Fecha:** 2026-11-27

## Defecto corregido

La pantalla de Reservas mostraba vacía la columna `Nombre del paquete` porque la carga incremental ya no descargaba la colección completa de paquetes, mientras cada fila todavía intentaba resolver el nombre desde esa colección global.

## Solución aplicada

- El backend obtiene en un único lote los nombres de los paquetes correspondientes a la página solicitada.
- Cada elemento del feed conserva `tourPackageId` y añade el campo compatible `tourPackageName`.
- El frontend transforma y muestra el nombre recibido sin depender de una carga global.
- Si una relación no puede resolverse, la fila muestra `No disponible` en lugar de quedar vacía.
- Se retiró de la tarjeta la dependencia innecesaria del turista principal.

## Verificación

| Proyecto | Verificación | Resultado |
|---|---|---|
| Backend | Contrato del feed de reservas | 5/5 pruebas aprobadas |
| Backend | Build TypeScript | Aprobado |
| Frontend | Tarjeta de reserva y concurrencia de carga | 3/3 pruebas aprobadas |
| Frontend | Build TypeScript/Vite | Aprobado |

La construcción frontend conserva el aviso preexistente sobre el tamaño del paquete JavaScript; no corresponde a esta corrección y no bloquea el resultado.

## Compatibilidad y alcance

La paginación, los filtros, el cursor, los identificadores y la carga incremental se conservan. No se volvió a descargar la colección completa de paquetes, no se modificó la base de datos y no se expusieron datos personales.

