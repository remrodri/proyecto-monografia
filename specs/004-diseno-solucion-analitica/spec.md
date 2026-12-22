# SPEC 004 — Diseño integral de la solución analítica

## Estado

`AUDITORÍA FINAL APROBADA` — 2026-11-12. Diseño integral completado; CAM-001 a CAM-013 en estado `ESPECIFICADO`.

## Propósito

Especificar la solución TO-BE que transforma los datos transaccionales de la aplicación en indicadores descriptivos y una estimación de turistas por salida, accesibles mediante un módulo web de planificación.

## Objetivos cubiertos

- **OE-2:** datos, variables e indicadores.
- **OE-3:** arquitectura, modelo de datos, analítica descriptiva e interfaces.
- **OE-4:** componente predictivo para turistas esperados por salida.
- **OE-5:** validación de coherencia, utilidad y viabilidad del diseño.

## Usuarios y decisiones

| Usuario | Decisiones apoyadas |
|---|---|
| Responsable comercial | Priorizar promoción, comparar productos y observar ritmo de reservas |
| Responsable operativo | Dimensionar cupos y recursos, detectar baja o alta ocupación esperada |
| Administrador | Mantener salidas, capacidades, estados y calidad de datos |

## Contrato de datos

- La unidad central será `TourDeparture` o una evolución explícita de `Date_Ranges` con identidad estable.
- Toda salida tendrá paquete, inicio, fin, capacidad positiva, estado y timestamps.
- Las fechas se almacenarán como valores temporales normalizados, no como cadenas `DD-MM-YYYY`.
- Los estados de reserva canónicos serán `pending`, `confirmed`, `cancelled` y `completed`; la equivalencia con `paid` deberá resolverse antes de agregar.
- Las métricas de demanda excluirán `cancelled`; las reglas particulares se documentarán por indicador.
- Una reserva puede representar varios turistas; nunca se equipararán ambos conteos.
- Los datos simulados tendrán semilla, configuración, periodo y marca de procedencia.

## Requisitos funcionales

- **RT-401:** formalizar la salida y su capacidad.
- **RT-402:** normalizar fechas y estados antes de cualquier agregación.
- **RT-403:** centralizar indicadores en una capa analítica del backend.
- **RT-404:** ofrecer filtros por periodo, paquete, destino, tipo, estado y salida.
- **RT-405:** calcular turistas, reservas, ingresos, capacidad, ocupación, disponibilidad, anticipación y ritmo.
- **RT-406:** presentar tendencias y comparaciones con reglas visibles.
- **RT-407:** estimar cantidad final de turistas por salida para cortes de 30, 14 y 7 días cuando exista evidencia suficiente.
- **RT-408:** derivar ocupación esperada a partir de predicción y capacidad.
- **RT-409:** comparar el modelo con una línea base y preservar separación temporal.
- **RT-410:** exponer contexto de predicción: corte, horizonte, demanda confirmada, versión y advertencias.
- **RT-411:** manejar sin datos, insuficiencia histórica, errores, resultados vencidos y salidas sin capacidad.
- **RT-412:** integrar el módulo sin alterar autenticación ni flujos transaccionales no relacionados.

## Requisitos no funcionales

- **RNF-401 — Trazabilidad:** cada resultado se rastrea a fórmula, filtros y fuente.
- **RNF-402 — Consistencia:** frontend y backend consumen el mismo vocabulario y contratos.
- **RNF-403 — Privacidad:** datos personales se minimizan y agregan.
- **RNF-404 — Reproducibilidad:** simulación, preparación y evaluación usan configuración versionada.
- **RNF-405 — Interpretabilidad:** la predicción no se muestra como cifra aislada ni causal.
- **RNF-406 — Robustez:** respuestas distinguen `no-data`, `insufficient-history`, `invalid-capacity`, `stale-model` y error técnico.
- **RNF-407 — Rendimiento:** el backend entrega agregados; el navegador no descarga colecciones completas para recalcularlos.
- **RNF-408 — Seguridad proporcional:** endpoints protegidos por los roles existentes; no se rediseña autenticación.

## Indicadores mínimos

1. Turistas confirmados o vigentes por salida.
2. Reservas vigentes por salida.
3. Ingresos reservados y pagos registrados.
4. Capacidad y cupos disponibles.
5. Ocupación confirmada.
6. Turistas esperados y ocupación esperada.
7. Anticipación promedio o mediana.
8. Ritmo de reservas por ventana.
9. Variación temporal y comparación por paquete/destino/tipo.
10. Error histórico del modelo por horizonte cuando exista prueba válida.

## Diseño predictivo

- Objetivo: turistas finales no cancelados por salida.
- Grano: una fila por `departure_id` y `cutoff_date`.
- Cortes iniciales: 30, 14 y 7 días antes de inicio; configurables y sujetos a suficiencia.
- Línea base: demanda acumulada al corte y promedio histórico de salidas comparables.
- Modelos candidatos iniciales: regresión regularizada y árbol/ensamble de complejidad controlada; no se obliga deep learning.
- Partición: entrenamiento, validación y prueba en orden cronológico.
- Métrica primaria: MAE en turistas; secundarias RMSE y WAPE cuando el denominador sea estable.
- Selección: error, estabilidad por horizonte, interpretabilidad y utilidad; no solo mejor promedio.

## Arquitectura objetivo

1. MongoDB transaccional con salida formalizada.
2. Preparación analítica reproducible.
3. Módulo `analytics` en backend para indicadores y predicción.
4. Adaptador desacoplado del modelo predictivo y registro de versión.
5. API `/api/v1/analytics` para resumen, series, salidas y predicciones.
6. Módulo frontend de planificación con filtros, resumen, tendencias, detalle y estados.

## Validación

- Trazabilidad objetivo–requisito–componente–evidencia.
- Consistencia de fórmulas y contratos.
- Escenarios de baja demanda, alta ocupación, salida sin reservas, capacidad inválida e historia insuficiente.
- Pruebas temporales y comparación con línea base si existe prototipo predictivo.
- Validación de interfaces mediante prototipos y recorridos de tareas.
- Juicio de expertos únicamente si se realiza y documenta.

## Exclusiones

- Cancelación como nueva funcionalidad.
- Automatizar decisiones o modificar capacidad sin intervención humana.
- Afirmar impacto real o precisión empresarial con datos simulados.
- Deep learning como requisito.
- Refactorización integral de autenticación, frontend o backend.
- Despliegue productivo.

## Criterios de aceptación

- Todos los cambios CAM-001 a CAM-013 quedan cubiertos por requisitos o validación.
- Datos, fórmulas, API, vistas y predicción describen la misma unidad y estados.
- Se definen entradas, transformaciones, salidas, errores y límites.
- No existe fuga de información en el diseño del dataset.
- Las interfaces muestran contexto y acciones, no solo gráficos.
- El diseño puede evaluarse sin depender de implementación completa.
- La auditoría final no conserva hallazgos críticos ni importantes.

