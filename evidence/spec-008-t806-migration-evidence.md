# Evidencia de T-806 — migración idempotente de salidas

Fecha: 2026-11-13  
Base: `tourOperatorAPIDB` local en Docker  
Naturaleza de los datos: ficticios

## Contrato ejecutado

La migración deriva `startDate` y `endDate` desde `dates` con el normalizador de T-805, asigna capacidad desde un mapa explícito por `dateRangeId` y marca `dataOrigin: legacy`. La capacidad de 20 turistas por salida es una decisión ficticia de configuración para el prototipo; no fue inferida de reservas ni representa capacidad real de una empresa.

El comando opera como `dry-run` por defecto. `--apply` exige un respaldo con menos de 24 horas que contenga `tourOperatorAPIDB/Date_Ranges.bson`. Se detiene ante conteo distinto de seis, ID configurado ausente, fecha inválida, capacidad no positiva o campos normalizados conflictivos.

## Respaldo

- Herramienta: `mongodump` desde el contenedor local `mongodb`.
- Ubicación local: `tourOperatorExpress/.local-backups/t806-20261113/`.
- Colección crítica: `tourOperatorAPIDB/Date_Ranges.bson`, 1114 bytes, 6 documentos reportados por `mongodump`.
- El directorio `.local-backups/` está excluido mediante `.gitignore` porque el respaldo contiene otras colecciones con datos ficticios pero identificables.

## Resultados reproducidos

| Etapa | Total | Normalizados | Pendientes | Inválidos | Código |
|---|---:|---:|---:|---:|---:|
| Estado inicial | 6 | 0 | 6 | 0 | — |
| Primer dry-run | 6 | 0 | 6 | 0 | 0 |
| Aplicación | 6 | 6 | 0 | 0 | 0 |
| Segunda aplicación | 6 | 6 | 0 | 0 | 0 |

La segunda aplicación produjo `updateIds: []` y registró los seis IDs como `unchangedIds`, demostrando idempotencia sobre la base local respaldada.

## Integridad observada

- 6 de 6 documentos poseen fechas BSON, capacidad positiva y `dataOrigin: legacy`.
- 0 documentos tienen campos normalizados ausentes.
- Se conservaron `_id`, `dates`, `createdAt` y `updatedAt` para los seis documentos.
- No se modificaron reservas, pagos, turistas, paquetes ni otras colecciones.

## Verificación técnica

- `npm run build`: código 0.
- `npm test -- --runInBand`: 5 suites y 17 pruebas aprobadas.
- La suite nueva cubre planificación, capacidad ausente, fecha inválida, conflicto, ID configurado ausente e idempotencia.

No se realizó commit, push, despliegue ni trabajo de T-807.
