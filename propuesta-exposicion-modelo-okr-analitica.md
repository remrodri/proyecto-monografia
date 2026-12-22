# Propuesta de monografía para exposición

## Título de trabajo

> **Diseño de un modelo de planificación comercial y operativa basado en OKR y apoyado por analítica descriptiva y predictiva para las salidas turísticas de una operadora de turismo**

## 1. Explicación breve de la idea

Una operadora de turismo puede disponer de una aplicación web para registrar paquetes, destinos, fechas de salida, turistas, reservas, pagos y cupos. Sin embargo, registrar estas operaciones no significa que la información se utilice sistemáticamente para planificar las próximas salidas.

La propuesta consiste en diseñar un modelo de planificación comercial y operativa basado en **OKR**. Este modelo permitirá convertir una prioridad de la operadora en objetivos claros, resultados medibles, iniciativas coordinadas y revisiones periódicas. Para realizar el seguimiento con evidencia, se propone incorporar a la aplicación existente un módulo de analítica descriptiva y predictiva.

Por tanto, la aplicación no constituye el centro de la investigación. El centro es la aplicación de OKR a la planificación de salidas turísticas. La analítica y el módulo web funcionan como herramientas para calcular líneas base, observar indicadores, anticipar la demanda y revisar si las iniciativas producen el cambio esperado.

## 2. Situación problemática

La planificación de una salida turística requiere tomar decisiones comerciales y operativas antes de conocer su demanda final. Por ejemplo, se debe decidir cuándo promocionar una salida, cuántos recursos preparar, si la capacidad disponible resulta adecuada y qué salidas requieren atención prioritaria.

Aunque la operadora registre reservas y turistas, estos datos pueden permanecer limitados a consultas transaccionales o totales históricos. En ese escenario resulta difícil convertir la información en prioridades compartidas, establecer resultados verificables y hacer seguimiento oportuno a las decisiones.

## 3. Problema central

> **Limitaciones en la planificación comercial y operativa de las salidas turísticas debido a la ausencia de objetivos alineados, resultados medibles y evidencia analítica que permita anticipar la demanda y hacer seguimiento a las decisiones.**

Como el trabajo utiliza un caso de estudio con datos ficticios, esta formulación representa una problemática de diseño. No se afirmará que una empresa real presenta necesariamente todas estas deficiencias.

## 4. Dolor que se busca atender

El dolor principal es la dificultad para decidir con anticipación qué salidas requieren acciones comerciales u operativas y comprobar posteriormente si esas acciones contribuyeron al resultado esperado.

Este dolor puede expresarse mediante situaciones como:

- identificación tardía de salidas con baja demanda;
- presión sobre la capacidad detectada demasiado tarde;
- iniciativas comerciales sin una meta medible;
- decisiones operativas basadas principalmente en criterio individual;
- indicadores observados sin conexión con una prioridad;
- acciones completadas sin comprobar su efecto;
- poca coordinación entre las necesidades comerciales y operativas;
- pérdida de los aprendizajes obtenidos entre ciclos de planificación.

Estas situaciones serán tratadas como escenarios y riesgos de planificación, no como resultados medidos en una empresa real.

## 5. Propuesta de solución

La solución se organiza mediante la siguiente secuencia:

```text
Problema de planificación
          ↓
Prioridad estratégica
          ↓
Objetivo y resultados clave
          ↓
Necesidades de información
          ↓
KPI, tendencias y pronóstico
          ↓
Iniciativas comerciales y operativas
          ↓
Check-ins, decisiones y aprendizaje
```

En primer lugar se definirá qué cambio se desea conseguir. Después se establecerán resultados clave con línea base, meta, plazo, fuente y responsable. A partir de esos resultados se determinará qué indicadores y estimaciones necesita la organización. Finalmente, la evidencia analítica servirá para revisar el avance y decidir si las iniciativas deben mantenerse, modificarse o reemplazarse.

## 6. Papel de OKR

OKR será la base del modelo de planificación porque permite diferenciar tres elementos:

| Elemento | Pregunta que responde | Ejemplo conceptual |
|---|---|---|
| Objetivo | ¿Qué cambio queremos conseguir? | Mejorar la planificación anticipada de las salidas turísticas. |
| Resultado clave | ¿Cómo comprobaremos el avance? | Aumentar la proporción de salidas que alcanzan oportunamente su umbral de ocupación. |
| Iniciativa | ¿Qué haremos para mover el resultado? | Ejecutar una campaña segmentada para salidas con ritmo de reservas insuficiente. |

El modelo incluirá de manera acotada:

- un OKR estratégico;
- un OKR táctico comercial;
- un OKR táctico operativo;
- resultados clave con línea base, meta y plazo;
- responsables de seguimiento;
- iniciativas priorizadas;
- indicadores de contrapeso o guardarraíles;
- check-ins periódicos;
- cierre y retrospectiva del ciclo.

No se pretende diseñar un sistema genérico para administrar todos los OKR de una empresa.

## 7. Papel de los KPI

Los KPI permiten observar la salud y el comportamiento continuo de la operación. Algunos podrán utilizarse temporalmente como métricas de un resultado clave cuando exista una prioridad de cambio, una línea base, una meta y un plazo.

Ejemplos de KPI relevantes son:

- tasa de ocupación por salida;
- cantidad de reservas;
- ritmo de reservas;
- anticipación de compra;
- capacidad disponible;
- cancelaciones;
- ingresos asociados a las salidas;
- desviación entre demanda esperada y observada.

Un KPI no será automáticamente un KR. Solo cumplirá esa función cuando mida directamente el cambio definido por el objetivo.

## 8. Papel de la analítica descriptiva

La analítica descriptiva responderá principalmente: **¿qué ocurrió y cómo está evolucionando la situación?**

Permitirá:

- calcular líneas base;
- comparar periodos y salidas;
- analizar ocupación y capacidad;
- observar el ritmo de reservas;
- identificar temporadas y destinos con mayor o menor demanda;
- reconocer salidas que se desvían de la trayectoria esperada;
- aportar evidencia para los check-ins de los OKR.

Los gráficos no se incorporarán solamente porque resulten visualmente atractivos. Cada indicador o visualización deberá responder a una necesidad de planificación o seguimiento.

## 9. Papel de la analítica predictiva

La analítica predictiva responderá: **¿qué podría ocurrir si continúa el comportamiento observado?**

El componente predictivo se limitará inicialmente a estimar la cantidad de turistas esperada por salida en horizontes determinados, por ejemplo, 30, 14 y 7 días antes de la fecha de inicio.

La predicción:

- no se presentará como certeza;
- mostrará su fecha de cálculo y horizonte;
- informará el error conocido del modelo;
- advertirá cuando no existan datos suficientes;
- servirá como evidencia para la decisión humana;
- no reemplazará el criterio de las personas responsables.

Una predicción tampoco será un KR. Será una señal que ayudará a interpretar su trayectoria y anticipar posibles desviaciones.

## 10. Papel de la aplicación web

Se parte del supuesto de que la operadora ya cuenta con una aplicación transaccional que registra información de su actividad. Como parte de la solución se propondrá agregar un módulo independiente de **Analítica**.

Este módulo podría incluir:

- resumen de indicadores comerciales y operativos;
- filtros por periodo, paquete, destino y salida;
- análisis de ocupación y ritmo de reservas;
- pronóstico de turistas esperados;
- evidencia asociada a cada resultado clave;
- estado de avance y desviaciones;
- registro de iniciativas y decisiones de seguimiento;
- información para el cierre y aprendizaje del ciclo.

De esta manera, el módulo web será una herramienta del modelo OKR. Su construcción será una iniciativa o producto tecnológico, pero no se confundirá con el resultado estratégico que se busca alcanzar.

## 11. Ejemplo conceptual

Los valores del siguiente ejemplo serán simulados y no representan resultados de una empresa real.

### Objetivo estratégico

**Fortalecer la planificación de las salidas turísticas mediante decisiones anticipadas, coordinadas y sustentadas en evidencia.**

### Posibles resultados clave

- Incrementar desde la línea base hasta la meta definida la proporción de salidas que alcanzan oportunamente su umbral de ocupación.
- Reducir la proporción de decisiones comerciales u operativas adoptadas fuera del horizonte establecido.
- Mantener las cancelaciones y la presión sobre la capacidad dentro de límites previamente definidos.

### Contribución comercial

El área comercial podría concentrarse en detectar e intervenir oportunamente las salidas cuyo ritmo de reservas se encuentre por debajo de lo esperado. Sus iniciativas podrían ser campañas segmentadas, ajustes de comunicación o revisión de canales. Sus KR medirían cambios en ocupación, conversión o anticipación, no la cantidad de campañas realizadas.

### Contribución operativa

El área operativa podría enfocarse en preparar capacidad, personal y proveedores conforme a la demanda esperada. Sus KR medirían preparación oportuna, reducción de ajustes tardíos o utilización adecuada de capacidad, acompañados de guardarraíles de calidad y carga de trabajo.

## 12. Objetivo general propuesto

> **Diseñar un modelo de planificación comercial y operativa basado en OKR y apoyado por analítica descriptiva y predictiva para las salidas turísticas de una operadora de turismo.**

## 13. Objetivos específicos preliminares

1. Caracterizar las necesidades de priorización, alineación, medición y seguimiento de la planificación comercial y operativa de salidas turísticas mediante revisión documental, análisis del proceso y un caso de estudio simulado.
2. Fundamentar los conceptos de planificación turística, estrategia, KPI, OKR, analítica descriptiva, analítica predictiva y sistemas de apoyo a decisiones pertinentes para la propuesta.
3. Diseñar un modelo de planificación basado en un OKR estratégico y dos OKR tácticos alineados con las funciones comercial y operativa.
4. Definir los indicadores, líneas base, metas, guardarraíles y necesidades de información asociados a los resultados clave.
5. Diseñar los componentes de analítica descriptiva y predictiva necesarios para proporcionar evidencia durante la formulación, seguimiento y cierre del ciclo OKR.
6. Proponer un módulo de analítica integrado a la aplicación web de la operadora como herramienta tecnológica del modelo de planificación.
7. Validar la consistencia del diseño mediante trazabilidad, prototipos y escenarios simulados de decisión.

## 14. Alcance

La propuesta abarcará:

- planificación de salidas turísticas como proceso específico;
- un objetivo estratégico y dos objetivos tácticos;
- formulación de resultados clave e iniciativas;
- alineamiento comercial y operativo;
- responsables, guardarraíles y cadencia de revisión;
- indicadores descriptivos relacionados con los KR;
- un pronóstico principal de turistas esperados por salida;
- diseño del módulo de analítica;
- escenarios simulados de formulación, seguimiento y cierre;
- validación de trazabilidad y consistencia.

## 15. Delimitaciones

La investigación no buscará:

- implantar un programa corporativo completo de OKR;
- demostrar mejoras empresariales reales con datos ficticios;
- automatizar decisiones comerciales u operativas;
- desarrollar una política automática de precios o cancelaciones;
- relacionar el cumplimiento de OKR con remuneraciones;
- cubrir todos los procesos administrativos de una operadora;
- presentar una predicción como certeza;
- atribuir resultados a una empresa real sin evidencia.

## 16. Validación propuesta

La validación se concentrará en la calidad del diseño mediante:

- **trazabilidad:** relación entre problema, objetivo, KR, datos, indicador, iniciativa, interfaz y decisión;
- **consistencia:** correspondencia entre el modelo OKR y las capacidades analíticas propuestas;
- **prototipos:** representación comprensible de la información necesaria;
- **escenarios simulados:** baja demanda, presión sobre capacidad, desviación de un KR y datos insuficientes;
- **pruebas técnicas**, si se implementa el módulo, sin confundir funcionamiento del software con mejora empresarial.

## 17. Aporte diferenciador

La propuesta no se limita a crear un dashboard ni a registrar objetivos. Su aporte consiste en conectar la gestión con la evidencia:

```text
prioridad
   → objetivo
   → resultado clave
   → necesidad de medición
   → KPI y pronóstico
   → iniciativa
   → revisión
   → aprendizaje
```

La estrategia determina qué debe medirse y la analítica ayuda a comprobar si las iniciativas están moviendo los resultados. Esto permite utilizar la tecnología como apoyo a la gestión y no como un fin aislado.

## 18. Viabilidad

La propuesta es viable porque puede desarrollarse por niveles:

1. El modelo OKR y la arquitectura analítica constituyen el aporte académico principal.
2. Los prototipos y escenarios permiten validar el diseño.
3. El módulo web puede implementarse progresivamente como demostración técnica.
4. Si la implementación no se completa, la monografía continúa siendo defendible como diseño.

El uso de un único OKR estratégico, dos OKR tácticos y una variable predictiva principal mantiene el alcance controlado.

## 19. Guion oral de aproximadamente tres minutos

Mi propuesta parte de una situación sencilla: una operadora de turismo puede tener una aplicación para registrar paquetes, destinos, fechas, turistas y reservas, pero eso no significa que utilice esos datos para planificar adecuadamente sus próximas salidas.

Planificar una salida exige tomar decisiones antes de conocer la demanda final. Se debe decidir cuándo promocionarla, cuántos recursos preparar, si la capacidad será suficiente y qué salidas necesitan atención. El problema es que los datos pueden quedarse en registros y reportes históricos, sin convertirse en objetivos compartidos, resultados medibles y decisiones anticipadas.

Por eso propongo diseñar un modelo de planificación comercial y operativa basado en OKR. Los OKR permitirán definir qué cambio se quiere conseguir, cómo se medirá, quién será responsable y qué iniciativas se aplicarán. El modelo se limitará a un objetivo estratégico y dos objetivos tácticos: uno comercial y otro operativo.

Para que el seguimiento no dependa solamente de opiniones, el modelo estará apoyado por analítica descriptiva y predictiva. La analítica descriptiva permitirá calcular líneas base, ocupación, capacidad, ritmo de reservas y comparaciones entre salidas. La analítica predictiva estimará cuántos turistas podrían esperarse en una salida y advertirá cuando los datos no sean suficientes.

Como herramienta tecnológica se propone agregar un módulo de analítica a la aplicación web de la operadora. Este módulo presentará la evidencia necesaria para revisar los resultados clave y decidir si las iniciativas deben mantenerse, modificarse o reemplazarse. La aplicación no tomará decisiones automáticamente y la predicción no se mostrará como certeza.

El aporte principal no será simplemente construir un dashboard. Será conectar las prioridades, los OKR, los indicadores, las predicciones, las iniciativas y el aprendizaje en un mismo modelo de planificación. Debido a que se utilizarán datos ficticios, no se afirmará que una empresa real mejoró sus resultados. La propuesta se validará mediante trazabilidad, prototipos, consistencia técnica y escenarios simulados.

## 20. Versión de treinta segundos

> Una operadora puede registrar reservas y turistas, pero aun así tener dificultades para convertir esos datos en decisiones anticipadas sobre sus salidas. Mi propuesta es diseñar un modelo de planificación comercial y operativa basado en OKR. Los objetivos y resultados clave definirán qué cambios se buscan, mientras la analítica descriptiva y predictiva proporcionará líneas base, indicadores y estimaciones para hacer seguimiento. Como herramienta se agregará un módulo de analítica a la aplicación existente. El aporte no será solo un dashboard, sino la conexión entre prioridades, evidencia, iniciativas y aprendizaje.

## 21. Preguntas probables y respuestas breves

### ¿La monografía trata sobre crear una aplicación?

No principalmente. Trata sobre diseñar un modelo de planificación basado en OKR. El módulo web de analítica será una herramienta tecnológica que proporcionará evidencia para aplicarlo.

### ¿Por qué utilizar OKR?

Porque permite transformar una prioridad en objetivos cualitativos, resultados cuantificables, iniciativas coordinadas y revisiones periódicas. También ayuda a diferenciar las tareas realizadas de los cambios realmente obtenidos.

### ¿Qué función cumple la analítica?

Proporciona líneas base, KPI, tendencias y estimaciones para formular y revisar los resultados clave. No define por sí sola la estrategia ni reemplaza la decisión humana.

### ¿Cuál es la diferencia entre KPI y KR?

El KPI observa continuamente la salud o desempeño de un proceso. Un KR mide un cambio prioritario durante un periodo y debe tener línea base, meta y plazo. Un KPI puede utilizarse como métrica de un KR cuando cumple esas condiciones.

### ¿El módulo será un gestor completo de OKR?

No. Estará especializado en apoyar el modelo de planificación de salidas turísticas y en mostrar la evidencia relacionada con los OKR definidos para ese proceso.

### ¿Cómo se validará si los datos son ficticios?

Se validará la calidad del diseño, su trazabilidad, consistencia, representación mediante prototipos y comportamiento ante escenarios simulados. No se afirmará una mejora empresarial real.

### ¿Qué predicción se realizará?

Se diseñará un modelo para estimar la cantidad de turistas esperada por salida en horizontes definidos. Su desempeño se comparará con una línea base sencilla y se informarán el error y las limitaciones.

### ¿Por qué no basta con mostrar gráficos?

Porque un gráfico informa lo ocurrido, pero no define qué cambio se busca, quién es responsable, qué iniciativa se ejecutará ni cómo se revisará el aprendizaje. OKR aporta esa estructura de gestión.

### ¿Qué hace diferente a la propuesta?

Integra en una misma cadena la prioridad, el objetivo, los resultados clave, los indicadores, la predicción, las iniciativas, la revisión y el aprendizaje.
