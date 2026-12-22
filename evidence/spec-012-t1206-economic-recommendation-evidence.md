# Evidencia T-1206 — Recomendación gradual

## Resultado

El endpoint económico devuelve una orientación gradual que combina, sin mezclarlos, el estado de viabilidad y la urgencia temporal. La recomendación explica la situación y ofrece acciones a evaluar; nunca modifica la salida.

## Clasificación temporal

- `achieved`: mínimo confirmado alcanzado, con precedencia sobre el tiempo.
- `monitor`: queda más del 50 % del seguimiento.
- `commercial-action`: queda más del 25 % y hasta el 50 %.
- `priority-action`: queda más de 0 % y hasta el 25 %.
- `decision-required`: se alcanzó la fecha límite sin mínimo confirmado.
- `not-applicable`: faltan datos o existe margen/capacidad inviable.

La fracción usa `(decisionDeadline - asOf) / (decisionDeadline - planningStartedAt)`, se publica entre 0 y 1 y emplea `asOf` fijo `2026-11-13T23:59:59.999Z` para reproducibilidad.

## Configuración y seguridad

Los umbrales iniciales 0,50 y 0,25 son demostrativos. La función admite configuración solo si cumple `0 < priority < monitor < 1`. Cada resultado incluye título, explicación, acciones a evaluar y `automaticDecision: false`.

## Verificación

- Seguimiento, acción comercial, acción prioritaria, fecha límite, mínimo alcanzado, datos inválidos y umbrales configurables cubiertos.
- Pruebas específicas acumuladas T-1205/T-1206: 18/18.
- Regresión backend: 23 suites, 163/163 pruebas.
- Build aprobado.
- Auditoría final aprobada sin hallazgos críticos ni importantes.

No existe validación empresarial de los umbrales ni de las acciones sugeridas; todos los escenarios usan datos ficticios.
