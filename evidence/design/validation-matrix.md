# Matriz de validación y trazabilidad

## Estado

`ESPECIFICADO` — 2026-11-12. Define pruebas futuras; no registra ejecución.

| ID | Criterio | Evidencia prevista | Estado actual |
|---|---|---|---|
| VAL-01 | Cada necesidad se relaciona con requisito y componente | matriz OE/RT/CAM | Especificado |
| VAL-02 | La salida tiene capacidad y fechas válidas | esquema y pruebas de modelo | Pendiente de implementación |
| VAL-03 | Estados y filtros producen el mismo resultado en servicios | casos de agregación | Pendiente |
| VAL-04 | KPI-01 a KPI-13 respetan fórmulas y bordes | pruebas unitarias con fixtures | Pendiente |
| VAL-05 | API cumple contratos, meta y errores | pruebas de integración | Pendiente |
| VAL-06 | Dataset no usa información posterior al corte | auditoría de features y particiones | Pendiente |
| VAL-07 | Modelo se compara con líneas base en prueba temporal | informe reproducible de métricas | Pendiente |
| VAL-08 | Interfaz diferencia confirmado/esperado y muestra advertencias | recorrido de prototipo | Pendiente |
| VAL-09 | Escenarios sin datos/capacidad/historia son comprensibles | casos de aceptación | Pendiente |
| VAL-10 | Datos personales no ingresan al dataset o API analítica | revisión de campos | Pendiente |
| VAL-11 | Simulación puede regenerarse con misma configuración | hash/configuración/script | Pendiente |
| VAL-12 | Estado declarado coincide con evidencia | registro de cambios y commits | En control |

## Escenarios de aceptación

- E-01: salida abierta sin reservas.
- E-02: salida con capacidad 30 y 18 turistas confirmados.
- E-03: predicción 25 con rango y línea base visibles.
- E-04: demanda esperada superior a capacidad.
- E-05: capacidad nula o negativa.
- E-06: historia insuficiente para el horizonte.
- E-07: filtros sin resultados.
- E-08: modelo vencido o fallo del servicio.

## Trazabilidad de cambios

| Cambio | Requisito principal | Artefacto |
|---|---|---|
| CAM-001 a CAM-005 | RT-401, RT-402 | `data-model.md` |
| CAM-006 | RNF-404 | diseño predictivo y metodología |
| CAM-007 | RT-403 | `analytics-architecture.md` |
| CAM-008 y CAM-009 | RT-404 a RT-406 | `indicator-catalog.md` |
| CAM-010 | RT-407 a RT-410 | `predictive-design.md` |
| CAM-011 y CAM-012 | RT-411 | `interface-design.md` |
| CAM-013 | criterios VAL-01 a VAL-12 | esta matriz |

