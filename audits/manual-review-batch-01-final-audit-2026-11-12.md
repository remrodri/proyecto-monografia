# Auditoría final — T-205 subfase 2B, lote MR-01

## Alcance y modo

Segunda revisión independiente y de solo lectura del plan, índice, decisiones, informe, manifiesto y corrección del lote MR-01. Se repitieron las puertas de trazabilidad, reproducibilidad, decisión humana y estado verificable.

## Cierre del hallazgo inicial

| Hallazgo | Estado | Evidencia de cierre |
|---|---|---|
| H-MR01-01 — título mal escapado | Cerrado | La fila 29 se interpreta con sus comillas internas, sin barras agregadas; el hash actualizado coincide con el manifiesto. |

## Verificaciones finales

- La entrada conserva 735 filas y 156 casos `manual-review`.
- El índice contiene 156 identificadores únicos, repartidos en cuatro lotes de 39 sin errores de tamaño.
- MR-01 contiene 39 identificadores únicos y no presenta diferencias contra el índice.
- Las decisiones válidas son 20 `include-mapping`, 13 `exclude`, cuatro `full-text-review` y dos `duplicate`.
- No existen decisiones, razones explicativas ni bases de revisión vacías.
- Todos los motivos de exclusión y duplicado pertenecen al catálogo controlado.
- Los duplicados apuntan a registros conservados del mismo lote.
- Los hashes de entrada, generador, índice y decisiones coinciden con el manifiesto.
- Las categorías automáticas permanecen separadas de las decisiones humanas.
- Las inclusiones no se presentan como lectura completa ni como ampliación de las diez referencias finales.

## Hallazgos finales

No se identificaron hallazgos críticos, importantes ni menores abiertos.

## Dictamen

`AUDITORÍA FINAL APROBADA` para el lote MR-01.

La aprobación se limita a este lote de 39 registros. T-205 no está completada: quedan MR-02 a MR-04, cuatro casos de texto completo derivados de MR-01, 553 `mapping-candidate` y 18 candidatos regionales.

