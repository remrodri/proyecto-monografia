# Evidencia T-818 — regresión de flujos existentes

Fecha: 2026-11-23  
Estado: PROBADA técnicamente; no VALIDADA empresarialmente.

## Matriz de recorridos

| Recorrido | Evidencia ejecutada | Resultado |
|---|---|---|
| Inicio de sesión válido e inválido | `tests/auth/authRouter.test.ts` | 200 con token y 401 con credenciales inválidas; aprobado |
| Privacidad del login | prueba añadida en `authRouter.test.ts` | no se escriben credenciales, usuario ni token en `console.log`; aprobado |
| Acceso a Analítica por rol | backend `analyticsPrivacyPerformance`, `analyticsRouter`, `analyticsPredictionApi`; frontend `analyticsAccess` | 401 sin sesión, 403 para guía, acceso para administrador/operador; aprobado |
| Reservas | backend `bookingFeedContract`; frontend normalización y concurrencia de `BookingContext` | cursor, filtros, código, detalle, resumen y respuestas obsoletas; aprobado |
| Turistas | backend `touristFeedContract`; frontend concurrencia de `TouristContext` | cursor, búsqueda, lote, conteo y respuestas obsoletas; aprobado |
| Paquetes y salidas | contrato/normalización/migración de `Date_Ranges` y prueba frontend de capacidad | compatibilidad de fechas y capacidad; aprobado |
| Pagos | agregaciones descriptivas y detalle de reserva | pagos deduplicados, saldo y sobrepago cubiertos; aprobado dentro del contrato analítico |
| Reportes y DateManager | `bookingFeedContract` | `report-summary` y `date-range-summary` acotados; aprobado |
| Resumen, filtros y detalle analítico | suites backend de analítica y frontend `AnalyticsFoundation`/`AnalyticsDepartureDetail` | integración descriptiva y predictiva; aprobado |

## Resultados generales

- Backend build: aprobado.
- Backend: 17 suites, 129/129 pruebas aprobadas después de la corrección.
- Frontend build: aprobado con advertencia conocida por tamaño del paquete.
- Frontend: 10 archivos, 41/41 pruebas aprobadas.
- Frontend sin cambios funcionales durante T-818.
- `git diff --check` aprobado en backend y frontend.

## Hallazgo y corrección

La auditoría inicial comprobó que el login registraba el cuerpo de la solicitud, el usuario recuperado y el JWT. Se retiraron exclusivamente esos tres registros y se añadió una prueba que falla si el recorrido vuelve a invocar `console.log`. No cambiaron la autenticación, la respuesta, los roles ni el contrato.

## Limitaciones y deuda

- El primer arranque frío del MongoDB temporal excedió cinco segundos; al resolver el binario y repetir de forma aislada, la suite aprobó completa dos veces antes y después de la corrección.
- La herramienta de navegador integrada no pudo inicializar sus recursos locales. No se declara verificación visual manual en esta tarea.
- Los antiguos archivos de prueba de servicios de paquetes, destinos, tipos y usuarios están comentados y excluidos; el build demuestra compatibilidad de tipos, pero su reactivación queda como deuda independiente.
- Permanece la advertencia conocida por tamaño del paquete frontend.
- No se realizó validación empresarial.
- No se inició T-819 ni hubo commit/push.
