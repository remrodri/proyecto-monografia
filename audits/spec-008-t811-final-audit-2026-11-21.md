# Auditoría final de T-811

- Fecha: 2026-11-21
- Modo: solo lectura sobre implementación, pruebas, evidencia y documentación de cierre.
- Alcance: privacidad, roles, límites, tamaño de respuesta, planes de ejecución, rendimiento local y regresión de la capa analítica de T-808 a T-810.
- Dictamen: **APROBADO**. No quedan hallazgos críticos ni importantes abiertos.

## Cierre de hallazgos de la auditoría inicial

- I-01, patrón de teléfono ausente en la prueba: cerrado. Se añadió la comprobación de teléfonos embebidos; la suite específica pasó 5/5 y la suite backend 96/96.
- I-02, `collectionScans` raíz engañoso: cerrado. El script informa un escaneo cuando el plan raíz es `COLLSCAN`; la evidencia final distingue el escaneo raíz de los `$lookup` indexados.
- O-01, `COLLSCAN` acotado en `Date_Ranges`: aceptado y documentado. No se añadió índice porque no evita agregar todas las salidas sin filtro y añadiría costo de escritura.

## Verificación final

- Superficies: `/api/v1/analytics`, `/summary`, `/departures`, `/departures/:id` y `/trends`.
- Acceso: sin token `401`; `guia de turismo` `403`; `administrador` y `operador de ventas` `200` en las cinco superficies.
- Privacidad: sin claves personales, correos, teléfonos, trazas, errores internos ni nombres de colecciones en respuestas exitosas o errores.
- Límites: `limit` entre 1 y 100; valores inválidos `400`; cursor inválido `400`; parámetros desconocidos `400`.
- Tendencias: 400 puntos aceptados; ventanas mayores, `to` posterior a `asOf`, granularidad inválida y `dateRangeId` ausente rechazados con `400`.
- Tamaños: contrato 1 044 B; resumen 886 B; resumen filtrado 896 B; lista de 100 salidas 58 748 B; detalle 1 137 B; tendencias de 400 puntos 105 994 B. Todos por debajo de los umbrales.
- Planes: `summary` y `departures` sin filtros usan `COLLSCAN` raíz sobre 425 documentos; `summary` filtrado, `detail` y `trends` usan `_id_`; todos los `$lookup` usan índices y tienen cero escaneos de colección.
- Orden de `departures`: sin disco, sin derrames y con 101 documentos ordenados; el límite de 100 se conserva en la respuesta.
- Frontend: solo consume `/analytics`; no llama a colecciones transaccionales para recalcular.
- Estabilidad: dos ejecuciones directas devolvieron `PASS`, con los mismos conteos, estados, límites y planes. Las medianas fueron: overview 4,63 ms; summary 94,58 ms; summary filtrado 8,16 ms; departures 126,85 ms; detail 9,45 ms; trends 11,81 ms. No se declara SLA.

## Evidencia de ejecución

- Suite específica: `tests/analytics/analyticsPrivacyPerformance.test.ts`, 5/5.
- Suite backend: 14 suites, 96/96.
- Regresión frontend: 22/22.
- Build backend: aprobado.
- Build frontend: aprobado; solo advertencia preexistente de tamaño de chunk.
- Evidencia directa: `evidence/spec-008-t811-direct-verification.json`.
- Evidencia documental: `evidence/spec-008-t811-privacy-performance-evidence.md`.
- Auditoría inicial: `audits/spec-008-t811-initial-audit-2026-11-21.md`.

## Límites declarados

- Datos ficticios; no existe validación empresarial.
- Los tiempos son locales y no constituyen un SLA.
- La consulta raíz sin filtros sobre `Date_Ranges` es lineal con el número de salidas; se acepta para 425 salidas y queda como deuda de escalabilidad.
- No se implementó T-812 ni el dataset predictivo.
- No se modificó la UI analítica ni los contratos de T-808 a T-810.
- No hubo commit ni push.

## Decisión

T-811 se cierra como `PROBADA` técnicamente, no `VALIDADA` a nivel empresarial. La capa analítica existente conserva su regresión y no quedan hallazgos críticos ni importantes abiertos.
