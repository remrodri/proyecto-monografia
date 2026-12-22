# Auditoría inicial de T-815 — Cliente tipado y estado analítico

- Fecha: 2026-11-23.
- Modalidad: revisión de solo lectura posterior al Build.
- Alcance: tipos, cliente, contexto y pruebas del frontend analítico.

## Resultado previo a corrección

No se detectaron hallazgos críticos ni importantes. Se detectó un hallazgo menor nuevo y un aviso preexistente no bloqueante.

## Evidencia revisada

- Contratos tipados para overview, resumen, lista, detalle, tendencias, predicción y métricas.
- Rutas y parámetros coincidentes con los contratos backend T-809 a T-814.
- Estado independiente por recurso con `data`, `loading` y `error`.
- Generaciones independientes que impiden que una respuesta obsoleta reemplace el recurso más reciente.
- Sin `any` en el contrato público ni en los archivos modificados.
- Cliente sin descargas de colecciones completas ni cálculos de indicadores.
- 9/9 pruebas específicas y 27/27 pruebas frontend aprobadas.
- Build frontend aprobado.
- ESLint dirigido: 0 errores y 2 advertencias.

## Hallazgos

### M-01 — Captura ambigua del ref durante la limpieza del proveedor

- Severidad: **MENOR**.
- Archivo: `src/features/analytics/context/AnalyticsContext.tsx`.
- Evidencia: `react-hooks/exhaustive-deps` advierte que `generations.current` puede cambiar antes de ejecutarse la limpieza del efecto.
- Riesgo: bajo; la referencia actual es estable, pero la intención de invalidar todas las solicitudes al desmontar debe quedar inequívoca.
- Corrección requerida: capturar el objeto de generaciones al iniciar el efecto y usar esa referencia en la limpieza.

## Aviso preexistente aceptado

`react-refresh/only-export-components` continúa señalando que el archivo exporta el hook y el proveedor. Esta estructura ya existía antes de T-815; separarla sería una refactorización ajena y no afecta compilación, pruebas ni contrato.

## Dictamen inicial

T-815 puede pasar a corrección limitada de M-01. No se autoriza ampliar el alcance ni iniciar T-816.

