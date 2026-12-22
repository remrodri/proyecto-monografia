# Evidencia T-1205 — Viabilidad económica analítica

## Resultado

Se añadió un endpoint económico por salida sin modificar los contratos descriptivos y predictivos existentes. La respuesta diferencia evidencia confirmada y estimación vigente.

## Contrato

- Ruta: `GET /api/v1/analytics/departures/:id/economics`.
- Horizonte: 7, 14 o 30 días; valor inicial 14.
- Versión: `1.4.0`.
- Release: `t1205-v1`.
- Roles: administrador y operador de ventas.

## Salida

Incluye demanda confirmada, demanda final estimada cuando procede, costos fijos, costo variable, margen unitario, mínimo económico, mínimo operativo, mínimo final, turistas faltantes y resultados planificados confirmado y estimado.

Estados: información económica ausente, margen no positivo, capacidad insuficiente, debajo del punto de equilibrio, viabilidad esperada y punto de equilibrio alcanzado.

## Controles

- Una predicción distinta de `available` no se sustituye por cero.
- La estimación final nunca se reduce por debajo de la demanda ya confirmada.
- Margen no positivo no publica mínimo numérico.
- Capacidad insuficiente conserva el mínimo sin truncarlo.
- No se calcula urgencia ni se ejecutan decisiones automáticas.
- No se expone PII.

## Verificación

- Caso de control con 6 confirmados: mínimo 8, faltan 2 y resultado Bs -700.
- Con estimación 9: estado `expected-viable` y resultado estimado Bs 350.
- Pruebas específicas: 9/9.
- Regresión backend: 22 suites, 154/154 pruebas.
- Build backend: aprobado.
- Auditoría final: aprobada sin hallazgos críticos ni importantes.

Los cálculos usan datos ficticios y no constituyen contabilidad, rentabilidad real ni validación empresarial.
