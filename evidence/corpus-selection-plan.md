# Plan de depuración y selección del corpus — T-205

## Estado

`PLANIFICADO` — 2026-11-12.

## Objetivo

Cerrar un corpus de mapeo verificable y un corpus de síntesis controlado, documentando duplicados, decisiones de inclusión o exclusión, calidad y procedencia sin convertir las clasificaciones automáticas en decisiones académicas.

## Entradas

- 735 registros OpenAlex después de la depuración secundaria.
- 606 resúmenes recuperados y 129 registros sin resumen.
- Clasificación organizativa: 553 `mapping-candidate`, 156 `manual-review` y 26 `low-evidence-candidate`.
- 49 resultados visibles de las búsquedas regionales de Redalyc.
- Banco F-001 a F-016 con notas críticas y núcleo final de diez referencias.

## Fases

### Fase 1 — Conciliación regional

1. Normalizar los 49 títulos regionales.
2. Compararlos con los 735 títulos OpenAlex mediante coincidencia exacta y similitud reproducible.
3. Marcar coincidencias como duplicados potenciales, sin consolidarlas automáticamente.
4. Revisar académicamente cada título regional contra periodo, tipo, dominio turístico y aporte analítico.
5. Registrar decisión, motivo y necesidad de texto completo.

### Fase 2 — Cribado humano del corpus OpenAlex

1. Confirmar o corregir los 26 candidatos de baja evidencia.
2. Resolver los 156 casos de revisión manual, incluidos los cuatro conflictos de duplicado.
3. Revisar los 553 candidatos de mapeo en lotes controlados y confirmar su inclusión o exclusión.
4. Mantener separados el apoyo automático y la decisión final documentada.

### Fase 3 — Cierre de los dos corpus

1. Congelar el corpus de mapeo con decisiones finales.
2. Conciliar el corpus de síntesis con las diez referencias vigentes, sus notas críticas y puntuaciones.
3. Generar resumen de flujo, motivos de exclusión, manifiesto de integridad y limitaciones.
4. Determinar si T-206 requiere una actualización cuantitativa antes de redactar 2.1.

## Decisiones permitidas

- `include-mapping`: cumple dominio, núcleo analítico, periodo/tipo y metadatos suficientes.
- `exclude`: incumple al menos un criterio, con motivo controlado.
- `duplicate`: versión ya representada por otro registro, con referencia al registro conservado.
- `full-text-review`: título y resumen no permiten una decisión responsable.

Motivos de exclusión controlados: `outside-period`, `wrong-document-type`, `tourism-incidental`, `outside-analytic-scope`, `insufficient-metadata`, `duplicate-version` y `retracted-or-alerted`.

## Reproducibilidad

- La similitud de títulos será un apoyo, no una decisión final.
- Todo script conservará entrada, algoritmo, umbral y salida.
- Los CSV finales incluirán identificador estable, procedencia, decisión y razón.
- Se registrarán filas y SHA-256 de entradas y salidas congeladas.

## Criterios de aceptación

- **RA-202:** cada registro final se rastrea a su evidencia de descubrimiento.
- **RA-205:** el corpus de síntesis conserva texto completo revisado y calidad documentada.
- **RA-207 / RA-208:** se respetan acceso, vigencia, pertinencia y límites de las fuentes.
- **RE-203:** cada exclusión o duplicado tiene motivo verificable.
- **RE-207:** la selección no depende únicamente de citas, fecha o clasificación automática.
- Los 735 registros OpenAlex y los 49 regionales tienen estado final o una justificación explícita de revisión de texto completo.
- T-205 solo se marcará completada después de la auditoría final del corpus completo.

## Entregables previstos

- Script y salida de conciliación regional.
- Registro de decisiones regionales.
- Lotes de cribado humano OpenAlex y corpus final consolidado.
- Informe de selección y manifiesto de integridad.
- Auditoría inicial, correcciones y auditoría final.

## Exclusiones

- No ampliar el máximo de diez referencias finales durante la depuración.
- No afirmar lectura completa de los 735 registros.
- No usar una similitud de título como prueba suficiente de duplicidad.
- No actualizar resultados bibliométricos hasta congelar el corpus final.
