# Preparación del cribado bibliográfico

## Estado

`AUDITORÍA FINAL APROBADA` el 2026-11-10 para la preparación automática. Las decisiones académicas y la revisión humana permanecen pendientes.

## Flujo ejecutado

1. Entrada: 735 candidatos después de deduplicación secundaria.
2. Priorización inicial por título y metadatos.
3. Recuperación de resúmenes OpenAlex en 15 lotes.
4. Reconstrucción de 606 resúmenes; 129 registros no disponían de resumen.
5. Clasificación reproducible por rutas temáticas.

## Resultado organizativo

| Categoría | Registros | Significado |
|---|---:|---|
| `mapping-candidate` | 553 | Conecta dominio turístico y al menos una ruta analítica; candidato para cribado humano, no inclusión definitiva |
| `manual-review` | 156 | Coincidencia parcial, resumen ausente o conflicto de duplicado |
| `low-evidence-candidate` | 26 | No muestra conexión suficiente con las rutas centrales; requiere confirmación antes de excluir |

## Rutas consideradas

- Inteligencia de negocios y apoyo a decisiones turísticas.
- Dashboard y visualización turística.
- Predicción de demanda turística.
- Curvas y dinámica de reservas.
- Ocupación, capacidad y planificación operativa.
- Indicadores de desempeño turístico.
- Analítica para operadores o salidas.

## Regla de interpretación

La clasificación automática únicamente ordena el trabajo. Ningún registro está incluido o excluido de forma definitiva. Los campos `human_review_status` y `final_screening_decision` permanecen pendientes hasta la revisión humana documentada.

## Archivos

- `title-triage.csv`: priorización inicial de 735 títulos.
- `abstracts/title-abstract-source.csv`: datos enriquecidos con resúmenes.
- `title-abstract-provisional-screening.csv`: rutas y categorías organizativas.
- `title-abstract-screening-summary.csv`: conteos por categoría.
- `abstracts/abstract-batch-001.json` a `abstract-batch-015.json`: evidencia API.

