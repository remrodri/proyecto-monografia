# Auditoría inicial — T-205 fase 1 regional

## Estado

`AUDITADO` — 2026-11-12. Revisión de solo lectura.

## Alcance

Se revisaron el plan de T-205, el algoritmo de conciliación, las 49 comparaciones, las 49 decisiones por título, el informe y el manifiesto contra RA-202, RA-205, RA-207, RA-208, RE-203 y RE-207.

## Evidencia verificada

- Las 49 entradas regionales tienen salida de conciliación y decisión académica por título.
- Existen 2 duplicados confirmados, 29 exclusiones motivadas y 18 casos enviados a revisión de texto.
- Las dos coincidencias exactas conservan el OpenAlex ID y DOI de la versión retenida.
- Ninguna similitud inferior a 0,75 fue usada para declarar duplicidad.
- Todas las decisiones contienen motivo y base de revisión.
- Las cuatro entradas/salidas coinciden con las filas y SHA-256 del manifiesto.
- El informe no presenta los 18 casos pendientes como incluidos ni altera el núcleo de diez referencias.

## Hallazgos

### H-205-P1-01 — IMPORTANTE — Regenerar la conciliación elimina las decisiones humanas de duplicidad

El script siempre escribe `human_duplicate_decision = pending`. Una nueva ejecución sobre las mismas entradas reemplazaría las dos confirmaciones humanas ya registradas. Esto mezcla una salida mecánica regenerable con una decisión académica posterior y debilita la reproducibilidad del flujo.

**Criterio afectado:** RE-203, RE-207 y separación entre apoyo automático y decisión humana.

**Corrección requerida:** hacer que el script genere únicamente los campos automáticos y trasladar las confirmaciones humanas a la tabla de cribado, que ya conserva decisión, motivo y registro OpenAlex retenido. Regenerar la conciliación y actualizar manifiesto e informe.

## Dictamen

La revisión académica regional es completa dentro del alcance por título, pero la arquitectura del archivo de conciliación debe corregirse antes de aprobar la fase 1. T-205 permanece abierta en cualquier caso por las fases 2 y 3.
