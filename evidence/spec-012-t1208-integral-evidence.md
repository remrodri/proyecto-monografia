# Evidencia integral — SPEC 012 / T-1208

Fecha: 2026-11-24  
Alcance: escenarios, integración, seguridad, regresión y builds de viabilidad económica y recomendaciones.

## Escenarios verificados

| Escenario | Resultado esperado comprobado |
|---|---|
| Plan económico ausente | `economic-data-missing`; no inventa mínimo ni resultado |
| Precio igual al costo variable | `non-positive-contribution`; no publica mínimo engañoso |
| Mínimo mayor que capacidad | `capacity-insufficient`; conserva el mínimo calculado |
| Confirmados bajo el mínimo | `below-break-even`; publica faltantes y resultado confirmado |
| Estimación alcanza el mínimo | `expected-viable`; diferencia confirmado y estimado |
| Confirmados alcanzan el mínimo | `break-even-reached`; prevalece sobre la urgencia temporal |
| Más de la mitad del tiempo disponible | `monitor` |
| Entre una cuarta parte y la mitad | `commercial-action` |
| Una cuarta parte o menos | `priority-action` |
| Fecha límite alcanzada | `decision-required` con `automaticDecision: false` |
| Predicción no utilizable | No sustituye la estimación por cero ni publica resultado estimado |

## Integración HTTP añadida

Se incorporó `tests/analytics/analyticsEconomicsApi.test.ts` para comprobar la frontera Express completa:

- `401` sin autenticación;
- `403` para guía de turismo;
- acceso para administrador y operador de ventas;
- `400` para identificador u horizonte inválidos;
- `404` para salida inexistente;
- contrato `1.5.0` / `t1206-v1`;
- fórmulas del ejemplo de control: costos fijos 2800, costo variable 150, margen 350 y mínimo 8;
- ausencia de PII y `automaticDecision: false` dentro de la recomendación.

## Resultados de pruebas y builds

| Verificación | Resultado |
|---|---|
| Backend económico antes de corrección | 18/18 aprobadas al ejecutarse con MongoDB temporal disponible |
| Frontend analítico dirigido | 6 archivos, 37/37 aprobadas |
| Backend económico después de corrección | 4 suites, 22/22 aprobadas |
| Regresión backend final | 24 suites, 167/167 aprobadas |
| Build backend | Aprobado (`tsc`) |
| Regresión frontend final | 15 archivos, 74/74 aprobadas |
| Build frontend | Aprobado (`tsc -b && vite build`) |

## Incidencias transparentes

1. La primera ejecución backend dentro del entorno restringido no inició MongoDB Memory Server y falló en los hooks antes de ejecutar la lógica. La misma selección, ejecutada con el permiso necesario, aprobó 18/18.
2. La primera versión de la nueva prueba HTTP usó por error `t1204-v1` como versión persistida del plan; el esquema la rechazó correctamente. Se cambió el fixture a `t1202-v1`.
3. Una aserción intentó comprobar ausencia mediante una propiedad con valor `undefined`; Jest la interpretó como propiedad requerida. Se sustituyó por `not.toHaveProperty`, que comprueba explícitamente la ausencia.
4. El build frontend conserva la advertencia preexistente por tamaño del bloque principal; no bloquea la compilación y queda como deuda técnica ajena al alcance económico.

## Comprobación visual

El autor confirmó previamente que revisó la aplicación levantada y que la presentación es correcta. Por solicitud expresa, no se repitió la navegación. Esta confirmación complementa la evidencia técnica, pero no se presenta como validación empresarial ni estudio formal con participantes.

## Límites

- Los importes y escenarios son ficticios y no están validados por una operadora real.
- El resultado es una contribución planificada simplificada, no contabilidad ni utilidad definitiva.
- No se ejecutan promociones, cambios de precio, reprogramaciones o cancelaciones automáticas.
- T-1208 solo añadió una prueba de integración; no modificó código funcional ni datos persistidos de demostración.
