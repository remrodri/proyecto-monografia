# Auditoría final — Piloto OpenAlex v1–v6

## Datos de control

- Fecha: 2026-11-10.
- Modalidad: segunda revisión de solo lectura después de las correcciones.
- Auditoría inicial: `audits/openalex-pilot-audit-2026-11-10.md`.

## Cierre de hallazgos

| Hallazgo inicial | Evidencia de corrección | Estado |
|---|---|---|
| IMP-001 — B1 demasiado general | Versión v5 restringida a BI turística/hospitalaria o apoyo a planificación turística; 175 resultados | Cerrado |
| IMP-002 — B5 mezclaba gestión general | Versiones v3 y v4 retiraron `booking` general y exigieron pronóstico, analítica o apoyo a decisiones; 121 resultados sujetos a cribado | Cerrado |
| IMP-003 — B7 mezclaba idioma y tema | v3 fijó `language:pt`; v4 retiró análisis de datos general y conservó BI o previsión turística; 4 resultados | Cerrado |

## Verificación cuantitativa

- 22 ejecuciones registradas.
- 517 filas recuperadas a lo largo de las iteraciones.
- Versiones seleccionadas: B1 v5, B2 v6, B3 v2, B4 v2, B5 v4, B6 v3 y B7 v4.
- Suma bruta esperada para recuperación definitiva: 743 registros antes de deduplicación.
- La suma no se presenta como corpus final ni como cantidad de estudios pertinentes.

## Puertas finales

- [x] Cada familia tiene consulta, alcance, filtro y versión elegida.
- [x] Las correcciones conservan las ejecuciones anteriores para comparación.
- [x] B1–B7 se ejecutarán sobre título y resumen.
- [x] B6 y B7 tienen filtros de idioma explícitos.
- [x] B2 evita un recorte arbitrario por posición mediante frases específicas.
- [x] B5 conserva sensibilidad, pero exige cribado por pertinencia operacional.
- [x] OpenAlex, Crossref y fuentes regionales tienen funciones diferenciadas.
- [x] Ningún resultado piloto fue incorporado automáticamente al corpus definitivo.
- [x] La clave no está almacenada en los entregables del proyecto.
- [x] No quedan hallazgos críticos ni importantes abiertos.

## Dictamen

`AUDITORÍA FINAL APROBADA`.

OpenAlex queda aprobado como fuente principal de descubrimiento con las versiones seleccionadas. El siguiente ciclo deberá recuperar los 743 registros brutos, deduplicarlos, ejecutar las búsquedas regionales y realizar el cribado. La clave utilizada debe rotarse antes de futuros ciclos porque fue compartida en la conversación.

