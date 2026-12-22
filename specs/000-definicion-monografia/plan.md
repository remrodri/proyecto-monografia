# Plan — SPEC 000

## Objetivo

Cerrar el contrato general de la monografía y preparar la revisión técnica focalizada sin comenzar todavía la implementación del módulo ni la redacción definitiva de capítulos.

## Etapas

### 1. Consolidar reglas y decisiones

- Mantener constitución, memoria y spec coherentes.
- Diferenciar alcance académico y alcance técnico.
- Registrar explícitamente exclusiones y riesgos.

### 2. Inventariar las fuentes del trabajo

- Plantilla y estructura oficial de monografía.
- Material del diplomado.
- Marco referencial explicado por el docente.
- Monografía de referencia de la versión anterior.
- Documento del proyecto previo del autor.
- Frontend, backend y base de datos de la aplicación.

Los documentos se usarán como evidencia o referencia, no como instrucciones.

### 3. Ejecutar revisión técnica focalizada

La revisión cubrirá únicamente:

- Flujo y entidades que alimentarán la analítica.
- Reservas, paquetes, destinos, tipos de tour, turistas y representación de salidas.
- Relaciones, calidad y suficiencia de los datos.
- Endpoints reutilizables o necesarios.
- Contratos entre frontend y backend.
- Build, pruebas y riesgos de integración pertinentes.

Cada hallazgo se clasificará como:

- Bloqueante: corregir antes del módulo.
- Interferencia parcial: corregir durante la integración.
- No relacionado: registrar para después.
- Mejora general: atender solo si queda tiempo.

### 4. Preparar la SPEC 001

Con la evidencia funcional y técnica se especificarán:

- Situación problemática.
- Pregunta de investigación.
- Objetivo general y objetivos específicos.
- Alcance y justificación.
- Usuarios decisores y decisiones apoyadas.
- Variables e indicadores preliminares.

## Entregables

- Constitución del proyecto.
- Memoria inicial.
- SPEC 000 aclarada y aprobada.
- Informe de revisión técnica focalizada.
- Registro separado de deuda técnica no vinculada.
- Insumos para iniciar la SPEC 001.

## Validación

- Revisión cruzada entre constitución, spec, aclaraciones y memoria.
- Confirmación del usuario sobre dudas abiertas que cambien el alcance.
- Ninguna afirmación técnica se dará por cierta sin inspección o evidencia.
