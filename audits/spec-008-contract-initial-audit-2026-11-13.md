# Auditoría inicial — contrato SPEC 008

## Fecha y modo

- Fecha: 2026-11-13.
- Modo: solo lectura sobre `spec.md`, `plan.md` y `tasks.md` de SPEC 008.
- Puertas: comunes, spec y plan, diseño funcional/técnico y analítica descriptiva/predictiva.

## Alcance y evidencia revisada

- Constitución y estados de cambio del proyecto.
- SPEC 004 y su contrato analítico aprobado.
- Límites y tareas pendientes de SPEC 007.
- Reglas de la skill `ciclo-sdd-monografia`.
- Cobertura de RT-801 a RT-817 y RA-801 a RA-805.

## Resultado por puerta

| Puerta | Resultado |
|---|---|
| Coherencia con SPEC 004 | Cumple; preserva unidad, indicadores, cortes, métrica y estados. |
| Separación de estados | Cumple; no declara código implementado o validado. |
| Límite con SPEC 007 | Cumple; no implementa OKR pendiente. |
| Supuestos, exclusiones y riesgos | Cumple. |
| Trazabilidad requisito–tarea–evidencia | No cumple completamente. |
| Archivos previstos por el plan | No cumple. |

## Hallazgos

### H-008-01 — IMPORTANTE — Evidencia insuficiente en tareas

Las tareas T-802 a T-821 indican relación con requisitos, pero no definen evidencia o condición de terminado específica. Esto impide verificar el criterio de aceptación 1 y debilita la actualización posterior de estados CAM.

**Corrección requerida:** añadir evidencia mínima verificable a cada tarea o grupo inequívoco de tareas.

### H-008-02 — IMPORTANTE — Superficie de modificación no delimitada

El plan enumera componentes, pero no registra archivos o raíces previstas, pese a que la skill exige delimitar los archivos que podrán modificarse. La omisión aumenta el riesgo de mezclar deuda técnica ajena.

**Corrección requerida:** añadir rutas documentales y superficies previstas de backend/frontend; cualquier ampliación deberá registrarse antes de editar.

### H-008-03 — MENOR — RA-803 agrupada en la matriz

RA-803 está semánticamente cubierta por T-819 a T-821, pero aparece dentro del rango `RA-802–RA-805` y no como fila explícita. La trazabilidad automática no la reconoce individualmente.

**Corrección requerida:** listar RA-802, RA-803, RA-804 y RA-805 por separado.

## Dictamen

`REQUIERE CORRECCIÓN`. No existen hallazgos críticos. Deben cerrarse H-008-01 y H-008-02 antes de aprobar el contrato y comenzar cambios de código.
