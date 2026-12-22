# Evidencia T-1204 — Planes económicos ficticios

## Resultado

Se generaron y almacenaron planes económicos ficticios para las 418 salidas con procedencia simulada. No se modificaron salidas manuales o legadas ni documentos de reservas, turistas, pagos o paquetes.

## Reproducibilidad

- Versión: `t1204-v1`.
- Semilla: `tour-operator-economic-2026`.
- Salidas simuladas: 418.
- Elegibles: 418.
- Omitidas por datos inválidos: 0.
- Huella generada y persistida: `8ee500df0e6b6ca06eef7b8b6f300d763d0c5189a1959764a24021e1259a2204`.

Dos dry-runs previos produjeron el mismo conteo y huella. La primera aplicación modificó 418 documentos; la segunda encontró 418 planes existentes y realizó cero modificaciones.

## Seguridad

- El comando es `dry-run` por defecto.
- `--apply` exige `--backup-path`.
- El respaldo previo quedó en `.local-backups/t1204/economic-plans-before-2026-11-24T02-05-15-750Z.json`, ruta ignorada por Git.
- Solo se consultan y actualizan documentos con `dataOrigin: simulated`.
- Un filtro adicional impide sobrescribir un `economicPlan` existente.

## Coherencia

Los planes usan moneda BOB, costos determinados por paquete, duración, capacidad y semilla. Las fechas cumplen `planningStartedAt < decisionDeadline < startDate`; la fecha límite se ubica 3, 7 o 14 días antes según duración. Los 418 planes persistidos tienen margen positivo, mínimo final no superior a capacidad, procedencia simulada y contrato `t1202-v1`.

## Verificación

- Planes almacenados: 418.
- Planes inválidos: 0.
- Pruebas específicas: 6/6.
- Build backend: aprobado.
- Regresión backend: 20 suites, 145/145 pruebas.
- Auditoría final: aprobada sin hallazgos críticos ni importantes.

Los importes y fechas son ficticios y sirven exclusivamente para demostración técnica y académica; no constituyen costos reales ni validación empresarial.
