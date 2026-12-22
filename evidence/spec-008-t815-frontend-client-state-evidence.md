# Evidencia T-815 — Cliente tipado y estado analítico

- Fecha: 2026-11-23.
- Estado: `IMPLEMENTADA` y `PROBADA` técnicamente; no `VALIDADA` empresarialmente.
- Componente modificado: frontend React/Vite.
- Backend de referencia: contratos publicados hasta T-814.

## Alcance implementado

El frontend dispone de contratos TypeScript, funciones de cliente y estado compartido para:

- base `/analytics`;
- resumen `/analytics/summary`;
- listado paginado `/analytics/departures`;
- detalle `/analytics/departures/:id`;
- tendencias `/analytics/trends`;
- predicción `/analytics/departures/:id/prediction`;
- métricas `/analytics/predictions/metrics`.

Los tipos cubren filtros, cursor, estados descriptivos y predictivos, metadatos, advertencias, capacidad, ocupación, ritmo, series, bandas MAE, versiones y métricas. El contrato público no usa `any`.

## Estado y concurrencia

Cada recurso mantiene de forma independiente:

- `data`;
- `loading`;
- `error`.

Las generaciones por recurso descartan respuestas obsoletas. Una respuesta antigua de resumen, lista, detalle, tendencias, predicción o métricas no puede reemplazar la solicitud más reciente del mismo recurso. Un error controlado conserva el último dato válido disponible y presenta el mensaje del backend o un fallback específico.

El cliente elimina parámetros vacíos o indefinidos, conserva valores numéricos como `limit` y deduplica solicitudes idénticas simultáneas. No calcula indicadores en el navegador ni solicita colecciones transaccionales completas.

## Pruebas

- Pruebas específicas de servicio y contexto: 9/9 aprobadas.
- Suite frontend completa: 8 archivos, 27/27 aprobadas.
- Build frontend: aprobado.
- ESLint dirigido: 0 errores; permanece una advertencia preexistente de Fast Refresh por exportar hook y proveedor en el mismo archivo.
- `git diff --check`: sin errores; solo avisos locales LF/CRLF.

Las pruebas cubren rutas, compactación de parámetros, deduplicación, mensajes de error, almacenamiento tipado, conservación de datos tras error y respuestas fuera de orden.

## Auditorías y límites

La auditoría inicial registró un hallazgo menor sobre la referencia usada durante la limpieza del proveedor. Se capturó explícitamente el mapa de generaciones dentro del efecto y se repitieron pruebas, build y lint. La auditoría final aprobó sin hallazgos críticos ni importantes.

T-815 no añade indicadores, filtros visibles, gráficos ni detalle predictivo a la pantalla. Esas superficies corresponden a T-816 y T-817. No se modificaron backend, autenticación, roles, datos, SPEC 009 ni flujos transaccionales. No hubo commit ni push durante la tarea.

