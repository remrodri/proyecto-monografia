# Auditoría final — T-205 fase 1 regional

## Estado

`AUDITORÍA FINAL APROBADA` — 2026-11-12. Revisión de solo lectura posterior a la corrección.

## Verificaciones

| Control | Resultado |
|---|---|
| Entradas regionales conciliadas | 49 de 49 |
| Decisiones académicas por título | 49 de 49 |
| Duplicados confirmados | 2, ambos con OpenAlex ID retenido |
| Exclusiones motivadas | 29 |
| Casos para revisión de texto | 18 |
| Motivos vacíos | 0 |
| Campos humanos en salida automática | 0 |
| Integridad del manifiesto | 4 de 4 archivos con filas y SHA-256 coincidentes |
| Regeneración | Reprodujo 2 coincidencias exactas y no modificó el archivo de decisiones humanas |

## Cierre del hallazgo

- **H-205-P1-01 — CERRADO:** el script genera únicamente similitudes. La tabla de cribado conserva por separado las decisiones humanas y permanece idéntica después de regenerar la conciliación.

## Coherencia académica

- La similitud no se utilizó como decisión automática.
- Los dos duplicados se confirmaron por título normalizado idéntico y metadatos compatibles.
- Las 29 exclusiones contienen una justificación individual basada en el alcance visible.
- Los 18 casos ambiguos no fueron incluidos: quedaron enviados a revisión de texto o metadatos.
- No se modificaron el corpus OpenAlex, T-206 ni las diez referencias vigentes.

## Hallazgos finales

No quedan hallazgos críticos, importantes ni menores dentro de la fase 1 regional.

## Dictamen

La fase 1 de T-205 queda aprobada. T-205 continúa abierta: faltan resolver los 18 candidatos regionales retenidos y completar el cribado humano de los 735 registros OpenAlex antes de congelar el corpus final.
