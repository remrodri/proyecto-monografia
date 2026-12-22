# Auditoría inicial de planificación — SPEC 013

## Alcance

Revisión de solo lectura de `spec.md`, `plan.md` y `tasks.md` contra la constitución, SPEC 009, SPEC 011, SPEC 012 y las puertas de calidad para especificación, diseño funcional y analítica.

## Evidencia revisada

- 18 requisitos técnicos y 4 requisitos académicos.
- 15 criterios de aceptación.
- Plan de 12 fases y 10 tareas trazables.
- Exclusión expresa de opacidad, fondo e identidad visual.
- Reserva de builds y regresión integral para el cierre.

## Hallazgos

### IMPORTANTE — Superficies de nombres realistas no delimitadas

RT-1306 menciona paquetes, turistas, reservas y salidas, pero el criterio 5 se refiere de forma ambigua a “las superficies incluidas”. El plan admite tanto presentación como ajuste determinista de datos. Sin una lista cerrada puede ampliarse el alcance durante la implementación o modificarse información que no fue revisada visualmente.

**Criterio afectado:** alcance verificable, tareas sin alcance oculto y preservación de cambios no vinculados.

**Corrección requerida:** enumerar las superficies incluidas, establecer que se prefiere una transformación de presentación y exigir autorización documental previa para cualquier modificación persistida.

## Dictamen

`AUDITADO — REQUIERE CORRECCIÓN`.

No existen hallazgos críticos. Existe un hallazgo importante que debe cerrarse antes de aprobar la planificación.

