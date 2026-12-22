# Evidencia T-819 — escenarios de validación técnica

Fecha: 2026-11-23  
Clasificación: datos y fixtures simulados.  
Estado: PROBADO técnicamente; no VALIDADO empresarialmente.

## Resultado por escenario

| Escenario | Evidencia reproducida | Resultado |
|---|---|---|
| Baja demanda | Salida válida sin reservas al corte de 30 días: etiqueta final 0, turistas/reservas confirmados 0, promedios nulos y fila conservada | PASS |
| Alta ocupación | Capacidad 2 y 3 turistas: `overcapacity`, ocupación 150 %, cero cupos y advertencia `OVERCAPACITY` | PASS |
| Sin reservas | Turistas, reservas, ingresos, pagos, saldo y ocupación en 0; grupo medio nulo; capacidad 20 y cupos 20 | PASS |
| Capacidad inválida | Capacidad 0: `invalid-capacity`, capacidad/ocupación esperada nulas y sin predicción publicada | PASS |
| Historia insuficiente | Corte de 30 días posterior a `asOf`: `insufficient-history` y estimación final nula | PASS |
| Modelo vencido | Evaluación 2027-03-01: `stale-model`, estimación nula y advertencia `STALE_MODEL` | PASS |

Los resultados estructurados están en `evidence/spec-008-t819-validation-scenarios.json`.

## Pruebas ejecutadas

- Backend específico: tres suites analíticas, 45/45 pruebas.
- Frontend específico: `AnalyticsDepartureDetail`, 9/9 pruebas; incluye presentación de estados controlados.
- Backend completo: 17/17 suites, 129/129 pruebas.
- Frontend completo: 10/10 archivos, 41/41 pruebas.
- Build backend: aprobado.
- Build frontend: aprobado con la advertencia conocida de tamaño del paquete.

## Trazabilidad

- Baja demanda: `tests/analytics/analyticsPredictiveDataset.test.ts`.
- Alta ocupación y sin reservas: `tests/analytics/analyticsDescriptive.test.ts`.
- Capacidad inválida, historia insuficiente y modelo vencido: `tests/analytics/analyticsPredictionApi.test.ts`.
- Presentación de estados: `src/features/analytics/test/AnalyticsDepartureDetail.test.tsx`.

## Límites

- Esta es validación técnica de contratos, cálculos y estados sobre fixtures simulados; no mide impacto ni aceptación empresarial.
- Baja demanda y ausencia de reservas se verifican en capas distintas: conservación en dataset predictivo y coherencia de indicadores descriptivos.
- No se modificaron código funcional, datos, modelo, contratos ni SPEC 009.
- No se inició T-820 ni se realizó commit/push.
