# Diseño de interfaces del módulo analítico

## Estado

`ESPECIFICADO` — 2026-11-12. Prototipos visuales pendientes.

## Navegación

Se incorpora `Planificación analítica` al menú autorizado. Contiene:

1. **Resumen:** KPIs y alertas del periodo.
2. **Tendencias:** turistas, reservas, ingresos y ocupación en el tiempo.
3. **Salidas:** tabla comparativa con filtros.
4. **Detalle de salida:** curva, capacidad, confirmados, esperados y contexto.
5. **Calidad/modelo:** disponibilidad de datos y métricas históricas para administradores.

## Filtros comunes

Periodo de salida, paquete, destino, tipo y estado. Los filtros activos permanecen visibles, pueden limpiarse y deben reflejarse en la respuesta de API.

## Vista de salidas

Columnas mínimas: fecha, paquete/destino, estado, capacidad, turistas confirmados, ocupación confirmada, turistas esperados, ocupación esperada, horizonte y alerta. Orden predeterminado por proximidad de salida.

## Detalle

- identidad y fechas;
- capacidad y cupos;
- curva acumulada de turistas;
- ritmo reciente y anticipación;
- predicción junto con línea base y rango;
- variables/contexto permitidos;
- fecha de cálculo, versión y origen del dato;
- acciones sugeridas como texto orientativo, nunca ejecución automática.

## Estados obligatorios

- carga con estructura estable;
- sin resultados para filtros;
- salida sin reservas;
- capacidad inválida;
- historia insuficiente para predecir;
- modelo vencido;
- error recuperable con reintento;
- datos simulados identificados mediante etiqueta persistente.

## Principios

Diferenciar confirmado y esperado por color, texto e icono; no depender solo del color. Mostrar unidades, denominadores y tooltips de fórmula. Mantener tablas para valores exactos y gráficos para patrones. Diseñar para escritorio y adaptación razonable a pantallas menores sin ocultar advertencias.

## Wireframe — planificación de salidas

```text
┌────────────────────────────────────────────────────────────────────────────┐
│ Planificación analítica                         [SIMULADO] [Actualizado...] │
│ Periodo [____] Destino [Todos] Paquete [Todos] Estado [Abiertas] [Limpiar]│
├──────────────┬──────────────┬──────────────┬───────────────────────────────┤
│ Turistas 146 │ Ocup. 68 %   │ Ingreso ...  │ Salidas con alerta: 3         │
├──────────────────────────────────────┬─────────────────────────────────────┤
│ Tendencia de turistas / reservas     │ Ocupación por salida               │
│ [gráfico con ejes y leyenda]         │ [comparación confirmado/esperado]  │
├────────────────────────────────────────────────────────────────────────────┤
│ Fecha │ Paquete │ Cap. │ Confirm. │ Esperados │ Ocup. esp. │ Alerta │ ...│
│ ...                                                                        │
└────────────────────────────────────────────────────────────────────────────┘
```

## Wireframe — detalle de salida

```text
┌────────────────────────────────────────────────────────────────────────────┐
│ ← Salidas   Uyuni 3D/2N — 18/12/2026   ABIERTA       [SIMULADO]           │
├─────────────┬─────────────┬──────────────┬─────────────────────────────────┤
│ Capacidad 30│ Confirm. 18 │ Esperados 25│ Rango 21–29 · corte 14 días     │
├──────────────────────────────────────┬─────────────────────────────────────┤
│ Curva acumulada                     │ Contexto de predicción              │
│ [real hasta corte + rango esperado] │ Base: 23 · modelo v... · generado..│
├──────────────────────────────────────┴─────────────────────────────────────┤
│ Ritmo 7d: ... │ Anticipación: ... │ Cupos confirmados: 12 │ Brecha esp.:5│
├────────────────────────────────────────────────────────────────────────────┤
│ Orientación: revisar promoción/capacidad. Decisión final a cargo del usuario│
└────────────────────────────────────────────────────────────────────────────┘
```

## Wireframe — predicción no disponible

```text
┌───────────────────────────────────────────────────────────────┐
│ Predicción no disponible                                      │
│ No existe historia suficiente para el corte de 30 días.       │
│ Se muestran 6 turistas confirmados y la curva observada.      │
│ [Cambiar horizonte] [Ver calidad de datos]                    │
└───────────────────────────────────────────────────────────────┘
```

