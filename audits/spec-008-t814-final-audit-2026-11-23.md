# Auditoría final de T-814 — API predictiva, métricas y estados

- Fecha: 2026-11-23.
- Alcance: T-814 de SPEC 008.
- Modalidad: revisión final de solo lectura después de las correcciones.
- Dictamen: **APROBADO**.

## Resultado

No quedan hallazgos críticos ni importantes abiertos. T-814 expone predicción por salida, métricas del modelo, contexto reproducible, advertencias y estados controlados sin modificar el frontend, SPEC 009 ni los contratos anteriores.

## Verificaciones realizadas

- Contrato `1.3.0` y release `t814-v1` documentados.
- Rutas verificadas: `GET /api/v1/analytics/departures/:id/prediction?horizonDays=30|14|7` y `GET /api/v1/analytics/predictions/metrics`.
- Estados cubiertos: `available`, `no-data`, `insufficient-history`, `invalid-capacity` y `stale-model`.
- La sobrecapacidad esperada conserva el valor calculado y emite `EXPECTED_OVERCAPACITY`; no se trunca artificialmente.
- El artefacto se valida en tiempo de ejecución por versión, dataset, hashes, horizontes y estructura.
- La copia consumida por el backend y `evidence/spec-008-t813-model-evaluation.json` comparten SHA-256 `73D3759A59E34BAF5E0A5EB3C127D4CC4823AFBB0617EF2A5D002A7991AD72D1`.
- La respuesta distingue `dataOrigin` del modelo y `departureDataOrigin` de la salida.
- No se exponen PII, credenciales, reservas individuales, turistas individuales, coeficientes, nodos ni identificadores categóricos internos.
- Control de acceso comprobado: `401` sin token, `403` para guía y `200` para administrador y operador.
- Build backend: aprobado.
- Pruebas específicas T-814: 12/12 aprobadas.
- Regresión backend: 17 suites, 128/128 pruebas aprobadas.
- Build frontend: aprobado; solo conserva la advertencia preexistente de tamaño del bundle.
- Regresión frontend: 22/22 pruebas aprobadas.
- Verificación directa contra MongoDB Docker: estado `available`, horizonte 14, predictor `baseline-accumulated`, 10 turistas confirmados, 10 estimados y ocupación esperada 62.5 %; métricas y `runHash` coincidentes.
- `git diff --check`: sin errores; únicamente avisos de conversión LF/CRLF.

## Cierre de hallazgos iniciales

| Hallazgo | Severidad inicial | Cierre |
|---|---|---|
| I-01. Artefacto aceptado solo por tipado estático | Importante | Cerrado mediante validación runtime y prueba negativa de artefacto alterado. |
| I-02. Contrato y evidencia incompletos | Importante | Cerrado en `docs/analytics-api-contract.md` y `evidence/spec-008-t814-prediction-api-evidence.md`. |
| M-01. Ambigüedad del origen de datos | Menor | Cerrado separando `dataOrigin` y `departureDataOrigin`. |

## Deuda aceptada

La reconstrucción de variables consulta las colecciones analíticas por solicitud. Es adecuada para las 425 salidas ficticias actuales y el navegador recibe solo agregados, pero deberá evaluarse materialización, caché o cálculo por lote antes de una escala productiva mayor. Esta deuda no bloquea T-814.

## Límites del dictamen

- La prueba es técnica sobre datos ficticios y simulados; no constituye validación empresarial.
- La banda basada en MAE es una referencia de error observado, no un intervalo probabilístico.
- No se inició T-815 y no se realizó commit ni push.

