# Arquitectura y contratos analíticos

## Estado

`ESPECIFICADO` — 2026-11-12. Arquitectura TO-BE no implementada.

## Componentes

1. **MongoDB transaccional:** reservas, turistas, paquetes, salidas y pagos.
2. **Normalizador:** fechas, estados y referencias canónicas.
3. **Preparador analítico:** snapshots por salida/corte y agregados.
4. **Servicio descriptivo:** indicadores, series y comparaciones.
5. **Adaptador predictivo:** carga versión del modelo y produce estimación contextualizada.
6. **Registro analítico:** versiones, fecha de cálculo, calidad y errores.
7. **API v1:** contratos estables para frontend.
8. **Frontend de planificación:** filtros, resumen, tendencias, detalle, predicción y estados.

## Flujo

`MongoDB → normalización → reglas de inclusión → agregados/snapshots → indicadores o modelo → API → interfaz`.

El backend centraliza las fórmulas. El frontend presenta respuestas y no vuelve a calcular reglas de negocio con colecciones completas.

## Diagrama de componentes

```mermaid
flowchart LR
    DB[(MongoDB transaccional)] --> N[Normalizador de fechas y estados]
    N --> P[Preparador analítico]
    P --> S[(Snapshots y registro de versiones)]
    P --> D[Servicio descriptivo]
    P --> M[Adaptador predictivo]
    S --> D
    S --> M
    D --> API[API /api/v1/analytics]
    M --> API
    API --> UI[Frontend Planificación analítica]
    UI --> U[Responsable comercial / operativo]
    API -. metadatos, advertencias y errores .-> UI
```

MongoDB sigue siendo la fuente transaccional; los snapshots son derivados reproducibles. El adaptador predictivo no accede directamente a la interfaz y la API constituye el único límite de integración con el frontend.

## Endpoints propuestos

| Método y ruta | Propósito | Salida principal |
|---|---|---|
| `GET /api/v1/analytics/summary` | KPIs filtrados | valores, filtros y actualización |
| `GET /api/v1/analytics/trends` | series temporales | puntos, granularidad y periodo |
| `GET /api/v1/analytics/departures` | tabla de salidas | confirmados, capacidad, ocupación y alertas |
| `GET /api/v1/analytics/departures/:id` | detalle | curva, reservas, indicadores y contexto |
| `GET /api/v1/analytics/departures/:id/prediction` | estimación vigente | predicción, base, horizonte, rango y versión |
| `GET /api/v1/analytics/model/metrics` | desempeño probado | métricas por horizonte y periodo |

## Sobre de respuesta

~~~json
{
  "data": {},
  "meta": {
    "generatedAt": "ISO-8601",
    "filters": {},
    "dataOrigin": "simulated|transactional",
    "definitionVersion": "string"
  },
  "warnings": []
}
~~~

## Errores de dominio

| Código | Condición | Tratamiento de interfaz |
|---|---|---|
| `NO_DATA` | filtros sin observaciones | estado vacío y sugerencia de ajuste |
| `INSUFFICIENT_HISTORY` | no hay soporte para predecir | mostrar confirmados y ocultar estimación |
| `INVALID_CAPACITY` | capacidad ausente o no positiva | bloquear ocupación y pedir corrección |
| `STALE_MODEL` | modelo o datos fuera de vigencia | advertencia; no presentar como actual |
| `INVALID_FILTER` | combinación inválida | mensaje contextual |
| `ANALYTICS_ERROR` | fallo técnico | reintento y registro, sin cifra parcial engañosa |

## Integración y seguridad

Se reutiliza autenticación actual y se autorizan endpoints según roles existentes. No se exponen documentos, nombres o imágenes en agregados. Se versionan API, definiciones y modelo. Los cálculos pesados pueden preagregarse o almacenarse en snapshots sin alterar el contrato.

