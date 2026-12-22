# Plan de cribado — 156 registros OpenAlex de revisión manual

## Estado

`PLANIFICADO` — 2026-11-12. Subfase 2B de T-205.

## Alcance

Revisar individualmente los 156 registros cuya clasificación organizativa es `manual-review`, incluidos cuatro registros pertenecientes a dos conflictos de duplicado. La revisión sustituirá esa categoría provisional por una decisión académica documentada, sin modificar el archivo fuente ni confundir inclusión en el mapeo con selección para la bibliografía final.

## Organización reproducible

- Se crearán cuatro lotes estables de 39 registros.
- Primero se ubicarán los cuatro conflictos de duplicado y después los demás registros ordenados por `openalex_id`.
- La asignación quedará congelada en `human/manual-review-batch-index.csv`.
- Regenerar el índice no tomará decisiones académicas ni modificará los lotes ya revisados.

## Método de revisión

1. Confirmar identificador, título, año, tipo, idioma, resumen y estado de duplicado desde la tabla preservada.
2. Leer título y resumen cuando exista; si falta resumen, decidir solo cuando el título y los metadatos sean suficientemente específicos.
3. Evaluar la relación con turismo y con al menos uno de estos núcleos: BI o apoyo a decisiones, analítica descriptiva, demanda o pronóstico, reservas o anticipación, capacidad u ocupación, indicadores comerciales u operativos y analítica aplicable a operadoras.
4. Registrar `include-mapping`, `exclude`, `duplicate` o `full-text-review` y una explicación específica.
5. Para cada duplicado, identificar el registro conservado. Si el trabajo no cumple el alcance, excluir la versión conservada y marcar las demás como duplicadas para evitar doble contabilización.

## Reglas

- La decisión provisional, la ruta temática automática, las citas, el acceso abierto y la fecha no determinan por sí solos el resultado.
- `include-mapping` solo confirma pertinencia para describir el campo; no acredita lectura completa, calidad para síntesis ni ingreso a las diez referencias finales.
- La ausencia de resumen no implica exclusión automática.
- Un caso ambiguo se conserva como `full-text-review` en vez de forzar una inclusión o exclusión.
- Toda exclusión utilizará uno de los motivos controlados del plan general: `outside-period`, `wrong-document-type`, `tourism-incidental`, `outside-analytic-scope`, `insufficient-metadata`, `duplicate-version` o `retracted-or-alerted`.

## Criterios de aceptación por lote

- El lote contiene exactamente 39 identificadores únicos asignados por el índice.
- Cada registro tiene decisión, explicación y base de revisión no vacías.
- Cada exclusión y duplicado usa un motivo controlado; cada duplicado referencia el registro conservado.
- Las decisiones no sobrescriben la evidencia provisional.
- El lote supera auditoría inicial, corrección explícita si corresponde y auditoría final.
- T-205 permanece abierta hasta resolver los cuatro lotes, los 553 `mapping-candidate` y los 18 candidatos regionales.

## Archivos previstos

- `evidence/literature-searches/2026-11-10/screening/human/manual-review-batch-index.csv`.
- Un CSV y un informe por lote.
- Manifiestos de integridad y auditorías iniciales/finales en `audits/`.

