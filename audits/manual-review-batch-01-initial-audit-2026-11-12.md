# Auditoría inicial — T-205 subfase 2B, lote MR-01

## Alcance y modo

Revisión de solo lectura del plan, índice, decisiones humanas, informe y manifiesto del lote MR-01 contra RA-202, RA-205, RA-207, RA-208, RE-203, RE-207 y las puertas comunes de trazabilidad, honestidad y reproducibilidad.

## Evidencia comprobada

- El índice contiene 156 identificadores únicos y cuatro lotes de 39.
- MR-01 contiene 39 identificadores únicos y coincide exactamente con el índice.
- No hay decisiones, explicaciones ni bases de revisión vacías.
- Las 13 exclusiones y los dos duplicados usan motivos controlados.
- Los duplicados referencian registros conservados.
- Los hashes del manifiesto coinciden con los cuatro archivos registrados.
- La distribución del CSV coincide con el informe: 20 inclusiones, 13 exclusiones, cuatro revisiones de texto y dos duplicados.

## Hallazgos

### H-MR01-01 — IMPORTANTE — título mal escapado en CSV

La fila 29 contiene comillas internas codificadas con barras invertidas. El lector CSV conserva barras y altera el final del título, por lo que la transcripción no coincide fielmente con el título fuente. Las demás columnas continúan legibles y la decisión académica no cambia, pero se debilita la trazabilidad literal del registro.

**Criterio afectado:** RA-202 y RE-203; puerta común de evidencia verificable.

**Corrección requerida:** duplicar las comillas internas conforme al formato CSV, volver a comprobar la fila y actualizar el hash de la salida humana en el manifiesto.

## Dictamen

`AUDITADO — REQUIERE CORRECCIÓN`.

No hay hallazgos críticos. Existe un hallazgo importante que debe cerrarse antes de la auditoría final. Durante esta auditoría no se modificó el entregable.

