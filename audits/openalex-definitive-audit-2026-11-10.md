# Auditoría inicial — Recuperación definitiva OpenAlex

## Alcance

- Script de recuperación paginada.
- Resumen B1–B7.
- 11 páginas JSON.
- Conjunto de 744 resultados.
- Primera deduplicación de 738 candidatos.
- Manifiesto SHA-256 y bitácora.

## Controles superados

- [x] Las siete familias usan las versiones aprobadas.
- [x] Cada total informado coincide con el total recuperado.
- [x] B3 se paginó en dos páginas; las demás requirieron una.
- [x] La suma por familias coincide con 744 filas.
- [x] La primera deduplicación eliminó 6 coincidencias por DOI/OpenAlex ID.
- [x] Los archivos conservan consulta, filtro, fecha, página y metadatos.
- [x] La clave se leyó localmente y no aparece en los entregables.
- [x] Los registros siguen como pendientes de cribado.
- [x] El acceso abierto no se confunde con texto revisado.

## Hallazgo importante

### IMP-001 — La deduplicación primaria no resuelve títulos idénticos con identificadores diferentes

**Evidencia:** existen cinco grupos, diez registros, con título normalizado idéntico después de deduplicar por DOI/OpenAlex ID.

**Detalle:** tres grupos corresponden a una versión de repositorio o agregador frente a una publicación preferible; dos grupos presentan DOI, fuente o autoría conflictivos y no deben fusionarse automáticamente.

**Riesgo:** contar dos veces una misma obra o eliminar publicaciones diferentes sin evidencia suficiente.

**Corrección requerida:** crear un registro de revisión de duplicados, consolidar únicamente los tres casos claros y marcar los dos casos conflictivos para resolución durante el cribado o la revisión del texto completo.

## Observación menor

### MEN-001 — El manifiesto no contiene su propio hash

El manifiesto fue generado después de calcular los hashes, por lo que verifica los once archivos previos pero no se incluye a sí mismo. Esto es metodológicamente aceptable si se declara; ya está indicado en el README. No requiere corrección.

## Dictamen

`AUDITADO — CORRECCIÓN REQUERIDA`.

La recuperación es completa y reproducible. La auditoría final queda pendiente de la depuración secundaria de títulos.
