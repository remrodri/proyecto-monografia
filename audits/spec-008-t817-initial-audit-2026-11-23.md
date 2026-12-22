# Auditoría inicial de T-817 — Tendencias y detalle predictivo

- Fecha: 2026-11-23.
- Modalidad: revisión de solo lectura posterior al Build.
- Alcance: panel de detalle, curva, controles, predicción y estados.

## Resultado previo a corrección

El bloque compila, el lint dirigido no tiene errores y las pruebas iniciales pasan. Se detectó un hallazgo importante y dos menores antes del cierre.

## Evidencia revisada

- Acción accesible `Ver detalle` desde la tabla.
- Detalle con capacidad, confirmados, cupos y ocupación.
- Curva SVG accesible y tabla con valores exactos recientes.
- Granularidad día/semana/mes y horizonte 30/14/7.
- Predicción disponible con estimación, banda MAE, ocupación, corte, predictor y versión.
- Estados de historia insuficiente, modelo vencido y capacidad inválida.
- Orientación no automática y datos simulados visibles.
- 10/10 pruebas de componentes iniciales, build aprobado y ESLint dirigido sin errores.

## Hallazgos

### I-01 — Advertencias de una salida anterior pueden permanecer visibles

- Severidad: **IMPORTANTE**.
- Archivo: `AnalyticsDepartureDetail.tsx`.
- Evidencia: el detalle filtra `trendData` y `predictionData` por `departureId`, pero la sección de advertencias usa directamente `trends.data.warnings` y `prediction.data.warnings`.
- Riesgo: al cambiar rápidamente de salida, el contexto conserva el dato anterior durante la carga y puede mostrar advertencias que no pertenecen a la selección actual.
- Corrección: usar advertencias únicamente de recursos cuya identidad coincida con `departureId`.

### M-01 — Error de métricas predictivas no visible

- Severidad: **MENOR**.
- Evidencia: `predictionMetrics.error` no participa en el mensaje recuperable.
- Corrección: incorporarlo al error del panel y al reintento ya existente.

### M-02 — Estado `no-data` sin prueba de presentación

- Severidad: **MENOR**.
- Evidencia: el componente tiene texto para `no-data`, pero las pruebas cubren disponible, insuficiente, vencido e inválido.
- Corrección: añadir el caso controlado `no-data` a la prueba parametrizada.

## Observación de entorno

Los comandos Git que requieren worktree devolvieron un error local pese a que `git log` y `rev-parse` reconocen el repositorio. Los cambios se limitaron por rutas conocidas y el último commit publicado es `b56c646`. Esta anomalía no autoriza commit ni push y se registra como limitación de la auditoría.

## Dictamen inicial

T-817 no se aprueba todavía. Deben cerrarse I-01, M-01 y M-02, repetir pruebas/build/lint y ejecutar auditoría final. T-818 permanece fuera del alcance.

