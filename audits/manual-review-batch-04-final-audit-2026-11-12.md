# Auditoría final — T-205 subfase 2B, lote MR-04 y consolidación

## Alcance y modo

Segunda revisión independiente y de solo lectura de MR-04 y de la consolidación de los 156 registros `manual-review`. Se repitieron las puertas de trazabilidad, reproducibilidad, decisión humana y estado verificable.

## Estado de la auditoría inicial

La auditoría inicial no produjo hallazgos. Se registró explícitamente que no se requirieron correcciones y los archivos construidos conservaron sus hashes.

## Verificaciones finales

- MR-04 contiene 39 identificadores únicos y sus decisiones son 22 `include-mapping` y 17 `exclude`.
- El consolidado contiene 156 identificadores únicos y coincide con la unión de los cuatro lotes.
- El resultado consolidado es 90 `include-mapping`, 58 `exclude`, seis `full-text-review` y dos `duplicate`.
- No existen decisiones, explicaciones ni bases de revisión vacías.
- Las exclusiones usan únicamente motivos controlados: 44 por alcance analítico, 12 por turismo incidental y dos por tipo documental.
- Los dos duplicados apuntan a registros conservados presentes en el consolidado.
- Los hashes del generador, los cuatro lotes y la salida coinciden con el manifiesto consolidado.
- Las categorías provisionales permanecen separadas de las decisiones humanas.
- Las inclusiones de mapeo no modifican automáticamente el núcleo de diez referencias ni acreditan lectura completa.

## Hallazgos finales

No se identificaron hallazgos críticos, importantes ni menores abiertos.

## Dictamen

`AUDITORÍA FINAL APROBADA` para MR-04 y para la consolidación de la subfase 2B.

Los 156 registros originalmente clasificados como `manual-review` están revisados y consolidados. T-205 permanece abierta por seis textos pendientes, 553 `mapping-candidate` y 18 candidatos regionales.

