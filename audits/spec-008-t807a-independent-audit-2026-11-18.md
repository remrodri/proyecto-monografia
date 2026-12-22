# Auditoría independiente — SPEC 008 / T-807A

Fecha: 2026-11-18  
Tarea: T-807A — carga incremental por cursor en Reservas y Turistas  
Modo: solo lectura; no se modificó código de backend ni frontend.

## Evidencia reproducida

- Backend: `npm run build` correcto.
- Backend: `npm test -- --runInBand --silent` → 10 suites y 43 pruebas aprobadas.
- Frontend: `npm run build` correcto.
- Frontend: `npm test -- --run --reporter=dot` → 3 archivos y 12 pruebas aprobadas.
- Contratos inspeccionados: cursor opaco, orden `createdAt DESC, _id DESC`, límites, filtros en servidor, búsqueda escapada, índices y endpoints de resumen.
- Se confirmó que los listados principales consumen `/bookings/feed` y `/tourists/feed`; los endpoints legacy permanecen disponibles por compatibilidad.

## Hallazgos

### IMPORTANTE — las respuestas tardías pueden mezclar páginas de filtros diferentes

La carga inicial de Reservas usa `requestIdRef`, pero `loadMoreBookings` no captura ni valida ese identificador. Si una página adicional está en curso y el usuario cambia el filtro o el código de búsqueda, la respuesta anterior todavía puede anexar elementos y sustituir `nextCursor`/`hasMore` correspondientes al filtro nuevo.

En Turistas el riesgo es mayor: `fetchTourists` retorna inmediatamente cuando `loadingRef.current` está activo. Por ello, un cambio de búsqueda durante una carga incremental puede descartarse; además, `loadMoreTourists` no verifica que la búsqueda siga siendo la misma al resolver la solicitud.

Esto incumple el criterio de ignorar o cancelar solicitudes obsoletas y puede producir resultados mezclados aunque las pruebas actuales pasen.

Archivos afectados:

- `tourOperatorReactMui/src/features/booking/context/BookingContext.tsx`
- `tourOperatorReactMui/src/features/tourist/context/TouristContext.tsx`

Corrección requerida: aplicar una generación o identificador de solicitud común a cargas iniciales e incrementales, invalidar la generación al cambiar filtros/búsqueda y comprobarla antes de modificar lista, cursor, `hasMore`, error o estados de carga. Agregar pruebas con respuestas diferidas y resueltas fuera de orden para ambos contextos.

### MENOR — cobertura insuficiente de concurrencia

Las 12 pruebas del frontend validan servicios y contratos básicos, pero no reproducen la carrera entre scroll y cambio de filtro/búsqueda. Deben incorporarse pruebas específicas para impedir regresiones del hallazgo anterior.

### MENOR — tamaño del paquete frontend

La compilación produce un bloque JavaScript de aproximadamente 3,18 MB (1,02 MB comprimido) y Vite advierte que supera 500 kB. No bloquea T-807A, pero conviene registrar división diferida de módulos como deuda de rendimiento.

## Deudas ya conocidas y no bloqueantes

- DateManager mantiene solicitudes de resumen por salida; se conserva la deuda de migrarlas a un endpoint por lote.
- Persisten problemas de lint heredados y endpoints sin guard de autenticación, ambos fuera del alcance acordado de T-807A.

## Dictamen

**T-807A no queda aprobada todavía en la auditoría independiente.** Compilaciones y pruebas están correctas, pero queda un hallazgo importante de concurrencia en los listados incrementales. Debe abrirse una corrección acotada de T-807A, repetir pruebas y efectuar una auditoría final independiente antes de iniciar T-808.
