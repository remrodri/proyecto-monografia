# Auditoría inicial — Protocolo bibliográfico 0.1

## Datos de control

- Fecha: 2026-11-10.
- Modalidad: solo lectura.
- Alcance: protocolo, bitácora, corpus CSV, matriz conceptual, política de acceso, clarificaciones y tareas T-202/T-203.

## Dictamen inicial

El protocolo es viable, delimita correctamente fuentes, periodo, idiomas, corpus, selección, calidad e indicadores. No se encontraron hallazgos críticos. Se encontraron **dos hallazgos importantes de trazabilidad** que deben cerrarse antes de ejecutar búsquedas definitivas.

## Hallazgos importantes

### IMP-001 — T-203 declara una plantilla de notas que no existe

**Evidencia:** T-203 registra como evidencia una plantilla de notas críticas, pero solo existe la nota completa de F-004.

**Riesgo:** futuras notas podrían registrar campos diferentes y perder comparabilidad.

**Corrección requerida:** crear una plantilla reutilizable con referencia, acceso, propósito, aportes, método, límites, valoración y uso admisible.

### IMP-002 — La procedencia inicial de F-004 no es reproducible

**Evidencia:** el corpus asigna `PRE-001` como ejecución de búsqueda a F-004, pero ese identificador no existe en la bitácora.

**Riesgo:** el primer registro no puede rastrearse hasta su mecanismo de incorporación.

**Corrección requerida:** registrar la fuente como semilla aportada antes del protocolo con un identificador consistente en la bitácora y el CSV.

## Comprobaciones superadas

- Periodo 2015–2026 y excepciones anteriores justificadas.
- Fecha de corte explícita.
- Idiomas inglés, español y portugués.
- Función diferenciada de cada plataforma.
- Cadenas organizadas por familias temáticas.
- Corpus de mapeo separado del corpus de síntesis.
- Inclusión, exclusión, deduplicación y calidad operacionalizadas.
- Indicadores obligatorios y condicionales delimitados.
- Google Scholar no se usa para conteos reproducibles.
- Limitaciones de cobertura y acceso declaradas.

## Resultado

`AUDITADO — CORRECCIONES REQUERIDAS`.

No ejecutar búsquedas definitivas hasta cerrar IMP-001 e IMP-002 y aprobar la auditoría final.
