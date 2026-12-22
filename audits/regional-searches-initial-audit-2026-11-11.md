# Auditoría inicial — búsquedas regionales T-204

## Estado

`AUDITADO` — 2026-11-11. Revisión de solo lectura.

## Alcance

Se revisaron el plan regional, las diez ejecuciones, la muestra de primeras páginas, el manifiesto, el informe y la bitácora general contra RA-201, RA-202, RE-202, el protocolo y las puertas de evidencia, trazabilidad, reproducibilidad y honestidad académica.

## Evidencia verificada

- Existen 10 ejecuciones únicas y completas: 5 SciELO y 5 Redalyc.
- Cada ejecución conserva plataforma, cadena literal, URL, filtros, conteo y observación.
- Redalyc informó 183, 1263, 95, 9 y 340 resultados; los conteos se declaran solapados y no se suman al corpus.
- Se conservaron 49 resultados visibles de las primeras páginas, todos pendientes de cribado.
- Los dos CSV coinciden con sus filas y hashes SHA-256 declarados.
- No se afirmó inclusión, lectura completa, calidad ni ausencia de literatura a partir de los conteos.

## Hallazgos

### H-204-01 — IMPORTANTE — La consulta de control de SciELO no está registrada como ejecución verificable

El informe y la bitácora usan el resultado `tourism = 63` para demostrar que el buscador respondió, pero `regional-search-executions.csv` no conserva la cadena, URL y conteo de ese control. La afirmación es material para interpretar correctamente los cinco ceros y actualmente depende solo del relato.

**Criterio afectado:** RA-202 y RE-202.

**Corrección requerida:** añadir la ejecución de control como fila separada, actualizar totales, informe, bitácora y manifiesto.

### H-204-02 — MENOR — La hora de ejecución no quedó disponible

El campo `executed_at` registra únicamente la fecha. Esto no impide repetir las búsquedas ni incumple el criterio mínimo de T-204, pero la plantilla de bitácora solicita fecha y hora.

**Criterio afectado:** precisión del registro.

**Corrección requerida:** declarar que la hora exacta no fue preservada y evitar inventarla; conservar la fecha como único dato temporal verificable.

### H-204-03 — IMPORTANTE — El estado general de la SPEC 002 quedó desactualizado

La cabecera de la spec todavía indicaba que el Build bibliográfico esperaba el cierre de los parámetros de búsqueda, aunque el protocolo y varias tareas ya estaban construidos y auditados.

**Criterio afectado:** coherencia transversal y estado verificable.

**Corrección requerida:** actualizar únicamente el estado documental, sin modificar requisitos ni alcance.

## Dictamen

Las búsquedas previstas fueron ejecutadas y están adecuadamente limitadas, pero deben cerrarse H-204-01 y H-204-03 antes de aprobar T-204. No se autoriza todavía marcar la tarea como completada.
