# Plan de cribado — 26 candidatos OpenAlex de baja evidencia

## Estado

`PLANIFICADO` — 2026-11-12. Subfase 2A de T-205.

## Alcance

Revisar individualmente los 26 registros clasificados automáticamente como `low-evidence-candidate` y reemplazar esa categoría organizativa por una decisión académica documentada. La revisión utilizará título, resumen disponible, metadatos, rutas del protocolo y criterios de inclusión/exclusión.

## Método

1. Confirmar identidad, año, tipo e idioma desde la tabla OpenAlex preservada.
2. Leer título y resumen cuando esté disponible.
3. Evaluar dominio turístico y correspondencia con BI, indicadores, demanda, reservas, capacidad, ocupación, pronóstico o apoyo a decisiones.
4. Registrar `include-mapping`, `exclude` o `full-text-review`.
5. Usar un motivo controlado para cada exclusión y una explicación específica para todas las decisiones.

## Reglas

- La categoría automática original no determina el resultado.
- Un registro puede ingresar al corpus de mapeo sin ingresar al corpus de síntesis.
- La ausencia de resumen exige prudencia, pero no exclusión automática cuando el título corresponde directamente al alcance.
- Artículos de educación, editoriales, noticias, comercio electrónico no turístico o turismo incidental se excluirán con motivo explícito.
- Los estudios de aeropuertos, hoteles o destinos se admitirán únicamente cuando el método o las variables sean transferibles a la planificación turística.

## Criterios de aceptación

- Los 26 registros tienen una decisión y razón no vacías.
- Toda exclusión usa uno de los motivos controlados del plan general.
- Los falsos negativos del clasificador automático quedan identificados.
- No se presenta ninguna inclusión de mapeo como lectura completa o selección para la bibliografía final.
- El lote supera auditoría inicial, corrección y auditoría final.

## Archivos previstos

- `evidence/literature-searches/2026-11-10/screening/human/low-evidence-human-screening.csv`.
- Informe y manifiesto del lote.
- Auditorías inicial y final en `audits/`.
