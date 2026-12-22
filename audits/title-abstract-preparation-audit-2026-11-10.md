# Auditoría inicial — Preparación del cribado por título y resumen

## Alcance

- Clasificación inicial de 735 títulos.
- Recuperación de resúmenes en 15 lotes.
- Fuente enriquecida con 606 resúmenes y 129 ausencias.
- Clasificación temática provisional.

## Incidente corregido durante el Build

La primera lectura automática informó incorrectamente cero resúmenes porque el JSON contenía términos que diferían solo por mayúsculas/minúsculas y PowerShell evitó convertirlos como objeto ordinario. Las respuestas API sí contenían registros.

Se corrigió el lector para utilizar tablas sensibles al caso y se repitió la generación desde las respuestas de OpenAlex. Resultado comprobado: 606 resúmenes recuperados y 129 registros sin resumen.

## Hallazgo importante

### IMP-001 — “Inclusión provisional” puede interpretarse como decisión académica

La regla automática clasificó 553 registros con una ruta temática, 156 para revisión manual y 26 sin conexión suficiente. La etiqueta `provisional-include` puede confundirse con inclusión definitiva, aunque no hubo revisión humana ni texto completo.

**Corrección requerida:** renombrar la categoría como `mapping-candidate` y la exclusión preliminar como `low-evidence-candidate`. Mantener todas las decisiones finales vacías y dejar explícito que la regla solo organiza el trabajo.

## Controles superados

- [x] Se conservaron los 735 registros.
- [x] No se eliminó ningún candidato por algoritmo.
- [x] Los 4 conflictos de duplicado permanecen en revisión manual.
- [x] Los resúmenes faltantes están identificados.
- [x] Las rutas temáticas son explícitas y reproducibles.
- [x] La evaluación humana y la decisión final permanecen pendientes.

## Dictamen

`AUDITADO — CORRECCIÓN REQUERIDA`.

