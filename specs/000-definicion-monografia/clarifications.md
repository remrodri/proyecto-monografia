# Clarificaciones — SPEC 000

## Decisiones confirmadas

### C-001 — Alcance académico

La monografía conserva el alcance de **diseño**. Una implementación funcional fortalece el trabajo como prototipo y evidencia, pero no obliga a cambiar el título.

### C-002 — Autoría y origen de la aplicación

El frontend, backend y base de datos corresponden a una aplicación desarrollada desde cero por el autor. La documentación puede presentar el proceso completo de manera metodológica, manteniendo coherencia con las evidencias disponibles.

### C-003 — Estado actual

La aplicación levanta correctamente. El inicio de sesión reconoce al usuario y su rol.

### C-004 — Autenticación

La autenticación se posterga porque funciona para el alcance actual. Solo se revisará antes si bloquea o compromete directamente el nuevo módulo.

### C-005 — Correcciones previas

No se realizará una corrección general antes del módulo. Se revisarán y corregirán únicamente defectos que puedan bloquearlo, alterar sus datos o romper su integración.

### C-006 — Contenido del módulo

El contenido analítico acordado no se recortará para ahorrar tiempo. Se permite implementar incrementalmente y dejar partes como diseño cuando corresponda, siempre indicando su estado real.

### C-007 — Política de cancelación

La funcionalidad de política de cancelación no está habilitada y no forma parte del alcance inicial.

### C-008 — Orden entre monografía e implementación

Se completará primero la monografía como diseño integral. Los cambios técnicos necesarios se registrarán en el estado objetivo TO-BE y se implementarán después de cerrar una versión académica defendible.

### C-009 — Declaración del estado técnico

Los cambios propuestos no se describirán como implementados. Cada elemento usará los estados definidos en `docs/change-status.md` y avanzará únicamente con evidencia.

## Pendientes de clarificación posterior

Las dudas sobre problema definitivo, objetivos, usuarios decisores, indicadores, variable predictiva, datos y validación se resolverán con evidencia durante la SPEC 001 y las specs analíticas.
