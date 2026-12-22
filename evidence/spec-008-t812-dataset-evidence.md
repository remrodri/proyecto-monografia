# Evidencia de T-812 - Dataset temporal predictivo

- Fecha: 2026-11-23
- Spec: SPEC 008
- Tarea: T-812, construir dataset temporal sin fuga.
- Estado declarado: `IMPLEMENTADA` y `PROBADA` técnicamente; no `VALIDADA` a nivel empresarial.
- Datos: ficticios, MongoDB local `tourOperatorAPIDB`; `asOf` 2026-11-13T23:59:59.999Z; simulación `t807-v1`; no representan observaciones reales de una empresa.
- Repositorios:
  - Backend: `C:\Users\remrodri\Github\tourOperatorExpress`, rama `feature/analitica-turistica`, HEAD `3544aa96fec36ed5eb07a6cb13ce0a820f054249`; cambios de T-812 sin commit.
  - Frontend: `C:\Users\remrodri\Github\tourOperatorReactMui`, limpio en `2c946678cdf7463fc138ff91c6c79f9bf08b81f9`; sin cambios de T-812.
  - Monografía: `C:\Users\remrodri\Github\proyecto-monografia`, sin repositorio Git.

## Alcance ejecutado

T-812 construyó un dataset versionado con una fila por `departureId × cutoffDate` para horizontes de 30, 14 y 7 días. La generación es determinista, idempotente, sin PII y con separación temporal por salida. No se entrenaron modelos, no se calculó MAE, no se expuso predicción por API ni se modificó el frontend. Tampoco se modificaron autenticación, roles, reservas, pagos, SPEC 009 ni la monografía.

El dataset se genera por CLI y no es un endpoint HTTP. La API descriptiva de T-808 a T-810 conserva su contrato y su regresión.

## Datos de partida

| Colección | Documentos |
|---|---:|
| `Date_Ranges` | 425 |
| `Bookings` | 1480 |
| `Payments` | 1816 |
| `Tour_Packages` | 14 |
| `Tourists` | 3335 |
| `Roles` | 3 |

La generación solo leyó `Date_Ranges`, `Bookings` y `Tour_Packages`; no escribió en MongoDB.

## Contrato implementado

- Versión: `t812-v1`.
- `asOf`: `2026-11-13T23:59:59.999Z`.
- Zona horaria: UTC.
- Origen admitido: `dataOrigin = simulated`.
- `cutoffAt`: inicio de la salida menos el horizonte, a las `00:00:00.000Z`.
- Predictores: reservas no canceladas con `createdAt` válido y estrictamente anterior al corte.
- Estados incluidos: `pending`, `confirmed`, `paid` (alias legado) y `completed`; `cancelled` se excluye.
- Turistas: `touristsIds.length`.
- Etiqueta `labelFinalTourists`: suma de turistas de todas las reservas no canceladas, incluidas las posteriores al corte.
- Partición: 70/15/15 por fecha de inicio, sin separar salidas de la misma fecha ni los tres horizontes de una salida.
- Clave: `departureId:horizonDays`.
- Hashes: `recordHash` SHA-256 por registro y `datasetHash` SHA-256 del conjunto ordenado; `generatedAt` se excluye del hash.
- CLI: `--output`, `--departure-id`, `--generated-at` y `--help`.
- Sin escritura en MongoDB.

## Resultado de la generación

Comando ejecutado dos veces con el mismo `--generated-at`:

```powershell
npm run dataset:predictive -- --generated-at 2026-11-23T00:00:00.000Z --output <temporal>
```

| Indicador | Valor |
|---|---:|
| Salidas candidatas | 425 |
| Salidas incluidas | 400 |
| Descartes por origen no simulado | 7 |
| Descartes por resultado no disponible | 18 |
| Descartes por fechas, capacidad, paquete o corte | 0 |
| Filas | 1200 |
| Claves únicas | 1200 |
| Duplicados | 0 |
| Salidas con tres horizontes | 400 |
| Salidas repartidas entre particiones | 0 |

### Por horizonte

| Horizonte | Incluidas | Turistas etiquetados | Filas sin reservas previas |
|---:|---:|---:|---:|
| 30 días | 400 | 2746 | 69 |
| 14 días | 400 | 2746 | 40 |
| 7 días | 400 | 2746 | 38 |

Los descartes por horizonte coinciden con el total: 7 `non-simulated-origin` y 18 `outcome-unavailable`.

### Particiones

| Partición | Salidas | Filas | Primera salida | Última salida | Turistas etiquetados |
|---|---:|---:|---|---|---:|
| `train` | 280 | 840 | 2024-01-01 | 2025-12-29 | 5883 |
| `validation` | 60 | 180 | 2026-01-05 | 2026-06-07 | 1173 |
| `test` | 60 | 180 | 2026-06-09 | 2026-11-09 | 1182 |

## Reproducibilidad e idempotencia

- `datasetHash`: `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`.
- SHA-256 del archivo en ambas ejecuciones: `7377F3669D1DA8CE518B08F235F1B73138F955808759F481F25949BFC6CB8EB1`.
- Las dos ejecuciones produjeron archivos idénticos.
- El reordenamiento de entradas no altera el resultado; la prueba automatizada compara registros y hash con entradas invertidas.
- La generación no escribió en MongoDB.

## Caso manual

Salida `00a2a24fc03d993c853754d6`, inicio 2026-09-07, fin 2026-09-07, capacidad 12, paquete `c3ae29764c39bc8780694ca8`.

| Elemento | Valor |
|---|---|
| Corte de 30 días | `2026-08-08T00:00:00.000Z` |
| Reserva previa | `completed`, 2026-07-30, 2 turistas |
| Reserva posterior | `completed`, 2026-08-27, 4 turistas |
| Etiqueta final | 6 turistas |
| Turistas en features | 2 |
| Reservas en features | 1 |
| Tamaño medio de grupo | 2 |
| Antigüedad de venta | 9 días |
| Ritmo 7 días | 0 reservas, 0 turistas |
| Ritmo 14 días | 1 reserva, 2 turistas |
| Historial del paquete | 45 salidas, ocupación media 0.3983 |
| Partición | `test` |

La reserva posterior al corte no entró en features y sí en la etiqueta final. El resultado coincide con la consulta directa a MongoDB.

## Fuga temporal y calidad

La auditoría inicial detectó una fuga temporal en la ocupación histórica: la primera versión usaba la etiqueta final de salidas históricas, que podía incluir reservas creadas después del corte. Se corrigió almacenando las reservas incluidas por salida histórica y sumando solo las que tienen `createdAt` estrictamente anterior al corte. Se añadió una prueba específica que falla si una reserva posterior al corte altera el historial. El `datasetHash` real no cambió porque en los datos ficticios actuales no había reservas posteriores al corte en salidas históricas; la prueba cubre el caso de forma reproducible.

Comprobaciones ejecutadas:

- Las reservas posteriores al corte no modifican features.
- Las reservas posteriores al corte sí forman parte de la etiqueta final.
- Las reservas canceladas no afectan features ni etiqueta.
- La ocupación histórica usa solo reservas conocidas antes del corte.
- Las ventanas de 7 y 14 días usan límites correctos.
- Una salida sin reservas conserva una fila válida con demanda cero.
- Una salida futura se descarta como `outcome-unavailable`.
- Origen no simulado, fechas inválidas, capacidad inválida y paquete ausente se descartan con causa.
- La partición es cronológica y conserva los tres horizontes de una salida.
- Las claves son únicas y el hash es estable ante reordenamiento.
- Dos construcciones con el mismo `generatedAt` producen el mismo resultado.
- El registro no contiene claves ni valores de PII.

## Privacidad

- El escaneo de claves prohibidas no encontró `email`, `phone`, `ci`, `firstName`, `lastName`, `address`, `password`, `touristsIds`, `sellerId`, `notes`, `paymentProofImage` ni `bookingCode`.
- No se encontraron correos ni teléfonos embebidos en el dataset serializado.
- El cargador solo consulta `Date_Ranges`, `Bookings` y `Tour_Packages`; no consulta `Tourists` ni `Payments`.
- El JSON de evidencia no contiene tokens, cadenas de conexión, credenciales ni PII.
- El CLI no escribe en MongoDB.

## Pruebas automatizadas y builds

- Suite específica: `tests/analytics/analyticsPredictiveDataset.test.ts`, 11/11 pruebas aprobadas.
- Suite backend completa: 15 suites, 107/107 pruebas aprobadas.
- Regresión frontend: 7 archivos, 22/22 pruebas aprobadas.
- Build backend: `npm run build` aprobado.
- Build frontend: aprobado; solo se informó la advertencia preexistente de tamaño de chunk, no un fallo.

## Comandos reproducibles

```powershell
cd C:\Users\remrodri\Github\tourOperatorExpress
npm run build
npm test -- --runInBand tests/analytics/analyticsPredictiveDataset.test.ts
npm test -- --runInBand
npm run dataset:predictive -- --generated-at 2026-11-23T00:00:00.000Z --output <temporal>
npm run dataset:predictive -- --generated-at 2026-11-23T00:00:00.000Z --output <temporal>

cd C:\Users\remrodri\Github\tourOperatorReactMui
npm run build
npm test -- --run
```

## Limitaciones

- Los datos son ficticios; no existe validación empresarial.
- No se entrenaron modelos ni se calcularon métricas de error; eso corresponde a T-813.
- No se expuso predicción por API ni frontend; eso corresponde a T-814 a T-817.
- Los eventos externos no se incluyeron porque no existe una fuente reproducible disponible al corte.
- La generación carga las colecciones analíticas en memoria; el volumen ficticio actual lo permite, pero no se declara un SLA ni un rendimiento empresarial.
- T-812 queda `PROBADA` técnicamente, no `VALIDADA` a nivel empresarial.
- No hubo commit ni push.

## Evidencia y auditoría

- Evidencia JSON: `evidence/spec-008-t812-dataset-summary.json`.
- Plan: `audits/spec-008-t812-plan-2026-11-23.md`.
- Auditoría inicial: `audits/spec-008-t812-initial-audit-2026-11-23.md`.
- Auditoría final: `audits/spec-008-t812-final-audit-2026-11-23.md`.
- Contrato técnico: `docs/analytics-api-contract.md`.
