# Selección de la variable predictiva principal

## Decisión

La variable objetivo principal será la **cantidad de turistas esperada por salida turística**.

La ocupación esperada se calculará posteriormente como indicador derivado:

`ocupación esperada = turistas esperados / capacidad planificada de la salida`

## Comparación de alternativas

| Alternativa | Utilidad para planificar | Interpretabilidad | Relación con datos | Limitación principal | Decisión |
|---|---|---|---|---|---|
| Cantidad de reservas | Media | Alta | Existe directamente | Una reserva puede incluir varios turistas y no expresa carga operativa real | Descartada como objetivo principal |
| Cantidad de turistas | Alta | Alta | Se deriva de turistas asociados a reservas y salidas | Requiere datos históricos coherentes | Seleccionada |
| Porcentaje de ocupación | Alta | Alta | Requiere turistas y capacidad | La capacidad todavía no existe en el modelo actual | Indicador derivado |
| Ingresos por salida | Media | Alta | Existe precio total y pagos | Mezcla demanda, precios y políticas comerciales | Indicador descriptivo o modelo futuro |

## Justificación

La cantidad de turistas representa mejor que la cantidad de reservas los recursos y cupos requeridos por una salida. Además, permite derivar ocupación cuando se incorpore la capacidad planificada, sin obligar al modelo a aprender simultáneamente diferencias de capacidad entre salidas.

## Unidad de análisis preliminar

Una fila del conjunto predictivo representará una salida turística y contendrá las variables conocidas antes de su realización, junto con la cantidad final de turistas válidos para esa salida.

## Horizonte de predicción

El momento exacto de predicción se definirá en la spec predictiva. El diseño deberá impedir fuga de información usando únicamente variables disponibles en el momento de corte elegido.

## Estado

`ESPECIFICADO` en nivel conceptual. Pendiente de definir datos, horizonte, algoritmo y evaluación en la spec predictiva.
