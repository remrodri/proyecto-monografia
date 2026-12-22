# Auditoría inicial T-1203 — 2026-11-23

## Dictamen inicial

La implementación compila, conserva compatibilidad y sus 15 pruebas de lógica aprueban. Antes del cierre se identificaron dos hallazgos importantes.

## Hallazgos

### I-01 — Procedencia ficticia conservada después de una edición manual

La precarga copiaba `source: simulated` y la carga de actualización la reenviaba. Una intervención humana sobre esos valores podía seguir identificándose internamente como generada, debilitando la trazabilidad del plan.

**Corrección requerida:** la interfaz no enviará `source`; el backend asignará `manual` por defecto a todo plan creado o actualizado desde el formulario. La procedencia recibida seguirá disponible en el objeto de lectura, pero no formará parte de los campos editables.

### I-02 — Ausencia de prueba de presentación del formulario

Las 15 pruebas verificaban esquema, cálculo, construcción de carga y errores, pero no renderizaban el componente. No había evidencia de que las cinco secciones, el resumen y las advertencias fueran visibles.

**Corrección requerida:** añadir pruebas de componente para la estructura en lenguaje claro, el ejemplo de control y las advertencias de margen y capacidad.

## Comprobaciones sin hallazgo

- Build y 67/67 pruebas frontend aprobados antes de correcciones.
- Lint dirigido sin errores; permanece un aviso preexistente de Fast Refresh en el contexto.
- Los planes incompletos no se envían cuando la opción está desactivada.
- Las salidas antiguas sin plan siguen siendo editables.
- El plan existente no se elimina al editar otros campos.
- No se modificaron backend, base de datos, Analítica, autenticación ni T-1204.

## Estado

Requiere corrección y repetición de pruebas antes de la auditoría final.
