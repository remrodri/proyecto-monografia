# Guía para explicar los algoritmos de analítica descriptiva y predictiva

## 1. Propósito de la guía

Esta guía explica cómo funcionan los procedimientos utilizados en el módulo de Analítica de la aplicación web. Se diferencian dos componentes:

- **Analítica descriptiva:** organiza y resume los datos para explicar qué ocurrió y cuál es la situación actual de las salidas turísticas.
- **Analítica predictiva:** utiliza información histórica para estimar cuántos turistas podría tener una salida al comenzar.

La analítica descriptiva no utiliza machine learning. Trabaja con filtros, conteos, sumas, agrupaciones y reglas de negocio. La analítica predictiva sí compara algoritmos de aprendizaje automático con métodos estadísticos sencillos.

```text
Datos de salidas, reservas, turistas y pagos
                    ↓
         Reglas de calidad e inclusión
                    ↓
     ┌──────────────┴──────────────┐
     ↓                             ↓
Analítica descriptiva       Analítica predictiva
¿Qué ocurrió?               ¿Qué podría ocurrir?
¿Cómo estamos?              ¿Cuántos turistas se esperan?
```

## 2. Datos utilizados

La unidad principal es la **salida turística programada**. Cada salida puede relacionarse con:

- un paquete turístico;
- un destino;
- una fecha de inicio y finalización;
- una capacidad máxima;
- reservas;
- turistas asociados a esas reservas;
- pagos registrados;
- un plan económico opcional.

Antes de calcular indicadores se aplican reglas comunes:

1. Se excluyen las reservas canceladas.
2. Se incluyen reservas pendientes, confirmadas, pagadas o completadas.
3. Los turistas se cuentan a partir de las relaciones de cada reserva.
4. Los pagos repetidos se deduplican mediante su identificador.
5. La ocupación solo se calcula cuando la capacidad es válida y positiva.
6. Los resultados se devuelven de forma agregada, sin exponer información personal.

## 3. Funcionamiento de la analítica descriptiva

### 3.1 ¿Qué significa descriptiva?

La analítica descriptiva responde preguntas como:

- ¿Cuántos turistas están confirmados?
- ¿Cuántas reservas siguen vigentes?
- ¿Cuál es la ocupación de las salidas?
- ¿Cuántos cupos permanecen disponibles?
- ¿Cuánto se reservó y cuánto se pagó?
- ¿Cómo crecieron las reservas con el tiempo?
- ¿Qué salidas requieren atención?

No intenta adivinar el futuro. Resume datos ya registrados mediante algoritmos deterministas: con las mismas entradas y filtros siempre produce el mismo resultado.

### 3.2 Algoritmo de filtrado

El usuario puede seleccionar un periodo, destino, paquete y salida. Los filtros se aplican de manera jerárquica:

```text
Periodo
   ↓ limita
Destinos disponibles
   ↓ limita
Paquetes del destino
   ↓ limita
Salidas del paquete
```

El procedimiento general es:

```text
1. Recibir filtros.
2. Validar fechas e identificadores.
3. Buscar salidas que cumplan los filtros.
4. Relacionar reservas, turistas y pagos válidos.
5. Calcular indicadores agregados.
6. Devolver resumen, lista y advertencias.
```

Si la fecha final es anterior a la inicial, el filtro se rechaza. Si no existen resultados, se devuelven valores vacíos coherentes y una advertencia, en lugar de inventar datos.

### 3.3 Algoritmo de turistas confirmados

Para cada salida se consideran las reservas no canceladas y se cuentan los turistas relacionados con ellas.

```text
turistas confirmados =
    cantidad de turistas asociados
    a reservas incluidas
```

Ejemplo:

| Reserva | Estado | Turistas | ¿Se incluye? |
|---|---|---:|---|
| R-001 | Confirmada | 3 | Sí |
| R-002 | Pendiente | 2 | Sí |
| R-003 | Cancelada | 4 | No |

```text
Turistas confirmados = 3 + 2 = 5
```

### 3.4 Algoritmo de reservas vigentes

Se cuenta cada reserva incluida una sola vez:

```text
reservas vigentes = cantidad de reservas no canceladas
```

Con el ejemplo anterior:

```text
Reservas vigentes = 2
```

### 3.5 Algoritmo de personas por reserva

Este indicador muestra el tamaño promedio de los grupos:

```text
personas por reserva = turistas confirmados / reservas vigentes
```

Ejemplo:

```text
5 turistas / 2 reservas = 2,5 personas por reserva
```

Si no existen reservas, el indicador queda como no disponible. No se divide entre cero.

### 3.6 Algoritmo de ocupación

La ocupación compara los turistas confirmados con la capacidad registrada:

```text
ocupación confirmada =
    turistas confirmados / capacidad × 100
```

Ejemplo:

```text
Turistas confirmados: 10
Capacidad: 16
Ocupación: 10 / 16 × 100 = 62,5 %
```

Si la capacidad no existe, es cero o no es válida, no se calcula un porcentaje engañoso. La salida se marca con una advertencia de capacidad inválida.

Si la cantidad de turistas supera la capacidad, se conserva el porcentaje superior al 100 % y se informa sobrecapacidad. El dato no se oculta ni se reduce artificialmente.

### 3.7 Algoritmo de cupos disponibles

```text
cupos disponibles = máximo(capacidad − turistas confirmados, 0)
```

Ejemplo:

```text
Capacidad: 16
Turistas confirmados: 10
Cupos disponibles: 6
```

Se utiliza el máximo con cero para evitar presentar cupos negativos cuando existe sobrecapacidad.

### 3.8 Algoritmos financieros descriptivos

#### Importe reservado

```text
importe reservado = suma del precio total de las reservas incluidas
```

#### Pagos registrados

```text
pagos registrados = suma de pagos relacionados con las reservas
```

Antes de sumar, los pagos se deduplican por identificador para impedir que el mismo pago sea contado más de una vez.

#### Saldo pendiente

```text
saldo pendiente = máximo(importe reservado − pagos registrados, 0)
```

Si los pagos superan el importe reservado, el saldo se presenta como cero y se genera una advertencia de sobrepago.

### 3.9 Algoritmo de resumen del periodo

Para obtener los indicadores generales se agregan todas las salidas filtradas:

```text
1. Seleccionar salidas del periodo.
2. Obtener reservas válidas por salida.
3. Contar turistas y reservas.
4. Sumar importes y pagos.
5. Sumar capacidades válidas.
6. Calcular ocupación sobre los totales.
7. Detectar capacidades inválidas, sobrecapacidad y sobrepagos.
```

La ocupación general se calcula sobre totales, no promediando porcentajes individuales:

```text
ocupación general =
    total de turistas / capacidad total válida × 100
```

Esto evita que una salida pequeña tenga el mismo peso que una salida de gran capacidad.

### 3.10 Algoritmo de tendencia de reservas

La tendencia muestra cómo aumentaron las reservas y los turistas a medida que se aproximaba la salida.

El procedimiento es:

```text
1. Tomar las reservas válidas de la salida.
2. Utilizar su fecha de creación.
3. Excluir eventos posteriores a la fecha de corte.
4. Agrupar por día, semana o mes.
5. Contar turistas nuevos en cada intervalo.
6. Calcular turistas y reservas acumuladas.
7. Ordenar los puntos cronológicamente.
```

Para cada intervalo se obtiene:

- turistas nuevos;
- turistas acumulados;
- reservas acumuladas.

Ejemplo:

| Semana | Turistas nuevos | Turistas acumulados |
|---|---:|---:|
| 1 | 2 | 2 |
| 2 | 3 | 5 |
| 3 | 1 | 6 |

### 3.11 Algoritmo del ritmo promedio

El ritmo expresa cuántos turistas nuevos se incorporaron, en promedio, por día observado:

```text
ritmo promedio = turistas acumulados / días observados
```

Ejemplo:

```text
10 turistas acumulados / 20 días = 0,5 turistas por día
```

Un periodo parcial se conserva, pero se acompaña con una advertencia porque no es directamente comparable con un periodo completo.

### 3.12 Algoritmo de priorización de salidas

La lista puede ordenarse por atención mediante reglas de negocio. No es machine learning: es una clasificación determinista.

La prioridad general es:

```text
1. Información inválida o incompleta.
2. Decisión requerida.
3. Revisión prioritaria.
4. Acción comercial recomendada.
5. Turistas faltantes para alcanzar el mínimo.
6. Mínimo alcanzado.
7. Capacidad completa.
8. Salida histórica.
```

Cuando dos salidas tienen el mismo nivel, se desempatan mediante fechas relevantes y su identificador. Las salidas históricas se interpretan retrospectivamente y no reciben recomendaciones comerciales vigentes.

### 3.13 Paginación por cursor

La aplicación web no carga todas las salidas al mismo tiempo. El backend devuelve un grupo limitado y un cursor que representa el punto de continuación:

```text
Primera solicitud → 20 salidas + cursor
                           ↓
Segunda solicitud usando cursor → siguientes 20 salidas
```

Esto evita enviar colecciones completas al navegador y mantiene un orden estable incluso cuando existen muchas salidas.

## 4. Funcionamiento de la analítica predictiva

### 4.1 Objetivo predictivo

La pregunta es:

> ¿Cuántos turistas confirmados tendrá la salida cuando comience?

Se realizan estimaciones a 30, 14 y 7 días. Cada observación utiliza solamente datos disponibles en su fecha de corte.

```text
Salida + fecha de corte
        ↓
Datos disponibles hasta ese momento
        ↓
Modelo seleccionado para el horizonte
        ↓
Turistas finales estimados
```

### 4.2 Variables de entrada

Los modelos trabajan con variables como:

- turistas confirmados hasta el corte;
- reservas vigentes;
- capacidad;
- ocupación confirmada;
- cupos disponibles;
- ritmo de crecimiento de reservas;
- días restantes para la salida;
- información temporal;
- paquete y destino;
- comportamiento histórico de salidas comparables.

La variable objetivo es la cantidad final de turistas no cancelados al inicio de la salida.

### 4.3 Control de fuga de información

La fuga ocurre cuando el modelo recibe información que todavía no estaría disponible al hacer la predicción.

Para evitarla:

```text
Fecha de corte: 1 de noviembre

Se permite:
- reservas creadas hasta el 1 de noviembre;
- pagos registrados hasta el corte;
- capacidad conocida hasta ese momento.

Se excluye:
- reservas creadas después del corte;
- cambios posteriores;
- resultado final utilizado como predictor.
```

El resultado final solo se utiliza como etiqueta durante el entrenamiento y la evaluación.

## 5. Algoritmos predictivos comparados

### 5.1 Línea base de turistas acumulados

```text
predicción = turistas confirmados en la fecha de corte
```

Es el método más sencillo y no utiliza machine learning. Representa la idea de que la salida terminará con las personas ya confirmadas.

### 5.2 Línea base histórica

```text
predicción = máximo entre:
- turistas confirmados al corte;
- capacidad × ocupación histórica media.
```

Esta regla añade una referencia histórica, pero nunca reduce la estimación por debajo de las personas ya confirmadas.

### 5.3 Regresión Ridge

Ridge es un algoritmo de regresión lineal regularizada. Aprende un peso para cada variable:

```text
predicción = intercepto
           + peso₁ × turistas confirmados
           + peso₂ × reservas
           + peso₃ × ritmo
           + peso₄ × capacidad
           + ...
```

Durante el entrenamiento busca pesos que reduzcan el error, pero añade una penalización para evitar valores excesivos:

```text
objetivo = error de predicción
         + lambda × tamaño de los coeficientes
```

Se probaron lambda 0,1, 1 y 10:

- un lambda pequeño permite mayor adaptación;
- un lambda grande restringe más los coeficientes;
- la configuración se elige con validación, no con prueba.

Ridge es útil cuando se espera una relación aproximadamente lineal y se necesita un modelo estable e interpretable.

### 5.4 Árbol de regresión

El árbol divide los registros mediante preguntas aprendidas automáticamente:

```text
¿Turistas confirmados ≤ cierto valor?
├── Sí
│   ¿Ritmo de reservas ≤ cierto valor?
│   ├── Sí → predicción promedio del grupo A
│   └── No → predicción promedio del grupo B
└── No
    ¿Ocupación ≤ cierto valor?
    ├── Sí → predicción promedio del grupo C
    └── No → predicción promedio del grupo D
```

En cada división busca separar los registros de manera que las salidas de cada grupo tengan resultados finales similares. Al llegar a una hoja, utiliza el promedio del grupo como predicción.

Se probaron:

- profundidad máxima 2;
- profundidad máxima 3;
- profundidad máxima 4;
- mínimo 12 registros por hoja.

La profundidad limita la cantidad de preguntas. El mínimo por hoja impide crear reglas basadas en muy pocos casos.

### 5.5 Por qué no se utilizó regresión logística

La regresión logística clasifica categorías o probabilidades, por ejemplo:

```text
¿Alcanzará el mínimo? Sí o no.
```

El objetivo implementado necesita una cantidad:

```text
¿Cuántos turistas tendrá? 4, 7, 12, 18...
```

Por esa razón se utilizaron algoritmos de regresión. Conservar la cantidad permite calcular ocupación, turistas faltantes y resultado económico. La regresión logística podría estudiarse posteriormente como un modelo complementario para estimar la probabilidad de alcanzar el mínimo.

## 6. Entrenamiento, validación y prueba

Se utilizaron 400 salidas elegibles con división cronológica:

| Grupo | Salidas | Función |
|---|---:|---|
| Entrenamiento | 280 | Aprender coeficientes y reglas |
| Validación | 60 | Elegir algoritmo e hiperparámetros |
| Prueba | 60 | Medir el resultado final |

Las observaciones de 30, 14 y 7 días de una misma salida permanecieron juntas. La selección se realizó de manera independiente por horizonte.

```text
Entrenamiento
    ↓ aprende modelos
Validación
    ↓ elige método y configuración
Entrenamiento + validación
    ↓ reajusta el método seleccionado
Prueba
    ↓ mide generalización una sola vez
```

Un modelo de machine learning solo se recomienda si supera ambas líneas base en validación. El conjunto de prueba no decide el modelo.

## 7. Métricas predictivas

### MAE

```text
MAE = promedio de |real − estimado|
```

Expresa el error promedio en turistas.

### RMSE

```text
RMSE = raíz del promedio de los errores al cuadrado
```

Penaliza más los errores grandes.

### WAPE

```text
WAPE = suma de errores absolutos / suma de demanda real × 100
```

Expresa el error relativo total. No se calcula cuando la demanda real total es cero.

## 8. Resultado de la selección

| Horizonte | Método seleccionado | MAE aproximado de prueba |
|---|---|---:|
| 30 días | Árbol de regresión, profundidad máxima 4 | 2,12 turistas |
| 14 días | Línea base de turistas acumulados | 1,38 turistas |
| 7 días | Línea base de turistas acumulados | 0,65 turistas |

El árbol aportó una mejora útil a 30 días, cuando todavía existe mayor incertidumbre. A 14 y 7 días, la cantidad ya confirmada fue más estable que los modelos candidatos.

El resultado demuestra que no se fuerza machine learning cuando un método sencillo funciona mejor.

## 9. Generación de la estimación

Para una nueva consulta:

```text
1. Identificar salida y horizonte.
2. Calcular la fecha de corte.
3. Recuperar solo información disponible hasta el corte.
4. Construir las mismas variables utilizadas al entrenar.
5. Aplicar el método seleccionado para el horizonte.
6. Evitar resultados negativos.
7. Calcular ocupación estimada.
8. Construir banda orientativa con el MAE histórico.
9. Devolver estimación, versión y advertencias.
```

La predicción no se limita silenciosamente a la capacidad. Si la ocupación esperada supera el 100 %, se conserva el resultado y se genera una advertencia de posible sobrecapacidad.

## 10. Banda orientativa

La interfaz presenta una referencia construida así:

```text
límite inferior = máximo(predicción − MAE, 0)
límite superior = predicción + MAE
```

Ejemplo:

```text
Predicción: 10 turistas
MAE: 2,12
Banda orientativa aproximada: entre 8 y 12 turistas
```

Esta banda no es un intervalo de confianza ni garantiza que el resultado final quede dentro de ella. Solo contextualiza el error histórico observado.

## 11. Integración entre descriptiva y predictiva

La predicción no reemplaza los indicadores descriptivos:

```text
Descriptiva
10 turistas confirmados actualmente
Ocupación actual de 62,5 %
Ritmo observado de 0,13 turistas por día
                    ↓
Predictiva
10 turistas estimados al inicio
Margen orientativo de 8 a 12
                    ↓
Planificación
Comparar con mínimo, capacidad y costos
                    ↓
Decisión humana
```

La persona responsable debe revisar conjuntamente confirmados, tendencia, estimación, capacidad, mínimo y situación económica.

## 12. Relación con OKR

Los algoritmos no gestionan los OKR. Aportan evidencia para sus KPI y resultados clave:

```text
Analítica descriptiva → mide situación y avance
Analítica predictiva  → anticipa posibles resultados
OKR                   → organiza objetivos, KR e iniciativas
Persona responsable   → revisa evidencia y decide ajustes
```

## 13. Alcance y limitaciones

- Los cálculos descriptivos y predictivos fueron probados técnicamente con datos ficticios.
- Las agregaciones son deterministas y reproducibles.
- Los modelos predictivos respetan la separación temporal.
- No se exponen datos personales en las respuestas analíticas.
- Los errores obtenidos no representan precisión garantizada en una empresa real.
- Una aplicación empresarial exigiría nuevos datos, reentrenamiento, monitoreo y validación con responsables reales.

## 14. Guion breve para exposición

> El módulo combina analítica descriptiva y predictiva. La descriptiva no utiliza machine learning: filtra las salidas, excluye reservas canceladas, relaciona reservas, turistas y pagos, y calcula indicadores como ocupación, cupos, importes y ritmo de reservas. También clasifica las salidas mediante reglas explícitas para priorizar las que requieren atención. La analítica predictiva estima turistas finales a 30, 14 y 7 días. Compara dos líneas base con regresión Ridge y árboles de regresión mediante una separación cronológica de entrenamiento, validación y prueba. A 30 días se seleccionó un árbol de profundidad cuatro; a 14 y 7 días se mantuvo la cantidad acumulada porque los modelos complejos no demostraron una mejora estable. Las estimaciones apoyan los KPI y la revisión de iniciativas OKR, pero la decisión continúa siendo humana.

## 15. Resumen comparativo

| Aspecto | Analítica descriptiva | Analítica predictiva |
|---|---|---|
| Pregunta | ¿Qué ocurrió y cómo estamos? | ¿Qué podría ocurrir? |
| Métodos | Filtros, conteos, sumas, agrupaciones y reglas | Líneas base, Ridge y árbol de regresión |
| Machine learning | No | Sí, en Ridge y árbol |
| Resultado | Indicadores, tendencias y prioridades | Turistas y ocupación estimados |
| Temporalidad | Datos registrados hasta la consulta o corte | Cortes de 30, 14 y 7 días |
| Decisión automática | No | No |
| Uso en OKR | Seguimiento de KPI y KR | Anticipación para revisar iniciativas |

## 16. Idea principal para recordar

> La analítica descriptiva transforma registros en indicadores comprensibles; la predictiva compara algoritmos para anticipar turistas finales. Ambas aportan evidencia al modelo OKR, pero ninguna sustituye el criterio de la persona responsable.
