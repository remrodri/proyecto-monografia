# Guía de exposición del Capítulo II

## Marco teórico

## 1. Propósito de la guía

Esta guía organiza la exposición oral del Capítulo II de la monografía **Diseño de un modelo de planificación de salidas turísticas basado en OKR apoyado por analítica descriptiva y predictiva para una operadora de turismo**.

El capítulo no debe exponerse como una sucesión de autores y definiciones. Su función es demostrar que cada componente de la propuesta tiene un fundamento y que los conceptos seleccionados se relacionan con el problema de planificación identificado en el Capítulo I.

Al terminar la explicación, el público debe comprender:

1. qué aportan los antecedentes de inteligencia de negocios y pronóstico turístico;
2. por qué ningún algoritmo puede elegirse como universalmente superior;
3. cómo se diferencian objetivo, KR, KPI, iniciativa y check-in;
4. cómo se definen demanda, ocupación, cortes predictivos y error;
5. cómo se integran OKR y analítica sin automatizar la decisión;
6. qué límites normativos, éticos y metodológicos debe respetar el modelo.

## 2. Idea central del capítulo

La idea principal puede expresarse así:

> La analítica adquiere valor para la planificación cuando sus resultados se incorporan en una estructura de prioridades, acciones y revisión. Al mismo tiempo, un OKR pierde capacidad de orientación si sus resultados clave no cuentan con líneas base y evidencia confiable. Por ello, el modelo integra OKR y analítica sin confundir sus funciones: OKR organiza el cambio y la analítica informa su seguimiento.

Esta es la conclusión teórica más importante del capítulo.

## 3. Apertura sugerida

La exposición puede comenzar conectando el capítulo con el problema anterior:

> En el Capítulo I se identificó que la dificultad no consiste únicamente en registrar datos, sino en convertirlos en prioridades, resultados, iniciativas y aprendizaje. El Capítulo II responde qué conocimientos permiten diseñar esa solución. Para ello revisa antecedentes de analítica y pronóstico turístico, define los conceptos de OKR y medición, establece reglas para analizar cada salida y delimita el contexto normativo boliviano.

Luego se aclara el criterio de selección teórica:

> No se trasladan automáticamente resultados de hoteles o destinos hacia una operadora. Se identifican principios que pueden adaptarse a la salida turística, indicando expresamente qué elementos no son comparables.

## 4. Estructura para explicar el capítulo

```text
Antecedentes investigativos
        ↓
Conceptos de planificación y OKR
        ↓
Reglas analíticas y predictivas específicas
        ↓
Marco normativo boliviano
        ↓
Modelo conceptual integrado
```

Esta estructura va desde el conocimiento disponible hacia el modelo propio de la investigación.

## 5. Antecedentes investigativos

### 5.1 Dos líneas de antecedentes

Los antecedentes se agrupan en dos líneas:

- **Inteligencia de negocios y analítica en turismo:** explica cómo transformar datos en información útil para decidir.
- **Pronóstico de demanda turística:** aporta criterios para estimar resultados futuros sin tratarlos como certeza.

La primera línea responde cómo organizar y utilizar la información. La segunda responde cómo incorporar anticipación.

### 5.2 Inteligencia de negocios y analítica en turismo

#### Ibrahim y Handayani

El aporte principal es que una solución analítica turística puede incluir reportes, visualización, KPI, tendencias, planificación y pronóstico, pero también enfrenta problemas de organización, personas y tecnología.

La transferencia al caso es:

- los indicadores deben responder preguntas de planificación;
- la predicción debe formar parte de una arquitectura de información;
- la calidad, integración y adopción deben explicarse junto con los resultados.

No se transfiere un marco organizacional completo, porque la investigación no estudia una empresa real ni todos los sectores turísticos.

#### Jiménez-Partearroyo y colaboradores

Su aporte central es que la tecnología solo produce valor cuando la información se incorpora en capacidades y procesos de decisión.

La relación con la monografía puede explicarse así:

> Calcular ocupación, mostrar una tendencia o estimar demanda no constituye por sí mismo un modelo de planificación. La información necesita una prioridad, responsables, criterios de revisión e iniciativas asociadas.

### 5.3 Evolución del pronóstico turístico

#### Song y colaboradores

La revisión de cinco décadas de pronóstico muestra diversidad de métodos: series temporales, modelos econométricos, inteligencia artificial y juicio experto.

La conclusión relevante es:

> No existe una técnica universalmente superior. El desempeño depende del problema, el horizonte, la granularidad, las variables y la calidad de los datos.

Esta conclusión justifica comenzar con una línea base sencilla y comparar candidatos en lugar de elegir anticipadamente el algoritmo más complejo.

#### Dowlut y Gobin-Rahimbux

Su revisión de aprendizaje profundo muestra que los estudios utilizan arquitecturas, variables y métricas diferentes. Por ello, sus resultados no pueden compararse directamente cuando cambian los destinos, horizontes y definiciones de demanda.

La lección para el caso es adecuar la complejidad al volumen y estructura de los datos disponibles.

#### Li y colaboradores

El estudio presenta técnicas recientes basadas en transformadores y muestra posibilidades para capturar relaciones temporales complejas.

No se utiliza para afirmar que el proyecto deba implementar un transformador. Se utiliza para justificar la necesidad de evaluar ajuste, robustez, costo e interpretación antes de adoptar un modelo avanzado.

### 5.4 Curvas de reserva y horizontes

Viverit y colaboradores muestran que las reservas acumuladas antes de una fecha de servicio pueden seguir patrones diferentes. Algunas fechas reciben reservas con anticipación y otras concentran el crecimiento cerca del inicio.

La salida turística comparte con la hotelería una característica transferible: la demanda se acumula antes de una fecha de prestación. A partir de ello se adoptan tres principios:

1. observar la demanda en cortes temporales comparables;
2. reconocer que distintas salidas pueden tener curvas diferentes;
3. utilizar solamente información conocida en cada corte.

No se transfieren la lógica de habitaciones, las reglas de gestión de ingresos hoteleros ni los resultados de precisión de esos estudios.

### 5.5 Justificación de los cortes 30, 14 y 7 días

- **30 días:** ofrece mayor anticipación y tiempo para revisar iniciativas.
- **14 días:** permite actualizar la trayectoria con más información.
- **7 días:** muestra un estado cercano al inicio de la salida.

Existe una tensión entre anticipación y precisión: una estimación cercana puede tener más información, pero deja menos tiempo para actuar.

### 5.6 Cómo explicar la Tabla 3

La Tabla 3 resume tres preguntas para cada fuente:

1. ¿qué conocimiento aporta?;
2. ¿cómo se adapta al caso?;
3. ¿qué elemento no puede transferirse?

No es necesario leer las seis filas. Conviene explicar dos ejemplos y cerrar con esta idea:

> Los antecedentes no se utilizan para copiar una solución. Se utilizan para seleccionar principios metodológicos y declarar los límites de su transferencia.

## 6. Marco teórico conceptual

### 6.1 Planificación de salidas turísticas

En la investigación, planificar no significa solamente fijar una fecha o consultar reservas. Significa preparar decisiones antes de la salida mediante:

- una prioridad;
- resultados medibles;
- señales tempranas;
- iniciativas;
- responsables;
- momentos de revisión;
- aprendizaje posterior.

La salida turística es una unidad de coordinación porque reúne oferta, fechas, capacidad, reservas, turistas, pagos y recursos.

### 6.2 Diferencia entre dato, información y evidencia

| Nivel | Ejemplo | Qué añade |
|---|---|---|
| Dato | Fecha de una reserva | Registro elemental. |
| Información | Turistas confirmados a 14 días | Regla, agrupación y contexto. |
| Evidencia | Ocupación a 14 días con procedencia, calidad y advertencias | Base interpretable para revisar una decisión. |

Una ocupación de 50 % no significa lo mismo a treinta días que a un día del inicio. Por eso todo valor debe acompañarse de fecha, contexto y límites.

### 6.3 Métrica, KPI y KR

- **Métrica:** cuantifica una característica, como número de reservas.
- **KPI:** selecciona una medida especialmente relevante para monitorear una condición.
- **KR:** expresa un cambio esperado mediante métrica, línea base, meta y plazo.

Ejemplo:

```text
Métrica: cantidad de turistas confirmados.
KPI: porcentaje de ocupación de las salidas.
KR: aumentar de una línea base a una meta el porcentaje
    de salidas que alcanza el mínimo antes de 14 días.
```

El KPI monitorea. El KR define el cambio que debe lograrse durante un periodo.

### 6.4 Objetivo y resultado clave

El objetivo expresa una dirección cualitativa, significativa y comprensible. El resultado clave demuestra el avance mediante evidencia medible.

Un KR puede organizarse con:

```text
Verbo de cambio + métrica + línea base + meta + plazo
```

Un KR no es una tarea. Construir una pantalla, configurar un algoritmo o ejecutar una campaña son entregables o iniciativas. El resultado debe expresar el cambio que esas acciones buscan producir.

### 6.5 Iniciativas como hipótesis

Una iniciativa es una acción que se intenta para influir en un resultado clave. Puede completarse y aun así no generar el cambio esperado.

Ejemplo:

> Ejecutar una promoción es una iniciativa. El aumento de ocupación observado después de la acción es la evidencia que permite evaluar si la hipótesis funcionó.

Por ello, cada iniciativa debe relacionarse con uno o varios KR, tener responsable, plazo, verificación e interdependencias. Si la evidencia no muestra contribución, puede ajustarse o abandonarse sin cambiar el objetivo prioritario.

### 6.6 Check-ins y retrospectiva

El modelo adopta:

- ciclo trimestral;
- check-ins semanales;
- retrospectiva al finalizar el ciclo.

En cada check-in se revisan:

- valor actual del KR;
- nivel de confianza;
- evidencia disponible;
- obstáculos;
- situación de las iniciativas;
- persona responsable;
- siguiente acción.

La retrospectiva compara línea base, meta y resultado, revisa las hipótesis y registra aprendizajes. No modifica cifras para aparentar éxito.

### 6.7 Analítica descriptiva y predictiva

- **Descriptiva:** responde qué ocurrió y cuál es el estado actual.
- **Predictiva:** estima un resultado que aún no fue observado.

La descriptiva establece líneas base y trayectorias. La predictiva añade una señal anticipada. Ambas aportan evidencia a los resultados clave y a la revisión de iniciativas.

### 6.8 Cómo explicar la Tabla 4

La Tabla 4 evita seis confusiones:

- objetivo no es una cifra;
- KR no es una tarea;
- KPI no es cualquier métrica;
- iniciativa terminada no significa resultado alcanzado;
- check-in no es actualizar porcentajes por rutina;
- predicción no es certeza ni decisión automática.

Puede resumirse con esta frase:

> Cada elemento responde una pregunta diferente y cumple una función distinta dentro del modelo.

## 7. Marco teórico específico

### 7.1 Función de esta sección

El marco específico convierte conceptos generales en reglas aplicables a la salida turística. Define qué se contará, en qué momento, con qué fórmula y bajo qué limitaciones.

### 7.2 Salida turística como unidad de análisis

Una salida es la realización fechada de un paquete con capacidad, reservas, turistas y pagos asociados.

Para analítica descriptiva se obtiene información agregada por salida. Para predicción, cada salida puede generar observaciones en tres cortes: 30, 14 y 7 días antes de su inicio.

Esta granularidad evita mezclar una reserva individual con el resultado final de toda una salida.

### 7.3 Reserva, turista y demanda final

Los conceptos no son equivalentes:

- una reserva es una transacción o intención sujeta a estado;
- una reserva puede incluir varias personas;
- un turista es una persona asociada a una reserva;
- la demanda final se define mediante turistas vinculados a reservas no canceladas.

La variable objetivo es:

```text
Turistas finales por salida =
conteo de turistas asociados a reservas no canceladas
al cierre de la salida
```

Ese valor se observa al final. No puede utilizarse como dato explicativo en un corte anterior.

### 7.4 Capacidad y ocupación

La ocupación observada se calcula como:

```text
Ocupación observada (%) =
turistas no cancelados ÷ capacidad válida × 100
```

La ocupación esperada utiliza turistas estimados:

```text
Ocupación esperada (%) =
turistas finales estimados ÷ capacidad válida × 100
```

La capacidad debe ser positiva. Si es nula, inexistente o inválida, no debe mostrarse un porcentaje engañoso. Si la ocupación supera 100 %, el valor no se oculta ni se recorta: se presenta como una condición que requiere revisión.

### 7.5 Curva de reservas y ritmo

La curva de reservas muestra cómo se acumula la demanda mientras se acerca la fecha de la salida. El ritmo indica cuánto cambia la demanda entre dos momentos comparables.

Un ritmo bajo puede generar una señal de revisión, pero no demuestra por sí mismo la causa. La explicación debe evitar afirmar que una disminución fue causada necesariamente por precio, promoción u otro factor no medido.

### 7.6 Fotografía temporal de cada corte

Para una salida que comienza en una fecha `t`, se observan:

```text
t − 30 días
t − 14 días
t − 7 días
```

En cada fotografía solo pueden incluirse datos que existían hasta ese momento: demanda acumulada, capacidad, anticipación, ritmo, paquete, destino y calendario.

### 7.7 Fuga de información

Existe fuga de información cuando el modelo utiliza datos futuros que no estaban disponibles en el momento de la decisión simulada.

Ejemplos:

- utilizar el número final de turistas como predictor;
- incluir pagos realizados después del corte;
- utilizar el estado final de la reserva antes de conocerlo;
- calcular una variable con todo el periodo y aplicarla a un corte anterior.

La fuga produce una precisión artificial que no podría reproducirse en uso real.

### 7.8 Partición temporal

La evaluación debe respetar el orden del tiempo:

- las salidas más antiguas se utilizan para aprendizaje;
- las posteriores se utilizan para validación y evaluación;
- los cortes de una misma salida no deben repartirse aleatoriamente entre etapas incompatibles.

Esta regla reproduce mejor la situación real: aprender con el pasado y estimar salidas futuras.

### 7.9 Línea base y modelos candidatos

Primero se utiliza una línea base sencilla. Después pueden compararse modelos de complejidad controlada, como regresión regularizada o árboles.

Un modelo complejo solo se justifica si mejora de manera verificable la línea base y conserva interpretación y estabilidad suficientes. La novedad del algoritmo no es un criterio de selección.

### 7.10 Error absoluto medio

La métrica principal es el error absoluto medio:

```text
MAE = promedio de la diferencia absoluta
entre turistas observados y turistas estimados
```

Si el MAE es 2, significa que el método se desvía, en promedio, aproximadamente dos turistas respecto del valor observado. No significa que todas las estimaciones fallen exactamente por dos turistas.

El MAE debe informarse por horizonte porque el error puede cambiar entre 30, 14 y 7 días.

### 7.11 Incertidumbre y suficiencia

Una estimación debe mostrar:

- fecha de cálculo;
- horizonte;
- demanda acumulada;
- valor estimado;
- error histórico;
- advertencias y suficiencia de información.

Cuando no existe historia suficiente o los datos son inválidos, es preferible declarar la limitación antes que completar la pantalla con una cifra engañosa.

### 7.12 Decisión humana

Un pronóstico bajo puede motivar la revisión de iniciativas o la búsqueda de información adicional. No activa automáticamente promociones, cambios de capacidad, reprogramaciones o cancelaciones.

La persona responsable incorpora además información que podría no estar registrada, como condiciones climáticas, disponibilidad de proveedores o compromisos comerciales.

### 7.13 Integración entre OKR y analítica

La cadena central del modelo es:

```text
Problema de planificación
→ objetivo prioritario
→ resultados clave
→ KPI y predicción como evidencia
→ iniciativas priorizadas
→ check-in y decisión
→ retrospectiva y aprendizaje
```

Los KPI establecen línea base y avance. La predicción añade anticipación. Las iniciativas intentan mover el resultado. El check-in interpreta la evidencia y registra una decisión. La retrospectiva captura el aprendizaje.

### 7.14 Calidad, privacidad y reproducibilidad

La calidad incluye:

- referencias válidas;
- fechas normalizadas;
- estados conocidos;
- capacidad positiva;
- ausencia de duplicados;
- consistencia entre reservas, turistas y pagos;
- fórmulas y reglas de inclusión documentadas.

La reproducibilidad exige conservar configuración, versión, fecha de corte y trazabilidad. La privacidad se protege mostrando resultados agregados y evitando que la interfaz descargue registros personales innecesarios.

## 8. Marco normativo

### 8.1 Función dentro de la investigación

El marco normativo confirma que el contexto y la unidad seleccionada son compatibles con las funciones de una operadora boliviana. No constituye una auditoría legal de una empresa real.

### 8.2 Ley General de Turismo N.º 292

La ley:

- reconoce el turismo como actividad económica estratégica;
- promueve su desarrollo sustentable;
- relaciona planificación con información y estadísticas;
- reconoce a prestadores de servicios turísticos;
- protege el cumplimiento de condiciones ofrecidas a los turistas.

La ley no exige usar OKR, KPI o predicción. Solo respalda la pertinencia de estudiar información y planificación turística.

### 8.3 Reglamento de empresas de viajes y turismo

El reglamento caracteriza a las operadoras como empresas que organizan paquetes, circuitos, itinerarios, transporte, hospedaje, alimentación, guías y servicios complementarios.

Esto justifica analizar la salida como punto de convergencia entre oferta, demanda y preparación. La monografía no evalúa el registro ni el cumplimiento documental de una operadora real.

### 8.4 Implicaciones para el diseño

El modelo considera tres implicaciones:

1. no ocultar incertidumbre relevante ni contradecir condiciones ofrecidas;
2. reconocer la coordinación de recursos propios y de terceros;
3. aplicar finalidad, minimización y presentación agregada de los datos.

El marco normativo no autoriza decisiones automáticas ni valida por sí mismo los indicadores seleccionados.

## 9. Modelo conceptual integrado

### 9.1 Las cinco capas

| Capa | Contenido | Función |
|---|---|---|
| Contexto | Operadora, paquetes, salidas y restricciones | Delimitar unidad y alcance. |
| Datos | Reservas, turistas, capacidad, pagos y fechas | Proporcionar registros controlados. |
| Analítica | KPI, tendencias, ocupación y estimaciones | Convertir datos en evidencia. |
| Planificación OKR | Objetivo, KR, iniciativas y responsables | Organizar el cambio y las acciones. |
| Aprendizaje | Check-ins, decisiones y retrospectiva | Ajustar iniciativas y conservar aprendizaje. |

La aplicación web atraviesa estas capas como mecanismo de acceso y trazabilidad, pero no reemplaza ninguna de ellas.

### 9.2 Cómo explicar la Tabla 5

La tabla muestra que el modelo no es solamente tecnológico. Cada capa produce algo necesario para la siguiente:

```text
El contexto delimita.
Los datos registran.
La analítica interpreta.
OKR organiza.
El ciclo aprende.
```

### 9.3 Proposición central

La frase más importante para cerrar el modelo es:

> OKR organiza el cambio y la analítica informa su seguimiento. Ninguno de los dos componentes es suficiente por separado para la propuesta planteada.

## 10. Cierre sugerido del capítulo

> El Capítulo II estableció que la analítica turística puede integrar reportes, KPI, tendencias y pronósticos, pero necesita criterios de uso y conexión con las decisiones. Los antecedentes predictivos muestran que ningún método es universalmente superior y que el horizonte temporal debe respetarse. El marco conceptual diferenció objetivo, KR, KPI, iniciativa, check-in y predicción. El marco específico definió salida, demanda final, ocupación, cortes, fuga de información, MAE, incertidumbre y decisión humana. Finalmente, el marco normativo confirmó la pertinencia de la planificación y la información dentro de la actividad turística boliviana. Estos fundamentos permiten que el Capítulo III establezca el procedimiento metodológico de la investigación.

## 11. Guion para una exposición de 10 a 12 minutos

### Minuto 1 — Conexión con el Capítulo I

Recordar el problema y explicar que el marco teórico fundamenta la solución.

### Minutos 2 y 3 — Antecedentes de analítica

Explicar que la analítica turística no es solo visualización y que necesita integración con decisiones, usuarios, calidad y procesos.

### Minutos 4 y 5 — Pronóstico y curvas de reserva

Explicar que no existe un método universal, que la complejidad debe adaptarse a los datos y que se adoptan cortes de 30, 14 y 7 días.

### Minutos 6 y 7 — Conceptos OKR

Diferenciar objetivo, KR, KPI, iniciativa, check-in y retrospectiva. Utilizar un ejemplo de ocupación.

### Minutos 8 y 9 — Reglas predictivas

Explicar unidad de análisis, demanda final, ocupación, fuga de información, partición temporal, línea base y MAE.

### Minuto 10 — Decisión humana, calidad y privacidad

Aclarar que la predicción es evidencia, no decisión automática, y que los datos deben ser reproducibles y agregados.

### Minuto 11 — Marco normativo

Indicar que la normativa confirma la pertinencia de la planificación y las funciones de la operadora, pero no exige OKR ni predicción.

### Minuto 12 — Modelo integrado

Presentar las cinco capas y cerrar con la frase: “OKR organiza el cambio y la analítica informa su seguimiento”.

## 12. Versión breve para explicar en dos minutos

> El Capítulo II fundamenta el modelo propuesto mediante antecedentes de inteligencia de negocios, analítica y pronóstico turístico. Los estudios revisados muestran que la analítica no se limita a crear gráficos y que ningún método predictivo es universalmente superior. Por eso la solución conecta los indicadores con decisiones concretas, compara modelos con una línea base y respeta los momentos en que la información estaba disponible.
>
> En el marco conceptual se diferencian objetivo, resultado clave, KPI e iniciativa. El objetivo expresa la dirección; el KR demuestra el avance; el KPI monitorea una condición; y la iniciativa es una hipótesis de acción. Los check-ins semanales y la retrospectiva permiten ajustar iniciativas y registrar aprendizaje.
>
> En el marco específico, la unidad de análisis es la salida turística. La demanda final se define como turistas asociados a reservas no canceladas. Se estudian cortes de 30, 14 y 7 días, se evita utilizar información futura y se evalúa el error mediante MAE. La estimación siempre conserva incertidumbre y no toma decisiones automáticamente. El modelo se organiza en cinco capas: contexto, datos, analítica, planificación OKR y aprendizaje. En síntesis, OKR organiza el cambio y la analítica aporta la evidencia para seguirlo.

## 13. Preguntas probables y respuestas sugeridas

### ¿Por qué se utilizaron antecedentes hoteleros si el caso es una operadora?

Porque ambos contextos comparten una demanda que se acumula antes de una fecha de servicio. Se transfieren principios temporales, como las curvas de reserva y los cortes previos, pero no se trasladan las reglas de habitaciones ni los resultados de precisión hoteleros.

### ¿Por qué no se eligió directamente un modelo avanzado?

Porque la literatura muestra que ningún algoritmo es superior en todos los contextos. La selección debe depender del volumen, la estructura, el horizonte y la calidad de los datos, y debe compararse con una línea base sencilla.

### ¿Cuál es la diferencia entre KPI y KR?

El KPI monitorea una condición relevante. El KR define el cambio esperado sobre una medida, con línea base, meta y plazo. Un KPI puede aportar evidencia a un KR.

### ¿Una iniciativa completada significa que el OKR fue alcanzado?

No. La iniciativa es una hipótesis de acción. Su ejecución debe compararse con la evolución del resultado clave para conocer si contribuyó al cambio esperado.

### ¿Qué es un check-in?

Es una revisión periódica del avance, evidencia, confianza, obstáculos e iniciativas. Su finalidad es decidir qué mantener o ajustar, no actualizar porcentajes de manera rutinaria.

### ¿Qué se entiende por demanda final?

La cantidad de turistas asociados a reservas no canceladas al cierre de cada salida.

### ¿Por qué una reserva no equivale a un turista?

Porque una sola reserva puede incluir varias personas. Para medir demanda y ocupación se necesita contar turistas, aplicando además las reglas de estado de la reserva.

### ¿Qué es fuga de información?

Es utilizar para una estimación un dato futuro que no estaba disponible en la fecha simulada de decisión. Esto genera una precisión artificial que no podría reproducirse realmente.

### ¿Qué significa MAE?

Es el error absoluto medio. Expresa, en turistas, cuánto se desvía en promedio la estimación respecto del valor observado. No significa que todas las predicciones fallen exactamente por esa cantidad.

### ¿Por qué no se divide aleatoriamente el conjunto de datos?

Porque se busca reproducir una situación temporal: aprender con salidas anteriores y evaluar con salidas posteriores. Una división aleatoria podría mezclar información del futuro con el pasado.

### ¿La Ley N.º 292 exige implementar OKR?

No. La ley respalda la importancia de la planificación, la información y las estadísticas turísticas. La elección de OKR y de los indicadores se justifica mediante el problema y el diseño académico.

### ¿Cuál es el aporte propio frente a los antecedentes?

La integración de los principios revisados dentro de un modelo de planificación por salida que conecta problema, objetivo, resultados clave, KPI, predicción, iniciativas, check-ins y retrospectiva.

## 14. Errores que deben evitarse

- Enumerar autores sin explicar su aporte al modelo.
- Afirmar que los antecedentes demuestran mejoras en una operadora boliviana.
- Tratar hotelería y salidas turísticas como contextos idénticos.
- Decir que un algoritmo avanzado siempre es mejor.
- Confundir métrica, KPI y KR.
- Presentar una iniciativa terminada como un resultado alcanzado.
- Decir que el check-in consiste únicamente en actualizar porcentajes.
- Confundir reserva con turista.
- Calcular ocupación con capacidad inválida.
- Ocultar una ocupación superior a 100 % en vez de revisarla.
- Utilizar información futura en un corte predictivo.
- Interpretar MAE como intervalo probabilístico o garantía.
- Decir que la predicción decide cancelar una salida.
- Afirmar que la normativa exige OKR o analítica predictiva.
- Presentar la aplicación web como sustituto del modelo de planificación.

## 15. Frases de transición

- **De antecedentes a conceptos:** “Los antecedentes muestran qué capacidades son útiles; ahora corresponde precisar cómo se relacionan dentro del modelo”.
- **De KPI a OKR:** “Medir una condición no es suficiente; el resultado clave debe indicar qué cambio se espera, desde qué línea base y en qué plazo”.
- **De OKR a analítica:** “Definido el cambio esperado, se necesita evidencia para conocer si realmente está ocurriendo”.
- **Del marco conceptual al específico:** “Los conceptos generales deben convertirse en reglas concretas para cada salida turística”.
- **De ocupación a predicción:** “La ocupación describe el estado observado; la predicción introduce una estimación del resultado futuro”.
- **De predicción a decisión humana:** “La estimación aporta una señal, pero la interpretación y la decisión permanecen en la persona responsable”.
- **Del marco específico al normativo:** “Además de ser coherente analíticamente, el modelo debe respetar el contexto y las funciones reconocidas para una operadora”.
- **Del marco normativo al modelo integrado:** “Con estos fundamentos es posible organizar la propuesta en capas relacionadas”.

## 16. Tarjeta mental del capítulo

```text
La analítica no es solo gráficos.
Ningún algoritmo es universalmente superior.
30 días anticipa; 14 y 7 actualizan.
Objetivo orienta; KR demuestra; KPI monitorea.
La iniciativa es una hipótesis.
El check-in revisa y decide ajustes.
La salida es la unidad de análisis.
Reserva no equivale a turista.
La fuga usa información futura y debe evitarse.
MAE expresa error promedio en turistas.
La predicción informa; la persona decide.
La normativa contextualiza, no impone OKR.
OKR organiza el cambio; la analítica informa su seguimiento.
```

