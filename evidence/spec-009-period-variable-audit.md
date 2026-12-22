# Evidencia de periodo, unidad y variable — SPEC 009

## Estado

`VERIFICADO TÉCNICAMENTE` — 2026-11-21.

## Evidencia consultada

- Configuración `t807-v1`, semilla `20261113`.
- Periodo configurado: 2024-01-01 a 2026-12-31.
- Fecha de corte `asOf`: 2026-11-13.
- Anticipación de reservas simulada: entre 2 y 75 días.
- Salidas formalizadas con fecha inicial, fecha final y capacidad.
- Diseño predictivo previo: turistas finales no cancelados por salida, cortes 30/14/7 y MAE principal.

## Dictamen técnico

La unidad `salida turística programada` y la variable `cantidad final de turistas no cancelados por salida` son compatibles con los datos y contratos existentes. Los cortes de 30, 14 y 7 días están dentro de la ventana simulada de anticipación.

La fecha final 2026-12-31 no debe tratarse como historia observada cuando `asOf` es 2026-11-13. Las salidas posteriores sirven para demostración prospectiva. La evaluación temporal deberá limitar cada fila a la información disponible en su fecha de corte.

## Restricción

Esta auditoría verifica compatibilidad de diseño y configuración. La suficiencia estadística por corte y partición deberá medirse durante el desarrollo del dataset predictivo; si resulta insuficiente, el sistema deberá declarar `insufficient-history` en vez de fabricar una predicción.

