# SPEC 014 — Probabilidad de alcanzar el mínimo

## Propósito

Complementar la estimación de turistas con una segunda respuesta predictiva: la probabilidad orientativa de que una salida alcance su mínimo final. La aplicación web seguirá mostrando cuántos turistas se esperan y, de forma separada, qué tan probable es alcanzar el mínimo económico u operativo definido para la salida.

## Alcance

- Entrenar una regresión logística binaria para cada horizonte de 30, 14 y 7 días.
- Definir la etiqueta como `turistas finales >= mínimo final`.
- Incluir únicamente salidas con plan económico válido y mínimo final calculable.
- Mantener la separación temporal entrenamiento/validación/prueba y evitar fuga de información.
- Seleccionar hiperparámetros y umbral con validación; reservar prueba para la evaluación final.
- Publicar probabilidad, clasificación orientativa, mínimo usado y limitaciones mediante el contrato analítico existente, sin romper la estimación de turistas.
- Presentar el resultado en lenguaje claro y mantener explícita la decisión humana.

## Fuera de alcance

- Decidir automáticamente si una salida se mantiene, reprograma o cancela.
- Sustituir el árbol de regresión o las referencias acumuladas que estiman cantidad de turistas.
- Declarar validación empresarial o precisión sobre datos reales.
- Mostrar una probabilidad cuando el mínimo no existe, el modelo está vencido o faltan datos válidos.

## Requisitos

- **RT-1401:** El objetivo binario debe derivarse solamente de datos conocidos al cierre de cada salida y del mínimo registrado para esa salida.
- **RT-1402:** Las variables predictoras deben ser las disponibles en la fecha de referencia; el resultado final no puede entrar como predictor.
- **RT-1403:** La regresión logística debe estandarizar variables numéricas con estadísticas del conjunto de entrenamiento y tratar el desbalance de clases sin alterar las etiquetas.
- **RT-1404:** La evaluación debe informar, cuando sean calculables, log-loss, Brier score, ROC-AUC, precisión, sensibilidad, F1 y matriz de confusión.
- **RT-1405:** El umbral se elige en validación equilibrando la sensibilidad de ambas clases y se congela antes de evaluar prueba.
- **RT-1406:** La API debe añadir el resultado de clasificación de forma compatible y distinguir `available` de estados no disponibles.
- **RT-1407:** La interfaz debe explicar probabilidad, mínimo, clasificación y alcance orientativo sin jerga técnica.
- **RT-1408:** La evidencia debe ser reproducible y dejar claro que los datos empleados son ficticios.

## Criterios de aceptación

1. La estimación de turistas existente conserva su comportamiento.
2. Para una salida con plan válido se obtiene una probabilidad entre 0 y 1 y el mínimo final utilizado.
3. Una salida sin mínimo válido no recibe una probabilidad inventada.
4. El artefacto conserva medias, desviaciones, coeficientes, intercepto, umbral, métricas y trazabilidad por horizonte.
5. Las pruebas demuestran que no se usa información posterior a la fecha de referencia.
6. La interfaz responde por separado: “turistas esperados” y “probabilidad de alcanzar el mínimo”.
7. La aplicación web aclara que es una orientación y que la decisión corresponde a la persona responsable.

