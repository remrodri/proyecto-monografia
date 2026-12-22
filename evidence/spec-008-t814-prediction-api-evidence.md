# Evidencia de T-814 — API predictiva, métricas y estados

- Fecha: 2026-11-23.
- Estado: `IMPLEMENTADA` y `PROBADA` técnicamente; no `VALIDADA` empresarialmente.
- Contrato: `1.3.0`, release `t814-v1`.
- Artefacto: `t813-v1`, dataset `t812-v1`, `runHash` `84328dfb399b39e8f9a1abef5c97aafa625fca4af977d838c19a675d6280aa5d`.
- Datos: ficticios y simulados; no representan resultados reales de una empresa.

## Superficies implementadas

- `GET /api/v1/analytics/departures/:id/prediction?horizonDays=30|14|7`.
- `GET /api/v1/analytics/predictions/metrics`.

La API reutiliza autenticación y roles existentes, no modifica MongoDB y no altera los contratos T-808 a T-810. La predicción devuelve demanda al corte, predictor, estimación, banda MAE, capacidad, ocupación esperada, versiones, hashes, métricas y advertencias.

## Recomendación publicada

| Horizonte | Predictor | MAE de prueba |
|---:|---|---:|
| 30 días | Árbol de regresión | 2.116667 |
| 14 días | Acumulado al corte | 1.383333 |
| 7 días | Acumulado al corte | 0.650000 |

El endpoint de métricas no expone el artefacto interno, coeficientes, nodos o identificadores categóricos.

## Estados verificados

- `available`: devuelve estimación y ocupación esperada.
- `no-data`: salida no simulada o sin datos mínimos; no inventa estimación.
- `insufficient-history`: corte posterior al `asOf`; estimación `null`.
- `invalid-capacity`: capacidad y ocupación `null`.
- `stale-model`: artefacto con más de 90 días; estimación `null`.
- `EXPECTED_OVERCAPACITY`: conserva predicción y ocupación superior a 100 % sin truncamiento.

`dataOrigin` identifica el artefacto simulado y `departureDataOrigin` identifica separadamente la procedencia de la salida.

## Verificación directa

La lectura directa sobre MongoDB Docker encontró una salida simulada utilizable en el horizonte de 14 días y devolvió:

- estado `available`;
- predictor `baseline-accumulated`;
- 10 turistas confirmados y 10 estimados;
- ocupación esperada 62.5 %;
- contrato `1.3.0`.

El endpoint de métricas devolvió los tres horizontes, sus predictores y MAE, con el `runHash` esperado. Solo se registraron agregados técnicos; no se incluyeron identificadores de salida, personas, credenciales o tokens.

## Pruebas y auditoría inicial

- Build backend: aprobado.
- Pruebas específicas tras corrección: 12/12.
- La auditoría inicial detectó dos hallazgos importantes y uno menor:
  - validación runtime ausente del artefacto;
  - contrato/evidencia pendientes;
  - ambigüedad entre origen del modelo y de la salida.
- Se añadió validación de versiones, hashes, estructura y horizontes; una prueba negativa rechaza el artefacto alterado.
- Se añadió `departureDataOrigin` y se completó el contrato.

## Privacidad, seguridad y límites

- Sin token: `401`; guía: `403`; roles autorizados: `200`.
- ObjectId, horizonte y parámetros desconocidos: `400`; salida inexistente: `404`.
- Las respuestas no contienen PII, credenciales, comprobantes, turistas individuales ni reservas individuales.
- La banda `±MAE` no es un intervalo probabilístico.
- La reconstrucción por solicitud es aceptable para 425 salidas ficticias, pero queda como deuda de escalabilidad.
- No se inició T-815, no se modificó el frontend ni SPEC 009 y no hubo commit ni push.

