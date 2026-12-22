# Anexo B — Especificación de la solución analítica

Este anexo presenta el inventario de artefactos que materializan el diseño TO-BE. Su propósito es facilitar la trazabilidad entre requisitos, decisiones técnicas, componentes analíticos y criterios de validación.

## Propósito

Identificar los artefactos verificables que sustentan el modelo adaptado, los resultados de diseño y la propuesta del Capítulo IV. Todos se encuentran en estado `ESPECIFICADO`; no constituyen evidencia de implementación o prueba.

**Tabla B1**  
*Artefactos de especificación de la solución analítica*

| Artefacto | Contenido principal | Relación |
|---|---|---|
| `evidence/design/data-model.md` | salida, entidades, estados, reglas, granularidad, calidad y simulación | CAM-001 a CAM-006; OE-2 y OE-3 |
| `evidence/design/indicator-catalog.md` | KPI-01 a KPI-13, fórmulas, unidades, filtros y decisiones | CAM-008 y CAM-009; OE-2 |
| `evidence/design/analytics-architecture.md` | componentes, diagrama, API, respuestas, errores y seguridad | CAM-007; OE-3 |
| `evidence/design/predictive-design.md` | objetivo, dataset por corte, variables, partición, bases, modelos y métricas | CAM-010; OE-4 |
| `evidence/design/interface-design.md` | cinco vistas, estados y wireframes | CAM-011 y CAM-012; OE-3 |
| `evidence/design/validation-matrix.md` | VAL-01 a VAL-12, escenarios y trazabilidad | CAM-013; OE-5 |

*Nota.* Elaboración propia. Las rutas identifican evidencia interna del proyecto y deberán expresarse de forma descriptiva en el documento entregable.

## Estado y límites

- CAM-001 a CAM-013: `ESPECIFICADO`.
- Implementación: pendiente.
- Pruebas técnicas: pendientes.
- Validación con datos o usuarios reales: no realizada.
- Datos simulados: estrategia definida; generación pendiente.

El anexo permite verificar que el Capítulo IV deriva de contratos concretos y que cualquier avance futuro deberá registrarse en `docs/change-status.md` con su evidencia correspondiente.

