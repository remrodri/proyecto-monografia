# Guía para explicar la analítica predictiva y los modelos utilizados

## 1. ¿Qué se quiso predecir?

El componente predictivo estima cuántos turistas confirmados tendrá una salida turística cuando llegue su fecha de inicio. La estimación se realiza en tres momentos: 30, 14 y 7 días antes de la salida.

La unidad utilizada es **salida turística por fecha de corte**. Esto significa que una misma salida puede generar tres observaciones, pero cada una contiene únicamente la información que ya estaba disponible en ese momento. De esta manera, la estimación no utiliza reservas, pagos ni cambios ocurridos después de la fecha de corte.

La variable que se desea predecir es:

> Cantidad final de turistas asociados a reservas no canceladas al inicio de la salida.

La predicción orienta la planificación, pero no decide automáticamente si una salida debe mantenerse, promocionarse, reprogramarse o cancelarse.

## 2. ¿Se utilizó machine learning?

Sí. Se aplicó **aprendizaje automático supervisado** mediante regresión Ridge y árboles de regresión. Sin embargo, estos algoritmos no se aceptaron automáticamente por ser más complejos. Primero se compararon con dos métodos sencillos, denominados líneas base.

La lógica fue la siguiente:

```text
Datos históricos de salidas
        ↓
Variables disponibles en cada fecha de corte
        ↓
Entrenamiento de modelos candidatos
        ↓
Comparación con líneas base
        ↓
Selección del método más estable por horizonte
        ↓
Estimación de turistas finales
```

Un algoritmo de machine learning solo se seleccionó cuando mejoró las dos líneas base durante la validación. Si no existía una mejora estable, se conservó el método sencillo.

## 3. Métodos comparados

### 3.1 Línea base 1: turistas acumulados al corte

Esta es la referencia más sencilla:

```text
Turistas estimados = turistas confirmados en la fecha de corte
```

Por ejemplo, si una salida tiene ocho turistas confirmados 14 días antes de comenzar, esta línea base estima que terminará con ocho turistas.

No es un algoritmo de machine learning. Su función es establecer un resultado mínimo que los modelos más complejos deberían superar.

### 3.2 Línea base 2: referencia histórica de ocupación

Esta alternativa considera los turistas ya confirmados, la capacidad de la salida y la ocupación histórica media. Su lógica simplificada es:

```text
Estimación = máximo entre:
1. turistas confirmados en el corte;
2. capacidad × ocupación histórica media.
```

Tampoco corresponde a machine learning. Es una regla estadística construida con el comportamiento de salidas anteriores.

### 3.3 Regresión Ridge

La regresión Ridge es un algoritmo de aprendizaje supervisado basado en una relación lineal entre las variables de entrada y la cantidad final de turistas.

De forma conceptual, aprende una expresión semejante a esta:

```text
Turistas finales =
    aporte de los turistas confirmados
  + aporte de las reservas vigentes
  + aporte del ritmo de reservas
  + aporte de la capacidad
  + aporte de las variables temporales
  + aporte del paquete y el destino
```

La característica especial de Ridge es su regularización. Esta reduce el riesgo de que el modelo dependa excesivamente de una variable o memorice los datos de entrenamiento.

Se probaron tres valores de regularización:

- Lambda 0,1.
- Lambda 1.
- Lambda 10.

Un lambda pequeño permite que el modelo se ajuste más a los datos. Un lambda mayor produce un modelo más conservador.

### 3.4 Árbol de regresión

El árbol de regresión también es un algoritmo de aprendizaje supervisado. Aprende reglas sucesivas a partir de los datos. Su comportamiento puede representarse de manera simplificada así:

```text
¿La cantidad confirmada supera cierto valor?
├── Sí → revisar cercanía de la salida y ritmo de reservas
└── No → revisar ocupación histórica y capacidad
        ↓
Estimación de turistas finales
```

Las preguntas y valores utilizados por el árbol no se escriben manualmente: se aprenden durante el entrenamiento.

Para evitar que el árbol memorice los datos, se probaron configuraciones controladas:

- Profundidad máxima 2.
- Profundidad máxima 3.
- Profundidad máxima 4.
- Mínimo de 12 registros por hoja final.

## 4. Preparación y división de los datos

Se utilizaron 400 salidas elegibles. La división fue cronológica y respetó el orden temporal:

| Grupo | Porcentaje | Salidas | Finalidad |
|---|---:|---:|---|
| Entrenamiento | 70 % | 280 | Aprender parámetros y reglas |
| Validación | 15 % | 60 | Elegir algoritmo e hiperparámetros |
| Prueba | 15 % | 60 | Medir el funcionamiento final |

Las observaciones de 30, 14 y 7 días pertenecientes a una misma salida permanecieron siempre en el mismo grupo. Así se evitó que el modelo aprendiera con una parte de una salida y luego fuera evaluado con otra parte de esa misma salida.

La división no fue aleatoria. Las salidas más antiguas se utilizaron para entrenamiento y las posteriores para validación y prueba. Esto se aproxima al uso real: aprender con el pasado para estimar salidas futuras.

## 5. Entrenamiento y selección

El procedimiento se realizó por separado para cada horizonte:

1. Se entrenaron los modelos con las 280 salidas de entrenamiento.
2. Se probaron los valores de lambda de Ridge y las profundidades del árbol.
3. Se compararon las configuraciones y las dos líneas base utilizando las 60 salidas de validación.
4. Solo se recomendó un modelo cuando superó ambas líneas base en validación.
5. El método seleccionado se volvió a ajustar utilizando entrenamiento y validación.
6. Finalmente, se midió una sola vez sobre las 60 salidas de prueba.

El conjunto de prueba no se utilizó para escoger el algoritmo. Esto evita elegir un modelo especialmente adaptado a los datos con los que debía ser evaluado.

## 6. Métricas de evaluación

### 6.1 MAE

La métrica principal fue el error absoluto medio o MAE:

```text
MAE = promedio de |turistas observados − turistas estimados|
```

Se eligió porque se interpreta directamente en turistas. Un MAE de 2,12 indica que la estimación se separó del resultado final aproximadamente 2,12 turistas en promedio.

El MAE no garantiza que todas las predicciones fallen exactamente por esa cantidad y tampoco constituye un intervalo de probabilidad.

### 6.2 RMSE

El RMSE también mide el error, pero penaliza con mayor intensidad las equivocaciones grandes. Se utilizó como métrica complementaria para identificar casos con desviaciones importantes.

### 6.3 WAPE

El WAPE expresa el error total en relación con la demanda total observada. Permite observar la magnitud relativa del error. Cuando la demanda real total es cero, esta métrica no se calcula porque la división no sería válida.

## 7. Modelos finalmente seleccionados

El resultado no fue el mismo para los tres horizontes:

| Horizonte | Método seleccionado | Resultado principal |
|---|---|---|
| 30 días | Árbol de regresión con profundidad máxima 4 | MAE de prueba aproximado de 2,12 turistas |
| 14 días | Turistas acumulados al corte | MAE de prueba aproximado de 1,38 turistas |
| 7 días | Turistas acumulados al corte | MAE de prueba aproximado de 0,65 turistas |

A 30 días, el árbol de regresión encontró relaciones útiles entre las variables disponibles y mejoró las referencias evaluadas.

A 14 y 7 días, Ridge y el árbol no superaron de manera estable a los turistas ya confirmados. Por eso se mantuvo la línea base acumulada. Cuando una salida está próxima, la cantidad confirmada contiene gran parte de la información necesaria y un algoritmo más complejo no garantiza una mejora.

Este resultado no significa que el machine learning haya fallado. Demuestra que la selección se realizó con prudencia y que no se forzó un algoritmo complejo cuando no aportaba una mejora comprobable.

## 8. ¿Por qué no se utilizaron redes neuronales o modelos más complejos?

No se utilizaron redes neuronales, LSTM, Random Forest ni XGBoost. La investigación trabaja con un conjunto relativamente limitado de salidas ficticias y necesita resultados interpretables.

Ridge y el árbol controlado fueron adecuados porque:

- Permiten explicar su lógica con mayor facilidad.
- Funcionan con conjuntos de datos moderados.
- Facilitan controlar el sobreajuste.
- Permiten comparar complejidad frente a utilidad real.
- Son coherentes con el alcance académico y demostrativo de la monografía.

Un modelo más complejo no es necesariamente más preciso. Su utilización solo sería justificable si una validación con datos empresariales demostrara una mejora estable y relevante.

## 9. ¿Qué muestra la aplicación web?

Para una salida seleccionada, la aplicación web presenta:

- Turistas confirmados en la fecha de corte.
- Horizonte utilizado: 30, 14 o 7 días.
- Método seleccionado para ese horizonte.
- Cantidad estimada de turistas al inicio.
- Ocupación esperada.
- Margen orientativo basado en el MAE histórico.
- Advertencias sobre historia insuficiente, capacidad inválida o modelo desactualizado.

La banda construida con el MAE es una referencia del error histórico. No es una garantía ni un intervalo probabilístico.

## 10. Relación con el modelo OKR

El componente predictivo no administra los OKR. Proporciona evidencia para revisar resultados clave e iniciativas:

```text
Objetivo OKR
    ↓
Resultados clave medidos mediante KPI
    ↓
Analítica descriptiva: qué ocurrió y qué está ocurriendo
    ↓
Analítica predictiva: qué podría ocurrir
    ↓
Revisión de iniciativas
    ↓
Decisión de la persona responsable
```

La estimación puede ayudar a detectar anticipadamente una salida con demanda insuficiente, pero no ejecuta campañas, modifica cupos ni cancela salidas automáticamente.

## 11. Alcance y limitaciones

Los algoritmos fueron implementados y probados técnicamente con datos ficticios reproducibles. Los resultados demuestran que el procedimiento puede preparar datos temporales, entrenar modelos, comparar alternativas y publicar una estimación sin utilizar información futura.

Sin embargo, los valores de error obtenidos no deben presentarse como precisión garantizada para una operadora real. Para ello sería necesario:

- Utilizar datos empresariales autorizados.
- Revisar la calidad y representatividad de esos datos.
- Volver a entrenar y evaluar los modelos.
- Analizar estabilidad por destino, temporada y paquete.
- Realizar seguimiento del error con nuevas salidas.
- Validar la utilidad de la estimación con responsables de planificación.

## 12. Guion breve para la exposición

> La analítica predictiva estima la cantidad final de turistas de cada salida a 30, 14 y 7 días. Se trabajó con aprendizaje automático supervisado, específicamente regresión Ridge y árboles de regresión, pero también se utilizaron dos líneas base sencillas. Los datos se dividieron cronológicamente en 70 % para entrenamiento, 15 % para validación y 15 % para prueba. El modelo se seleccionó únicamente si mejoraba las líneas base durante la validación. A 30 días fue seleccionado un árbol de profundidad cuatro, con un error promedio aproximado de 2,12 turistas. A 14 y 7 días los modelos complejos no mejoraron de manera estable la cantidad ya confirmada, por lo que se conservó esa línea base. Esto demuestra que no se utilizó machine learning por obligación, sino únicamente cuando aportó una mejora verificable. Los resultados corresponden a datos ficticios y todavía requieren validación con información empresarial real.

## 13. Preguntas que podrían realizar durante la defensa

### ¿Se utilizó inteligencia artificial?

Sí, en el sentido de aprendizaje automático supervisado. Se entrenaron una regresión Ridge y árboles de regresión para estimar una variable numérica.

### ¿Por qué se utilizaron distintos modelos según el horizonte?

Porque la cantidad y utilidad de la información cambia al acercarse la salida. A 30 días el árbol encontró patrones útiles; a 14 y 7 días los turistas ya confirmados fueron una referencia más estable.

### ¿Por qué no se eligió siempre el modelo con menor error en prueba?

Porque el conjunto de prueba debe utilizarse únicamente para evaluación final. La elección se realizó con validación para evitar ajustar la decisión al resultado de prueba.

### ¿Por qué se utilizó MAE?

Porque expresa el error en turistas y resulta fácil de interpretar para una persona responsable de planificación.

### ¿El margen mostrado es un intervalo de confianza?

No. Es una banda orientativa construida a partir del MAE observado. No expresa una probabilidad ni garantiza que el resultado quede dentro del rango.

### ¿El modelo puede decidir cancelar una salida?

No. La aplicación web informa y orienta. La decisión final corresponde a la persona responsable.

### ¿Los resultados pueden aplicarse directamente a una empresa?

No todavía. Fueron obtenidos con datos ficticios y demuestran funcionamiento técnico. Se requiere una nueva validación con datos empresariales reales.

## 14. Idea principal para recordar

> Se utilizó machine learning, pero su complejidad se subordinó a la evidencia: el árbol fue útil a 30 días y las líneas base fueron más prudentes a 14 y 7 días. La predicción apoya el seguimiento de los KPI y la revisión de iniciativas OKR, pero no reemplaza la decisión humana.
