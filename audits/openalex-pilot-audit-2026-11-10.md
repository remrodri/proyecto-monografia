# Auditoría inicial — Piloto OpenAlex v1

## Alcance

- Siete consultas B1–B7 ejecutadas con clave de API no almacenada.
- 175 filas recuperadas y 163 candidatos únicos.
- Respuestas JSON y archivos CSV del piloto v1.
- Comparación cualitativa con el piloto Crossref.

## Resultado general

OpenAlex preservó las consultas booleanas y mejoró sustancialmente la precisión de B3 y B4. Sin embargo, el alcance de búsqueda utilizado —título, resumen, texto completo y palabras clave— conserva demasiado ruido en B1, B5 y B7.

## Hallazgos importantes

### IMP-001 — B1 combina demasiados conceptos generales

Los primeros resultados incluyen BI y sistemas de apoyo a decisiones sin aplicación turística directa. La coincidencia en texto completo o palabras clave no garantiza centralidad temática.

**Corrección:** restringir la búsqueda a título y resumen y reducir B1 a BI o sistemas de apoyo a decisiones vinculados explícitamente con turismo o turistas.

### IMP-002 — B5 recupera transformación digital y gestión general de operadores

La familia recupera marketing, competitividad y digitalización sin demanda, ocupación, capacidad o analítica operacional.

**Corrección:** exigir en título o resumen un operador/salida y un término analítico u operacional directamente pertinente.

### IMP-003 — B7 no conserva suficiente especificidad lingüística y temática

Los primeros resultados incluyen documentos en español y análisis cualitativo general, sin BI o pronóstico turístico pertinente.

**Corrección:** separar explícitamente combinaciones portuguesas de BI turística y previsión de demanda turística, limitadas a título y resumen.

## Observaciones no bloqueantes

- B2 mezcla algunos resultados genéricos, pero incluye fuentes potenciales sobre dashboards y marcos BI turísticos.
- B3 presenta alta pertinencia para revisiones y métodos de pronóstico.
- B4 presenta alta pertinencia para anticipación y curvas de reserva, principalmente hoteleras.
- B6 contiene candidatos regionales útiles, aunque requiere cribado.
- La disponibilidad de acceso abierto informada por metadatos debe verificarse antes de afirmar que el texto fue recuperado.

## Seguridad de la clave

- La clave se utilizó únicamente como encabezado de autorización en el proceso.
- No está escrita en scripts, respuestas JSON, CSV ni documentos del proyecto.
- Debe rotarse después de este bloque porque fue compartida en la conversación.

## Dictamen

`AUDITADO — CORRECCIONES REQUERIDAS`.

Se requiere un piloto v2 limitado a título y resumen antes de aprobar OpenAlex como fuente principal de descubrimiento.
