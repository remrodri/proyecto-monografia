# SPEC 003 — Metodología y diagnóstico del marco práctico

## Estado

`AUDITORÍA FINAL APROBADA` — 2026-11-12. Capítulo III versión 1.0 completado.

## Propósito

Definir y redactar el método con el que se desarrollará la propuesta, y presentar el diagnóstico verificable del sistema que sirve como caso de estudio, sin atribuir entrevistas, procesos ni resultados a una empresa real.

## Relación con los objetivos

- **OE-1:** diagnóstico de la gestión de información y necesidades de planificación.
- **OE-2:** procedimiento para determinar datos, variables e indicadores.
- **OE-3:** procedimiento para diseñar arquitectura, analítica descriptiva e interfaces.
- **OE-4:** procedimiento para diseñar la estimación de turistas por salida.
- **OE-5:** estrategia para valorar trazabilidad, consistencia, utilidad y viabilidad.

## Decisiones metodológicas

- Enfoque mixto y aplicado, con predominio de diseño: evidencia cualitativa-documental para diagnóstico y evidencia cuantitativa para análisis y evaluación sobre datos simulados.
- Estudio descriptivo y propositivo, no experimental.
- Caso de estudio tecnológico situado en el contexto de una operadora de turismo, sin afirmar observación de una empresa real.
- No existe población o muestra de personas; las unidades de observación son artefactos del sistema, registros transaccionales y salidas turísticas simuladas.
- Los datos actuales sustentan el diagnóstico técnico, pero no son suficientes para validar un modelo predictivo.
- La validación mínima se realizará mediante trazabilidad, consistencia técnica, escenarios de decisión y prototipos. El juicio de expertos será opcional y solo se documentará si ocurre.

## Requisitos académicos

- **RA-301:** EL CAPÍTULO deberá declarar y justificar enfoque, tipo, diseño, métodos, técnicas, instrumentos, unidades de análisis y procedimiento.
- **RA-302:** LA MATRIZ metodológica deberá relacionar cada objetivo específico con actividades, evidencia y resultado esperado.
- **RA-303:** EL DIAGNÓSTICO deberá derivarse de evidencia técnica disponible y diferenciar hechos observados de necesidades TO-BE.
- **RA-304:** LOS DATOS simulados deberán identificarse, generarse mediante reglas reproducibles y limitarse a validación metodológica/técnica.
- **RA-305:** LA ESTRATEGIA predictiva deberá preservar orden temporal, momento de corte, línea base y separación de entrenamiento, validación y prueba.
- **RA-306:** LA VALIDACIÓN no deberá confundirse con impacto empresarial real ni desempeño productivo.
- **RA-307:** EL CAPÍTULO no deberá inventar encuestas, entrevistas, expertos, organizaciones, muestras o resultados.

## Requisitos de evidencia

- **RE-301:** diagnóstico técnico focalizado y anexo de trazabilidad AS-IS.
- **RE-302:** matriz metodológica objetivo–actividad–técnica–instrumento–evidencia.
- **RE-303:** procedimiento por fases con entradas y salidas verificables.
- **RE-304:** criterios de generación y control de datos simulados.
- **RE-305:** matriz futura de validación con estado real de cada prueba.

## Estructura objetivo

### 3.1 Metodología

- enfoque, tipo y diseño;
- unidad de análisis y fuentes de evidencia;
- métodos, técnicas e instrumentos;
- matriz metodológica;
- procedimiento por fases;
- tratamiento de datos simulados;
- estrategia de validación y consideraciones éticas.

### 3.2 Diagnóstico del caso de estudio

- contexto y alcance del diagnóstico;
- situación funcional y de datos AS-IS;
- brechas de planificación;
- condiciones previas y requisitos derivados;
- síntesis AS-IS/TO-BE.

## Exclusiones

- Aplicación de encuestas, entrevistas o juicio de expertos no realizados.
- Entrenamiento o resultados de un modelo predictivo.
- Presentación de datos simulados como observaciones empresariales.
- Diseño detallado de arquitectura, indicadores, dataset, modelo e interfaces; se desarrollará en specs posteriores.
- Implementación del módulo analítico.

## Criterios de aceptación

- Cada objetivo tiene un procedimiento y una evidencia identificable.
- Se diferencia revisión documental, inspección técnica, diseño y validación.
- El diagnóstico coincide con los repositorios y la base de datos revisados.
- La insuficiencia de datos históricos y la ausencia de capacidad por salida quedan explícitas.
- La estrategia predictiva evita fuga de información y no selecciona un algoritmo antes de especificar datos.
- El capítulo supera auditoría final sin hallazgos críticos ni importantes.

