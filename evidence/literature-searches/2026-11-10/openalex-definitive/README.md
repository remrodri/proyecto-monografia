# Recuperación definitiva OpenAlex — 2026-11-10

## Estado

`AUDITORÍA FINAL APROBADA` el 2026-11-10 para la recuperación y depuración secundaria. El cribado académico permanece pendiente.

## Alcance

- B1 v5: 175 registros.
- B2 v6: 21 registros.
- B3 v2: 351 registros.
- B4 v2: 51 registros.
- B5 v4: 121 registros.
- B6 v3: 21 registros.
- B7 v4: 4 registros.

## Resultados

- Registros informados y recuperados: 744.
- Registros después de deduplicación por DOI u OpenAlex ID: 738.
- Coincidencias eliminadas en la primera deduplicación: 6.
- Registros después de consolidar tres versiones claras: 735.
- Registros en dos grupos conflictivos pendientes de revisión manual: 4.
- Registros sin DOI: 78.
- Registros sin fuente informada: 17.
- Registros señalados como acceso abierto: 487; el acceso debe verificarse antes de declarar texto completo revisado.
- Grupos adicionales con título normalizado idéntico: 5 grupos, 10 registros.

## Evidencia

- `b1/` a `b7/`: páginas JSON serializadas por familia.
- `definitive-summary.csv`: consulta, versión, filtros, total y páginas.
- `definitive-all-results.csv`: 744 filas antes de deduplicación.
- `definitive-deduplicated.csv`: 738 candidatos después de la primera deduplicación.
- `duplicate-review.csv`: decisión y justificación para los cinco grupos de título idéntico.
- `definitive-deduplicated-v2.csv`: 735 candidatos; incluye estado de duplicado y cuatro revisiones manuales.
- `manifest-sha256.csv`: tamaño y hash de los archivos existentes antes de crear el propio manifiesto.
- `correction-manifest-sha256.csv`: hash de la entrada, decisiones y resultado de la corrección secundaria.
- `evidence/scripts/run-openalex-definitive.ps1`: procedimiento reproducible; lee la clave desde `.env` y no la exporta.

## Límites

- La pertenencia al conjunto recuperado no implica pertinencia ni inclusión.
- Los metadatos de acceso abierto no prueban que el texto haya sido recuperado o revisado.
- Los registros sin DOI requieren atención durante el cribado por título, autor y año.
- Las versiones de repositorio y publicación deben consolidarse conservando la versión preferida y la relación entre ambas.
- Los dos casos con título idéntico pero DOI o autoría diferentes están marcados como `manual-review` y no se contabilizarán como definitivamente incluidos hasta resolverlos.

