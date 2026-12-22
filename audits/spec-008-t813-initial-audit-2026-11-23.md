# Auditoría inicial de T-813

- Fecha: 2026-11-23.
- Modo: solo lectura sobre implementación, pruebas, artefactos y alcance.
- Dictamen inicial: **REQUIERE CORRECCIONES**.

## Evidencia revisada

- Implementación de líneas base, ridge, árbol de regresión, métricas, CLI y pruebas.
- Build backend aprobado y 8/8 pruebas específicas aprobadas.
- Regresión backend aprobada: 16 suites, 115/115 pruebas.
- Build frontend aprobado y regresión 22/22 aprobada; frontend sin cambios funcionales.
- Dos ejecuciones reales idénticas: SHA-256 de archivo `73D3759A59E34BAF5E0A5EB3C127D4CC4823AFBB0617EF2A5D002A7991AD72D1` y `runHash` `84328dfb399b39e8f9a1abef5c97aafa625fca4af977d838c19a675d6280aa5d`.
- Artefacto sin claves `email`, `phone`, `password` o `token`.

## Hallazgos

### I-01 — IMPORTANTE — La recomendación consulta la partición de prueba

La búsqueda de hiperparámetros usa correctamente `train → validation`, pero `recommendation` decide entre el candidato y las líneas base a partir del MAE de `test`. Eso convierte la prueba en parte de la decisión y debilita su independencia metodológica.

**Corrección requerida:** elegir la recomendación únicamente con métricas de validación. La partición de prueba debe usarse una sola vez para informar el desempeño del predictor ya recomendado. Añadir una prueba que demuestre que modificar las etiquetas de `test` no cambia predictor, razón ni configuración recomendados.

### I-02 — IMPORTANTE — Contrato y evidencia de T-813 pendientes

`docs/analytics-api-contract.md` termina en T-812 y todavía no describe versión, candidatos, configuración, protocolo, métricas, regla de recomendación ni límites de T-813. Tampoco existe evidencia versionada del resultado real.

**Corrección requerida:** ampliar el contrato y crear evidencia MD/JSON reproducible, identificando expresamente datos simulados y ausencia de validación empresarial.

### M-01 — MENOR — Falta una aserción explícita de recomendación conservadora

Las pruebas verifican modelos, métricas y aislamiento de selección, pero no exigen que una línea base permanezca recomendada cuando el candidato no la supera.

**Corrección requerida:** cubrir la regla conservadora y su invariancia ante cambios exclusivos de `test`.

## Observaciones aceptadas

- Los algoritmos son deterministas y de complejidad controlada; no se añadió dependencia externa.
- El artefacto contiene identificadores técnicos de categorías, no datos personales.
- La salida de 30 días favorece al árbol; 14 y 7 días favorecen la línea base acumulada. Este resultado debe conservarse, no maquillarse.
- T-814, API predictiva, frontend y validación empresarial permanecen fuera de alcance.

