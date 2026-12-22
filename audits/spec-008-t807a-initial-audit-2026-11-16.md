# Auditoría inicial — SPEC 008 / T-807A

Fecha: 2026-11-16
Tarea: T-807A — carga incremental por cursor en Reservas y Turistas
Modo: solo lectura durante la revisión; las correcciones se registran por separado.

## Alcance revisado

- Backend: endpoints de feed, detalle, turistas por lote, conteo y resúmenes; cursor, límites, filtros y pruebas de contrato.
- Frontend: Reservas, Turistas, filtros, búsqueda por código, búsqueda de turistas, scroll infinito, guía, DateManager y Reportes.
- Contratos legacy preservados y ausencia de cambios en autenticación, roles y datos.

## Evidencia ejecutada

- Backend: `npm run build` y `npm test -- --runInBand` → 10 suites, 43 pruebas aprobadas.
- Frontend: `npm run build` y `npm test -- --run` → 3 archivos, 12 pruebas aprobadas.
- Verificación manual con navegador:
  - Reservas carga 25 elementos y solicita la página siguiente con cursor al llegar al final.
  - El filtro de estado y la búsqueda por código generan parámetros de servidor.
  - Turistas carga 50 elementos y la búsqueda usa `search` en servidor.
  - Reportes consume `report-summary` y muestra reservas, recaudación, turistas, operadores y guías.
  - DateManager y su diálogo de reservas consultan resúmenes y turistas por lote sin descargar colecciones completas.
- `npm run dev` del backend inicia después de la corrección indicada abajo.

## Hallazgos

### IMPORTANTE

1. **El backend no iniciaba en modo desarrollo.** `ts-node-dev` fallaba en `src/modules/booking/service/BookingService.ts` por importaciones absolutas `src/...` de clases usadas en tiempo de ejecución (`TouristVo` y otras). Las interfaces se borraban al transpilar, pero las clases no, por lo que el primer import runtime detenía el arranque. Esto impedía la verificación integrada de T-807A.
   - Corrección aplicada: convertir esas importaciones a rutas relativas dentro del mismo módulo.
   - Estado: corregido y verificado con `npm run dev`.

### MENOR

1. **N+1 acotado en DateManager.** Cada tarjeta de salida consulta su propio `date-range-summary`; en el paquete verificado se emitieron 50 solicitudes de resumen. El volumen es acotado por paquete y no descarga reservas completas, por lo que no bloquea T-807A, pero conviene evaluar un resumen por lote en una tarea posterior.
2. **Lint frontend no está limpio.** Persisten 64 errores y 42 advertencias preexistentes. Los archivos tocados por T-807A no añaden errores nuevos; se mantiene como deuda fuera de alcance.
3. **Endpoints sin guard de autenticación.** Las rutas nuevas heredan el comportamiento AS-IS de las rutas legacy, que no aplican `authMiddleware`. No se modificó autenticación por restricción expresa de la tarea; se registra como deuda preexistente.

## Dictamen inicial

T-807A requiere corrección del hallazgo importante antes de la auditoría final. Los hallazgos menores no bloquean la tarea y quedan registrados como deuda.
