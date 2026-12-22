# Evidencia de T-813 — Líneas base y modelos predictivos

- Fecha: 2026-11-23.
- Estado: `IMPLEMENTADA` y `PROBADA` técnicamente; no `VALIDADA` empresarialmente.
- Datos: ficticios y simulados; no representan observaciones de una empresa real.
- Dataset: `t812-v1`, 1200 filas, 400 salidas y `datasetHash` `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`.
- Evaluación: `t813-v1`, `runHash` `84328dfb399b39e8f9a1abef5c97aafa625fca4af977d838c19a675d6280aa5d`.

## Método ejecutado

Cada horizonte usó 280 registros de entrenamiento, 60 de validación y 60 de prueba. Se compararon turistas acumulados, acumulado con demanda histórica restante, regresión ridge (`lambda` 0.1, 1 y 10) y árbol de regresión (profundidad 2, 3 y 4; mínimo 12 registros por hoja).

La configuración se seleccionó con validación. Después se reentrenó con entrenamiento más validación y se evaluó una sola vez en prueba. La recomendación también se decide con validación; cambiar únicamente las etiquetas de prueba no cambia modelo, configuración, predictor recomendado ni razón.

## Resultados de prueba

| Horizonte | Línea base acumulada MAE | Base histórica MAE | Candidato evaluado | MAE candidato | Recomendación |
|---:|---:|---:|---|---:|---|
| 30 días | 2.6167 | 2.3667 | Árbol, profundidad 4 | 2.1167 | Árbol de regresión |
| 14 días | 1.3833 | 1.9500 | Árbol, profundidad 3 | 1.4000 | Acumulado al corte |
| 7 días | 0.6500 | 1.6167 | Ridge, `lambda=1` | 0.8000 | Acumulado al corte |

A 30 días el árbol redujo el MAE 19.11 % frente al acumulado y 10.56 % frente a la base histórica. A 14 y 7 días los candidatos no mejoraron de forma estable al acumulado; por ello se conserva la línea base. Este resultado negativo parcial se considera evidencia válida y evita presentar complejidad sin beneficio.

### Métricas secundarias del predictor recomendado

| Horizonte | Predictor | RMSE | WAPE |
|---:|---|---:|---:|
| 30 días | Árbol de regresión | 2.7417 | 0.3223 |
| 14 días | Acumulado al corte | 2.3130 | 0.2107 |
| 7 días | Acumulado al corte | 1.5969 | 0.0990 |

## Reproducibilidad y privacidad

- Dos ejecuciones con `generatedAt` fijo produjeron archivos idénticos.
- SHA-256 del archivo: `73D3759A59E34BAF5E0A5EB3C127D4CC4823AFBB0617EF2A5D002A7991AD72D1`.
- El artefacto no contiene claves de correo, teléfono, contraseña o token.
- La ejecución solo leyó MongoDB y no modificó el frontend ni los contratos HTTP.
- El artefacto reproducible está en `evidence/spec-008-t813-model-evaluation.json`.

## Pruebas

- Específicas T-813: 9/9.
- Backend completo: 16 suites, 115/115.
- Build backend: aprobado.
- Frontend sin cambios: build aprobado y 22/22 pruebas de regresión.
- La advertencia preexistente de tamaño del bundle frontend no bloquea T-813.

## Límites

- No existe validación con datos empresariales reales.
- Las métricas no demuestran impacto comercial u operativo.
- Los candidatos son deliberadamente simples e interpretables.
- No se entrenó deep learning ni se incorporaron eventos externos.
- No se expusieron predicciones por API o interfaz; corresponde a T-814 a T-817.
- No se inició T-814 y no hubo commit ni push durante la tarea.

