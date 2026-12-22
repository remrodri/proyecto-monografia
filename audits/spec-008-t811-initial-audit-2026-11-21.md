# Auditoría inicial de T-811

- Fecha: 2026-11-21
- Modo: solo lectura sobre la implementación, las pruebas y la evidencia.
- Alcance: los cinco endpoints analíticos de T-808 a T-810, privacidad, roles, límites, tamaño de respuesta, planes de ejecución, rendimiento local y consumo frontend.
- Dictamen: **APROBADO CON OBSERVACIONES MENORES**. No se encontraron hallazgos críticos ni importantes.

## Verificaciones realizadas

- Los cinco endpoints exigen token y aplican el guard de analítica.
- `administrador` y `operador de ventas` reciben `200`; `guia de turismo` recibe `403`; sin token se recibe `401`.
- Las respuestas exitosas no contienen claves personales ni valores con correo o teléfono.
- Los errores no exponen trazas, errores de Mongoose/MongoDB ni nombres de colecciones.
- `limit` está acotado entre 1 y 100; valores inválidos producen `400`.
- El cursor inválido y los parámetros desconocidos producen `400`.
- `trends` acepta 400 puntos y rechaza ventanas mayores, `to` posterior a `asOf`, granularidad inválida y `dateRangeId` ausente.
- Las respuestas respetan los umbrales de tamaño definidos en el plan.
- Las consultas usan `aggregate` con `$match`, `$lookup`, `$sort`, `$limit` y `$facet`; los `$lookup` usan índices.
- El frontend analítico solo consume `/analytics` y no descarga colecciones transaccionales.
- La suite específica, la suite backend completa, la regresión frontend y los builds pasan.
- La verificación directa se ejecutó dos veces con resultados y planes estables.

## Hallazgos

### I-01 - Menor: la prueba no comprobaba el patrón de teléfono

La prueba de PII revisaba claves prohibidas y correos embebidos, pero no comprobaba un teléfono embebido en una cadena. El script de verificación directa sí lo hacía, pero la regresión automatizada no lo cubría.

Corrección aplicada: se añadió la comprobación `\b[67]\d{7}\b` sobre la respuesta serializada. La suite específica pasó 5/5 y la suite backend completa pasó 96/96.

### I-02 - Menor: el resumen de `explain` podía informar cero escaneos raíz

El resumen de `explain` tomaba `collectionScans` del plan con valor por defecto `0`. En un `COLLSCAN` raíz ese valor resultaba engañoso aunque el campo `stage` sí indicaba `COLLSCAN`.

Corrección aplicada: el script deriva `1` cuando el plan raíz contiene `COLLSCAN` y conserva `0` para `IXSCAN`. La evidencia final muestra `summary` y `departures` sin filtros con un escaneo raíz acotado a 425 documentos, y todos los `$lookup` con cero escaneos de colección.

## Observaciones aceptadas

### O-01 - `COLLSCAN` acotado en `Date_Ranges`

`summary` y `departures` sin filtros recorren las 425 salidas porque deben agregarlas antes de ordenar y paginar. Las medianas observadas fueron 94,58 ms y 126,85 ms. Los `$lookup` usaron índices y no se descargaron colecciones transaccionales completas al cliente.

No se añadió un índice sobre `Date_Ranges`: un índice de `startDate` no evita agregar todas las salidas cuando no hay filtro y añadiría costo de escritura. Se acepta como deuda de escalabilidad para volúmenes mayores, fuera del alcance de T-811.

### O-02 - Tiempos locales sin SLA

Las mediciones corresponden a MongoDB local y datos ficticios. No se declara un SLA ni una validación empresarial.

## Evidencia de la auditoría

- Suite específica: 5/5.
- Suite backend: 14 suites, 96/96.
- Regresión frontend: 22/22.
- Builds backend y frontend: aprobados.
- Verificación directa: `evidence/spec-008-t811-direct-verification.json`, dos ejecuciones `PASS`.
- Evidencia documental: `evidence/spec-008-t811-privacy-performance-evidence.md`.

## Conclusión

No hay hallazgos críticos ni importantes. Las observaciones menores fueron corregidas y la observación de escalabilidad queda documentada y aceptada. Procede la auditoría final.
