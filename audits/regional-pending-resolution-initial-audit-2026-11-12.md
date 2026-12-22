# Auditoría inicial — T-205, candidatos regionales pendientes

## Alcance y modo

Revisión de solo lectura del plan, la capa de 18 decisiones, el informe y el manifiesto contra RA-202, RA-205, RA-207, RA-208, RE-203 y RE-207.

## Evidencia comprobada

- La capa contiene exactamente los 18 pares `execution_id`–`rank` enviados a `full-text-review` en la fase 1, sin duplicados ni omisiones.
- Los títulos y las URL de descubrimiento coinciden con la entrada histórica.
- Cada fila contiene evidencia HTTPS, año, tipo documental, decisión, explicación y base de revisión.
- Doce registros cumplen el periodo 2015–2026 y muestran correspondencia con al menos un núcleo analítico del protocolo.
- Seis registros están fuera del periodo y usan exclusivamente el motivo controlado `outside-period`.
- No permanecen decisiones `full-text-review` ni campos de decisión vacíos.
- El informe diferencia revisión de metadatos o pasajes pertinentes de lectura integral y no promueve automáticamente fuentes al núcleo de diez.
- El SHA-256 y las 18 filas de datos coinciden con el manifiesto.
- `regional-title-screening.csv` permanece como evidencia histórica separada.

## Hallazgos

No se identificaron hallazgos críticos, importantes ni menores.

## Dictamen

`AUDITADO — SIN HALLAZGOS`.

No se requieren correcciones. Corresponde conservar constancia y ejecutar la auditoría final obligatoria.

