# Auditoría inicial de T-812

- Fecha: 2026-11-23
- Modo: solo lectura sobre implementación, pruebas, evidencia y documentación.
- Alcance: dataset temporal `t812-v1`, predictores, etiqueta, fuga temporal, partición, claves, hashes, descartes, PII, CLI y regresión.
- Dictamen: **APROBADO CON CORRECCIONES**. Se detectó un hallazgo importante de fuga temporal y un hallazgo menor de documentación; ambos fueron corregidos. No quedan hallazgos críticos.

## Verificaciones realizadas

- El dataset tiene una fila por `departureId × cutoffDate` para 30, 14 y 7 días.
- Las claves `departureId:horizonDays` son únicas y deterministas.
- La etiqueta final incluye reservas no canceladas posteriores al corte.
- Los predictores usan solo reservas no canceladas con `createdAt` estrictamente anterior al corte.
- Las reservas canceladas no afectan features ni etiqueta.
- Las ventanas de 7 y 14 días usan límites correctos y tasas por día.
- Una salida sin reservas conserva una fila válida con demanda cero.
- Los descartes se cuentan por horizonte y por salida.
- La partición es cronológica, agrupa por fecha de inicio y conserva los tres horizontes de una salida.
- Dos generaciones con el mismo `--generated-at` producen archivos idénticos.
- El dataset no contiene claves ni valores de PII.
- El CLI exige `tourOperatorAPIDB`, solo lee y no escribe en MongoDB.
- La suite específica, la suite backend completa, la regresión frontend y los builds pasan.

## Hallazgos

### I-01 - Importante: fuga temporal en la ocupación histórica

La primera versión calculaba la ocupación final promedio de salidas históricas con la etiqueta final completa. Esa etiqueta incluye todas las reservas no canceladas, incluso las creadas después del corte. Por tanto, una reserva posterior al corte de una salida ya finalizada podía alterar un feature de una fila anterior, lo que constituye fuga temporal.

Corrección aplicada: cada salida histórica conserva sus reservas incluidas y la ocupación se calcula sumando solo las reservas con `createdAt` estrictamente anterior al corte. Se añadió una prueba que verifica que una reserva posterior al corte no altera el historial de la fila de 30 días y sí se incorpora cuando el corte posterior la conoce. La suite específica pasó 11/11 y la suite backend 107/107.

### I-02 - Menor: el contrato técnico no describía el dataset

`docs/analytics-api-contract.md` cubría la API descriptiva de T-808 a T-810, pero no el dataset de T-812. Esto dificultaba distinguir el contrato HTTP del artefacto de datos usado por T-813.

Corrección aplicada: se añadió la sección del dataset predictivo T-812 con grano, horizontes, origen, descartes, predictores, etiqueta, partición, claves, hashes, resumen, CLI y límites de privacidad.

## Observaciones aceptadas

### O-01 - Generación en memoria

La generación carga las colecciones analíticas en memoria para construir el dataset. El volumen ficticio actual es pequeño y la tarea es una generación offline, no un endpoint. No se declara un SLA ni un rendimiento empresarial; una versión de mayor escala podría evaluar streaming o agregados materializados en una tarea posterior.

### O-02 - Sin eventos externos

No se incluyeron eventos externos porque no existe una fuente reproducible disponible al corte. La limitación se declara en las advertencias del dataset y en la evidencia.

### O-03 - Datos ficticios

El dataset se construye sobre registros simulados y no representa observaciones reales de una empresa. No se declara validación empresarial.

## Evidencia de la auditoría

- Suite específica: 11/11.
- Suite backend: 15 suites, 107/107.
- Regresión frontend: 22/22.
- Builds backend y frontend: aprobados.
- Generación doble: archivos idénticos; `datasetHash` `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`.
- Caso manual: `00a2a24fc03d993c853754d6`.
- Evidencia documental: `evidence/spec-008-t812-dataset-evidence.md`.
- Evidencia JSON: `evidence/spec-008-t812-dataset-summary.json`.

## Conclusión

No hay hallazgos críticos. El hallazgo importante y el menor fueron corregidos. Procede la auditoría final.
