# Auditoría inicial de T-816 — Resumen y filtros

- Fecha: 2026-11-23.
- Modalidad: revisión de solo lectura posterior al Build.
- Alcance: vista de resumen, filtros, estados y tabla agregada.

## Resultado previo a corrección

La vista cumple la mayor parte del contrato y aprobó pruebas, build y lint, pero queda un hallazgo importante que impide cerrar T-816.

## Evidencia revisada

- Ocho indicadores descriptivos consumidos del backend, con unidades y ayuda de fórmula.
- Ingreso identificado como reservado, sin presentarlo como utilidad o rentabilidad.
- Ocupación no inventada ante capacidad inválida.
- Filtros por periodo, paquete, destino y salida con aplicar/limpiar.
- Estados de carga, vacío y error recuperable.
- Etiqueta persistente `DATOS SIMULADOS`, advertencias y tabla agregada.
- Adaptación mediante grillas responsivas y tabla desplazable.
- 4/4 pruebas específicas, 31/31 frontend, build aprobado y ESLint dirigido sin errores.

## Hallazgos

### I-01 — Catálogo de filtros limitado a la primera página

- Severidad: **IMPORTANTE**.
- Archivo: `src/features/analytics/components/AnalyticsFoundation.tsx`.
- Evidencia: paquete, destino y salida se derivan únicamente de `departures`, solicitado con `limit: 100`; la base contiene más salidas.
- Riesgo: una salida o dimensión que no aparezca en las primeras 100 no puede seleccionarse, aunque el backend acepte su identificador. El filtro presentado como completo sería parcial.
- Corrección requerida: construir un catálogo paginado desde `/analytics/departures`, usando exclusivamente agregados, con límite de seguridad y estado independiente. La tabla puede conservar su primera página visible.

## Observaciones no bloqueantes

- La herramienta de navegador integrada no pudo iniciarse por un error local al escribir sus recursos; no se declara verificación visual manual.
- La advertencia preexistente de tamaño del bundle permanece fuera del alcance.

## Dictamen inicial

T-816 no se aprueba todavía. Debe corregirse I-01, repetir pruebas/build/lint y ejecutar auditoría final. T-817 permanece fuera del alcance.

