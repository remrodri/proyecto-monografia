# Auditoría final de T-812

- Fecha: 2026-11-23
- Modo: solo lectura sobre implementación, pruebas, evidencia y documentación de cierre.
- Alcance: dataset temporal `t812-v1`, predictores, etiqueta, fuga temporal, partición, claves, hashes, descartes, PII, CLI y regresión.
- Dictamen: **APROBADO**. No quedan hallazgos críticos ni importantes abiertos.

## Cierre de hallazgos de la auditoría inicial

- I-01, fuga temporal en la ocupación histórica: cerrado. La ocupación histórica suma solo reservas con `createdAt` estrictamente anterior al corte. La prueba específica que verifica el caso pasó y la suite backend completa pasó 107/107.
- I-02, contrato técnico sin dataset: cerrado. `docs/analytics-api-contract.md` describe el dataset T-812, su CLI, grano, horizontes, predictores, etiqueta, partición, hashes, resumen y privacidad.
- O-01, generación en memoria: aceptada y documentada como limitación de escala.
- O-02, sin eventos externos: aceptada y declarada en las advertencias.
- O-03, datos ficticios: aceptada; no se declara validación empresarial.

## Verificación final

- Grano: 1200 filas para 400 salidas incluidas y tres horizontes por salida.
- Claves: 1200 claves únicas, 0 duplicados.
- Horizontes: 30, 14 y 7 días.
- Salidas: 425 candidatas, 400 incluidas, 7 descartes por origen no simulado y 18 por resultado no disponible.
- Descartes por fechas, capacidad, paquete o corte: 0.
- Partición: `train` 280 salidas/840 filas; `validation` 60/180; `test` 60/180; ninguna salida repartida entre particiones.
- Fuga temporal: las reservas posteriores al corte no entran en features; la ocupación histórica usa solo reservas conocidas antes del corte.
- Etiqueta: incluye todas las reservas no canceladas, incluidas las posteriores al corte.
- Reservas canceladas: excluidas de features y etiqueta.
- Salidas sin reservas previas: conservan filas válidas con demanda cero.
- PII: sin claves prohibidas, correos, teléfonos, tokens, cadenas de conexión ni credenciales.
- MongoDB: solo lectura; no se escribió en la base.
- Reproducibilidad: dos ejecuciones con el mismo `--generated-at` produjeron archivos idénticos; `datasetHash` `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`.
- Caso manual: `00a2a24fc03d993c853754d6`, corte 2026-08-08, 2 turistas en features y 6 en la etiqueta final; coincide con MongoDB.

## Evidencia de ejecución

- Suite específica: `tests/analytics/analyticsPredictiveDataset.test.ts`, 11/11.
- Suite backend: 15 suites, 107/107.
- Regresión frontend: 7 archivos, 22/22.
- Build backend: aprobado.
- Build frontend: aprobado; solo advertencia preexistente de tamaño de chunk.
- Evidencia documental: `evidence/spec-008-t812-dataset-evidence.md`.
- Evidencia JSON: `evidence/spec-008-t812-dataset-summary.json`.
- Auditoría inicial: `audits/spec-008-t812-initial-audit-2026-11-23.md`.
- Contrato técnico: `docs/analytics-api-contract.md`.

## Límites declarados

- Datos ficticios; no existe validación empresarial.
- No se entrenaron modelos ni se calcularon métricas de error; corresponde a T-813.
- No se expuso predicción por API ni frontend; corresponde a T-814 a T-817.
- No se incluyeron eventos externos por falta de fuente reproducible al corte.
- La generación carga las colecciones analíticas en memoria; se acepta para el volumen ficticio actual.
- No se modificaron autenticación, roles, reservas, pagos, frontend, SPEC 009 ni la monografía.
- No hubo commit ni push.

## Decisión

T-812 se cierra como `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` a nivel empresarial. El dataset es reproducible, no tiene fuga temporal conocida, no contiene PII y conserva la regresión de la capa analítica. T-813 no fue iniciada.
