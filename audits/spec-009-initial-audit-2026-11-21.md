# Auditoría inicial — SPEC 009

## Alcance

Revisión de solo lectura de `spec.md`, `plan.md`, `tasks.md`, `ficha-investigacion.md`, `matriz-metodologica.md` y la evidencia técnica de periodo/variable.

## Puertas aplicadas

- Puertas comunes.
- Spec y plan.
- Capítulo o anexo académico.
- Analítica descriptiva y predictiva.

## Dictamen inicial

`REQUIERE CORRECCIONES`.

No se detectaron hallazgos críticos. Se detectaron dos hallazgos importantes y dos menores.

## Hallazgos

### H-01 — IMPORTANTE — Ubicación de diseño y resultados incompatible con la estructura base

La descripción del Capítulo III incorpora “diseño/evaluación del modelo”, mientras la estructura institucional coloca `Modelo teórico adaptado` y `Resultados` en el Capítulo IV. El plan también ubica el diseño OKR y el desarrollo predictivo en la fase del Capítulo III.

**Criterio incumplido:** la estructura institucional debe controlar la organización del documento.

**Corrección requerida:** limitar el Capítulo III a metodología, matriz y diagnóstico; ubicar construcción del modelo, aplicación analítica y resultados en el Capítulo IV, diferenciando método de aplicación.

### H-02 — IMPORTANTE — Protección de datos y ética no aparecen como requisito verificable

La ficha identifica datos simulados, pero la spec no exige explícitamente minimización de datos personales, tratamiento agregado ni declaración ética/procedencia en el método. La base contiene entidades de turistas, aunque sean ficticias.

**Criterio incumplido:** el método debe explicar procedencia, privacidad, límites y tratamiento responsable de datos.

**Corrección requerida:** añadir requisito académico, actividad metodológica y evidencia sobre procedencia simulada, ausencia de exposición de PII y uso agregado.

### H-03 — MENOR — El alcance geográfico no está explicitado

El caso corresponde al marco normativo boliviano y contiene destinos de Bolivia, pero no se declara una ciudad o empresa real. Inventar una ubicación sería improcedente.

**Corrección requerida:** delimitar el contexto normativo al Estado Plurinacional de Bolivia y declarar que no se atribuye el caso a una empresa o domicilio real.

### H-04 — MENOR — T-904 mezcla auditoría con ejecución

La tarea “Auditar periodo...” puede confundirse con la auditoría obligatoria de solo lectura, aunque ya existe una evidencia técnica separada.

**Corrección requerida:** renombrarla como verificación técnica y reservar “auditoría” para los informes formales del ciclo SDD.

## Aspectos conformes

- El título coincide con la formulación aprobada.
- El problema precede a OKR, analítica y aplicación.
- La pregunta y el objetivo general son equivalentes y verificables.
- Los cinco objetivos específicos siguen una secuencia diagnóstico–medición–diseño–predicción–integración.
- La unidad, periodo, fecha de corte, variable y cortes predictivos están definidos.
- La bibliometría queda expresamente eliminada.
- El máximo de diez fuentes está registrado.
- Se distinguen datos simulados, demostración técnica y validación empresarial.
- Los requisitos tienen cobertura de tareas.

