# Plan de confirmación humana de `mapping-candidate` — T-205

## Estado

`PLANIFICADO` — 2026-11-12.

## Objetivo

Confirmar o corregir mediante revisión humana los 553 registros OpenAlex clasificados provisionalmente como `mapping-candidate`, sin tratar la ruta temática automática como decisión académica final.

## Entradas

- `title-abstract-provisional-screening.csv`: 553 candidatos, 463 con resumen y 90 sin resumen.
- Protocolo 2015–2026, tipos artículo o revisión e idiomas inglés, español o portugués.
- Motivos controlados y criterios de T-205.

## Partición reproducible

1. Conservar el orden de aparición de los 553 registros en la entrada auditada.
2. Asignar secuencialmente ocho lotes: siete de 69 registros y uno de 70.
3. Registrar índice, OpenAlex ID, lote y posición; la partición no decide inclusión ni exclusión.
4. Revisar en cada lote título, resumen cuando exista, ruta temática, metadatos y señales de alcance.

## Decisiones

- `include-mapping`: la evidencia disponible confirma turismo y al menos un núcleo analítico pertinente.
- `exclude`: existe incumplimiento comprobable, acompañado de motivo controlado.
- `duplicate`: se confirma otra versión ya conservada.
- `full-text-review`: título, metadatos y resumen disponible no permiten una decisión responsable.

## Criterios de aceptación por lote

- Cobertura exacta del segmento asignado, sin IDs duplicados u omitidos.
- Una decisión humana y explicación individual por registro.
- Base de revisión explícita: `title-and-abstract` o `title-and-metadata`.
- Ninguna decisión deriva únicamente de puntaje, citas, año o ruta automática.
- Informe, manifiesto, auditoría inicial, correcciones y auditoría final.

## Criterios de cierre global

- Los 553 registros tienen decisión final o justificación de revisión de texto.
- Los ocho lotes pueden recomponerse sin solapamiento y reproducen los 553 IDs de entrada.
- Los pendientes de texto, duplicados y exclusiones quedan resueltos o trazados antes de congelar el corpus.
- T-205 solo se cierra después de consolidar todas las capas y superar auditoría final global.

## Exclusiones

- No se modifica la clasificación provisional histórica.
- No se incorporan fuentes automáticamente al núcleo máximo de diez referencias.
- No se afirma lectura completa cuando la revisión se limita a título, resumen y metadatos.

