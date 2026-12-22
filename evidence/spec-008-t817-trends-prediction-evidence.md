# Evidencia T-817 — tendencias y detalle predictivo

Fecha: 2026-11-23  
Estado: IMPLEMENTADA y PROBADA técnicamente; no VALIDADA empresarialmente.

## Alcance verificado

- Selección y cierre accesibles del detalle desde la tabla agregada.
- Detalle descriptivo de capacidad, turistas confirmados, cupos y ocupación.
- Curva acumulada observada con granularidad diaria, semanal y mensual, descripción accesible y tabla de valores exactos.
- Predicción a 30, 14 y 7 días con demanda confirmada y estimada, banda de referencia MAE, ocupación esperada, fecha de corte, predictor, versión y métricas.
- Estados `available`, `no-data`, `insufficient-history`, `invalid-capacity` y `stale-model`.
- Carga, error recuperable, advertencias, procedencia simulada y protección frente a respuestas o advertencias de una salida anterior.
- Ausencia de acciones automáticas: la interfaz presenta evidencia y conserva la decisión en el usuario.

## Archivos funcionales

- `tourOperatorReactMui/src/features/analytics/components/AnalyticsFoundation.tsx`
- `tourOperatorReactMui/src/features/analytics/components/AnalyticsDepartureDetail.tsx`
- `tourOperatorReactMui/src/features/analytics/test/AnalyticsFoundation.test.tsx`
- `tourOperatorReactMui/src/features/analytics/test/AnalyticsDepartureDetail.test.tsx`

## Verificación

- Pruebas del detalle: 9/9 aprobadas.
- Bloque específico de resumen y detalle: 13/13 aprobadas.
- Suite frontend completa: 10 archivos, 41/41 pruebas aprobadas.
- Build frontend: aprobado; permanece únicamente la advertencia conocida por tamaño del paquete.
- ESLint dirigido a los archivos de T-817: aprobado sin errores ni advertencias.
- Verificación visual automatizada: no declarada; la herramienta integrada no estuvo disponible en el ciclo anterior y la cobertura de este cierre es técnica mediante DOM accesible y pruebas de interacción.

## Auditoría y correcciones

La auditoría inicial registró un hallazgo importante: durante el cambio de salida podían mostrarse momentáneamente advertencias pertenecientes a la selección anterior. También registró dos hallazgos menores: el error de métricas no se incorporaba al error recuperable común y el estado `no-data` no tenía una prueba directa. Se condicionaron datos y advertencias al identificador vigente, se integró el error de métricas al reintento y se añadieron las pruebas faltantes.

La auditoría final aprobó T-817 sin hallazgos críticos ni importantes abiertos.

## Límites

- No se realizó validación empresarial.
- No se modificaron backend, autenticación, roles, modelo predictivo ni SPEC 009.
- No se inició T-818.
- No hubo commit ni push durante esta tarea.
- La consulta de estado/diff del worktree frontend presentó una anomalía local de Git; el cierre se sustenta en archivos inspeccionados, pruebas, build y lint, sin afirmar un estado Git no observado.
