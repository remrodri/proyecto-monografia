# Evidencia — SPEC 014

## Resultado

Se añadió regresión logística como segunda línea predictiva. El árbol de regresión y las referencias acumuladas siguen respondiendo cuántos turistas se esperan; la regresión logística responde la probabilidad orientativa de alcanzar el mínimo final.

## Dataset y protocolo

- Dataset: `t812-v1`, hash `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`.
- Etiqueta: turistas finales mayores o iguales al mínimo final económico/operativo.
- Horizontes: 30, 14 y 7 días.
- Partición cronológica: 280 entrenamiento, 60 validación y 60 prueba por horizonte.
- Salidas descartadas por mínimo ausente: 0 en la instantánea actual.
- Regularización seleccionada: lambda 1 en los tres horizontes mediante Brier score de validación.
- Umbral: seleccionado únicamente en validación por exactitud balanceada y congelado antes de prueba.
- Desbalance: las clases de entrenamiento no superaron la razón 1,5; se conservaron pesos unitarios para no distorsionar innecesariamente la probabilidad.

## Resultados de prueba

| Horizonte | Brier | Log-loss | ROC-AUC | Precisión | Sensibilidad | F1 | Umbral |
|---|---:|---:|---:|---:|---:|---:|---:|
| 30 días | 0,166977 | 0,491755 | 0,837714 | 0,843750 | 0,771429 | 0,805970 | 0,65 |
| 14 días | 0,117142 | 0,374165 | 0,915429 | 0,892857 | 0,714286 | 0,793651 | 0,60 |
| 7 días | 0,084868 | 0,301167 | 0,944000 | 0,888889 | 0,914286 | 0,901408 | 0,60 |

Los resultados son técnicos sobre datos ficticios; no representan desempeño empresarial.

## Verificaciones

- Backend dirigido: 14/14 pruebas aprobadas entre API predictiva y clasificador.
- Frontend dirigido: 10/10 pruebas del detalle analítico aprobadas.
- Tipado backend: aprobado sin emisión de archivos.
- Lint dirigido frontend: aprobado sin errores.
- Builds generales: no ejecutadas por el acuerdo de reservarlas para el cierre integral.

## Presentación

La interfaz muestra la probabilidad, el mínimo usado y una lectura favorable o de atención. Explica que proviene de salidas anteriores, no garantiza el resultado y no toma decisiones automáticamente.

