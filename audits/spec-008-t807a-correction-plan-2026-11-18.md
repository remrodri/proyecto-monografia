# Plan de corrección — SPEC 008 / T-807A

Fecha: 2026-11-18  
Origen: `audits/spec-008-t807a-independent-audit-2026-11-18.md`  
Alcance: corregir únicamente el hallazgo importante de concurrencia en Reservas y Turistas.

## Problema

Una respuesta de `loadMoreBookings` o `loadMoreTourists` iniciada con filtros o búsqueda anteriores puede resolver después de un cambio y modificar la lista, el cursor, `hasMore`, el error o los indicadores de carga del estado nuevo. En Turistas, además, `fetchTourists` descarta una búsqueda nueva cuando existe una solicitud activa.

## Estrategia

- Usar un contador de generación por contexto como identificador único de la vista solicitada.
- Incrementar la generación al iniciar cada carga inicial y al cambiar filtros o búsqueda.
- Capturar la generación, el cursor y la búsqueda/filtros al iniciar cada carga incremental.
- Antes de aplicar cualquier resultado, error o cambio de estado de carga, comprobar que la generación capturada siga siendo la vigente.
- Ignorar por completo las respuestas obsoletas, incluidos elementos, cursor, `hasMore`, error y `loadingMore`.
- Reiniciar `loadingMore` y el cursor al iniciar una nueva generación para bloquear cargas incrementales con datos anteriores.
- No alterar autenticación, roles, analítica, simulación, T-808, división del paquete ni endpoint batch de DateManager.

## Pruebas

- Reservas: carga inicial, scroll con respuesta diferida, cambio de filtro, resolución de la respuesta nueva y resolución tardía de la respuesta antigua.
- Turistas: carga inicial, scroll con respuesta diferida, nueva búsqueda durante la solicitud activa, resolución de la búsqueda nueva y resolución tardía de la carga antigua.
- Verificar que la respuesta antigua no agregue elementos ni modifique cursor, `hasMore` o estados de carga.
- Verificar que la siguiente carga incremental use el cursor y la búsqueda/filtros de la generación más reciente.
- Ejecutar build y todas las pruebas de frontend y backend.

## Criterio de aceptación

Las respuestas obsoletas no pueden alterar el estado visible; la generación más reciente determina datos, cursor y `hasMore`; build y pruebas pasan; auditoría final independiente sin hallazgos críticos ni importantes.
