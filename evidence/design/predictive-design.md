# Diseño del componente predictivo

## Estado

`ESPECIFICADO` — 2026-11-12. No entrenado ni validado con datos reales.

## Problema

Estimar la cantidad final de turistas no cancelados de una salida usando solo información conocida en un corte anterior al inicio.

## Dataset

Grano: `(departure_id, cutoff_date)`. Cortes iniciales: 30, 14 y 7 días antes; si la historia no soporta alguno, se devuelve `INSUFFICIENT_HISTORY`.

### Variable objetivo

`final_tourists`: suma final de turistas de reservas no canceladas de la salida.

### Predictores candidatos

- demanda acumulada al corte;
- reservas acumuladas y tamaño medio de grupo;
- ritmo de 7 y 14 días;
- días hasta salida y antigüedad de venta;
- mes, semana, día y temporada;
- paquete, destino, tipo y duración;
- precio y capacidad;
- desempeño histórico de salidas comparables;
- eventos externos solo si se conocen al corte y su procedencia es reproducible.

Se excluyen total final, pagos o reservas posteriores al corte, estado final y cualquier transformación calculada con el futuro.

## Partición

Orden cronológico por inicio de salida. Entrenamiento con el periodo inicial, validación con el siguiente y prueba con el periodo más reciente. Una misma salida no puede repartirse entre particiones. El preprocesamiento se ajusta solo con entrenamiento.

## Línea base y candidatos

- Base 1: turistas acumulados al corte.
- Base 2: acumulado más proporción histórica restante de salidas comparables.
- Candidato A: regresión regularizada.
- Candidato B: árbol o ensamble con control de complejidad.

La elección final depende del volumen simulado, estabilidad y explicación. Deep learning queda excluido como requisito.

## Evaluación

Métrica primaria: MAE en turistas. Secundarias: RMSE y WAPE cuando la suma real sea distinta de cero. Reportar por horizonte, producto y nivel de demanda si el tamaño lo permite. Comparar contra ambas líneas base; un modelo no se selecciona si la mejora es inestable o irrelevante para decisiones.

## Salida

~~~json
{
  "departureId": "...",
  "cutoffDate": "ISO-8601",
  "horizonDays": 14,
  "confirmedTourists": 18,
  "predictedFinalTourists": 25,
  "predictionRange": {"lower": 21, "upper": 29},
  "baseline": 23,
  "modelVersion": "...",
  "generatedAt": "ISO-8601",
  "dataOrigin": "simulated",
  "warnings": []
}
~~~

La estimación se limita a cero como mínimo; la interfaz puede señalar una predicción superior a capacidad, pero no truncarla silenciosamente porque puede indicar riesgo de sobreventa.

## Operación y monitoreo

Registrar versión, periodo de entrenamiento, configuración y métricas. Comparar predicción con resultado final cuando esté disponible, monitorear MAE por horizonte y recalibrar ante degradación o cambio de patrones. Con simulación solo se demuestra funcionamiento metodológico.

