# Evidencia — SPEC 012 / T-1207

Fecha: 2026-11-24  
Alcance: presentación frontend de viabilidad económica y orientación de planificación por salida.

## Resultado implementado

- Cliente tipado para `GET /api/v1/analytics/departures/:id/economics` con contrato `1.5.0` / `t1206-v1`.
- Estado independiente en el contexto analítico, protección ante respuestas obsoletas y recarga controlada.
- Consulta económica sincronizada con el horizonte predictivo de 7, 14 o 30 días.
- Panel incorporado al detalle de salida con:
  - costos fijos planificados;
  - costo variable y aporte unitario para cubrir costos fijos;
  - mínimo económico, mínimo operativo y mínimo final;
  - turistas confirmados y faltantes;
  - resultado con confirmados y resultado estimado solo cuando la predicción es utilizable;
  - estado económico explicado sin códigos técnicos;
  - fecha de referencia, fecha límite y días restantes;
  - orientación gradual y acciones a evaluar;
  - aclaración de cálculo simplificado y decisión humana.

## Estados cubiertos

- información económica incompleta;
- precio que no cubre el costo variable;
- capacidad insuficiente;
- mínimo aún no cubierto;
- mínimo esperado según estimación;
- mínimo alcanzado;
- predicción no utilizable sin publicar resultados estimados.

## Verificación

| Control | Resultado |
|---|---|
| Pruebas específicas de servicio, contexto, detalle y panel | 24/24 aprobadas antes de la corrección |
| Regresión frontend completa | 74/74 aprobadas |
| Build `tsc -b && vite build` | Aprobado |
| ESLint dirigido a archivos T-1207 | 0 errores; 1 warning preexistente de Fast Refresh en `AnalyticsContext.tsx` |
| `git diff --check` | Sin errores; solo avisos de normalización LF/CRLF del repositorio |

## Auditoría y corrección

La auditoría inicial identificó que la orientación temporal no mostraba su fecha de referencia y expresaba el tiempo únicamente como porcentaje. La corrección añadió la fecha analizada y los días restantes hasta la fecha límite, conservando el porcentaje como contexto secundario. La prueba del panel verifica ambos datos.

## Límites

- No se modificó el backend, la base de datos ni el modelo predictivo.
- No se ejecutó una decisión automática ni se modificó el estado de ninguna salida.
- Los importes son planificación simplificada con datos ficticios; no constituyen contabilidad ni validación empresarial.
- La verificación integral de escenarios y navegador corresponde a T-1208.
- No se realizó commit ni push.
