# Capítulo I — Introducción y antecedentes del tema de investigación

Este capítulo delimita el problema que orienta la monografía y explica por qué la propuesta se centra en un modelo de planificación, no en la construcción aislada de una aplicación. Primero se presentan los antecedentes normativos, analíticos y de gestión; después se caracteriza el caso simulado y su proceso actual; finalmente se formulan el problema, la pregunta, los objetivos, la justificación y el alcance. La distinción entre hechos verificables, supuestos de diseño y resultados esperados se mantiene durante todo el capítulo.

## 1.1 Antecedentes del tema

La planificación de una salida turística exige coordinar decisiones antes de su fecha de inicio. La operadora necesita reconocer qué producto se ofrecerá, cuánta capacidad existe, cómo progresa la demanda, qué recursos deben confirmarse y qué acciones conviene revisar cuando el comportamiento observado se aparta de lo esperado. Registrar reservas, turistas, paquetes, fechas y pagos permite operar el servicio, pero no garantiza que esos datos se conviertan en prioridades, resultados medibles ni aprendizaje periódico.

### 1.1.1 Contexto turístico y normativo

En Bolivia, la Ley General de Turismo reconoce al turismo como una actividad económica estratégica y establece que debe desarrollarse de manera sustentable. Entre sus objetivos se encuentra fortalecer la capacidad de planificación sobre la base de sistemas de información y estadísticas del sector. La misma norma incluye a las empresas operadoras de turismo receptivo entre los prestadores de servicios turísticos y vincula la actividad con requisitos de registro, autorización, información y adecuada prestación del servicio (Estado Plurinacional de Bolivia, 2012). Este marco no prescribe un modelo particular para programar salidas, pero confirma que la información y la planificación son componentes pertinentes de la gestión turística.

El reglamento boliviano aplicable a empresas de viajes y turismo establece que las operadoras organizan y ofertan paquetes, circuitos y servicios para el mercado receptivo e interno, además de coordinar servicios propios o de terceros (Ministerio de Culturas y Turismo, s. f.). La salida turística programada constituye, en esta investigación, la unidad donde convergen esas decisiones de demanda y preparación. Cada salida relaciona un paquete, un destino, un intervalo de fechas, una capacidad, reservas, turistas y pagos. Esta delimitación permite evitar dos extremos: estudiar el turismo nacional como un fenómeno demasiado amplio o reducir el problema a una pantalla de reportes. El interés se concentra en cómo una operadora puede organizar evidencia disponible antes de cada salida para formular prioridades, revisar resultados y ajustar iniciativas.

### 1.1.2 Analítica de datos aplicada al turismo

La literatura reciente muestra que la inteligencia de negocios y la analítica pueden integrar datos dispersos, mejorar la visibilidad de patrones y apoyar decisiones en organizaciones turísticas. Jiménez-Partearroyo et al. (2024) destacan que la analítica de negocios en turismo no se limita a producir visualizaciones: su valor depende de cómo la información se incorpora en procesos de decisión y capacidades organizacionales. Esta observación es relevante para el caso porque un indicador de ocupación o una predicción carece de utilidad práctica si no existe una regla para interpretarlo, una persona responsable y un momento de revisión.

La anticipación también es fundamental en problemas donde la demanda se acumula antes de la prestación del servicio. Viverit et al. (2023) analizaron curvas de reserva hotelera en distintos horizontes previos a la llegada y mostraron que los patrones y la información disponible cambian a medida que se aproxima la fecha. Aunque una estancia hotelera no equivale a una salida turística, la transferencia metodológica resulta pertinente: la predicción debe respetar el momento en que cada dato era conocido y evaluar cortes comparables. Por ello, esta investigación define estimaciones de turistas finales no cancelados a 30, 14 y 7 días antes del inicio, con 30 días como horizonte principal de anticipación.

La analítica descriptiva y la predictiva cumplen funciones diferentes y complementarias. La primera resume el estado y la trayectoria de las salidas mediante indicadores como reservas, turistas, capacidad, ocupación, anticipación, ingresos y pagos. La segunda estima una cantidad futura condicionada por la información disponible en cada corte. Ninguna sustituye la decisión humana: ambas aportan evidencia que debe interpretarse junto con restricciones operativas, calidad de datos e incertidumbre.

### 1.1.3 OKR como marco de planificación y aprendizaje

El material oficial del módulo de Gestión Tecnológica del Diplomado en Gestión Industrial y Analítica de Datos diferencia cuatro elementos: el objetivo expresa el cambio prioritario; el resultado clave demuestra el avance mediante una medida; el KPI monitorea una condición relevante; y la iniciativa representa una acción que puede contribuir al resultado. Esta separación evita confundir actividad con logro. También plantea un ciclo que comprende planificación, diseño, operación, check-ins y retrospectiva, con capacidad de ajustar iniciativas cuando la evidencia no muestra el efecto esperado (Diplomado en Gestión Industrial y Analítica de Datos, 2026).

Schett (2026) presenta OKR como un marco que necesita contexto estratégico, formulación disciplinada, conversaciones periódicas y aprendizaje, no solamente una lista de metas. Esta perspectiva coincide con el uso propuesto en la monografía: OKR constituye la base del modelo que conecta una prioridad de planificación con resultados medibles, iniciativas, responsables y revisiones. La analítica proporciona líneas base, señales y estimaciones; el marco OKR organiza cómo se utilizan durante el ciclo.

La relación adoptada puede resumirse de la siguiente manera: el problema define la prioridad; el objetivo describe el cambio buscado; los resultados clave establecen cómo observar el avance; los KPI y las predicciones aportan evidencia; las iniciativas expresan hipótesis de acción; y los check-ins permiten decidir si se mantienen, modifican o abandonan. La retrospectiva cierra el ciclo y registra aprendizajes para la siguiente planificación.

## 1.2 Caracterización del caso de estudio

El caso representa una operadora de turismo dentro del contexto normativo boliviano. No corresponde a una empresa identificada, no incluye entrevistas ni observación organizacional y no atribuye sus resultados a personal real. Se apoya en una aplicación transaccional desarrollada por el autor y en una base de datos ficticia generada de forma reproducible. Esta elección permite diseñar y demostrar el modelo sin exponer datos personales ni afirmar impactos empresariales inexistentes.

### 1.2.1 Evidencia disponible y supuestos controlados

La evidencia disponible comprende la estructura de la aplicación web, las reglas de cálculo, las comprobaciones funcionales y una base de datos ficticia y reproducible. El conjunto abarca del 1 de enero de 2024 al 31 de diciembre de 2026; la fecha de corte de información histórica se fija en el 13 de noviembre de 2026. Los eventos posteriores a esa fecha se utilizan únicamente como escenarios prospectivos.

La orientación estratégica del caso es un supuesto de diseño, no el resultado de entrevistas con directivos. Se asume que la operadora busca ofrecer salidas confiables y sostenibles mediante una coordinación anticipada entre demanda, capacidad y recursos. Del mismo modo, se asume un modelo de negocio basado en organizar y comercializar paquetes y salidas para turistas, coordinando prestadores y recursos necesarios. Estos supuestos se utilizan únicamente para demostrar por qué la planificación requiere prioridades, evidencia, responsables y ciclos de revisión; no pretenden describir una empresa real.

**Tabla 1. Evidencias y límites del caso de estudio**

| Elemento | Estado verificable | Uso autorizado | Límite |
|---|---|---|---|
| Aplicación transaccional | Implementada y funcional | Caracterizar registros y proceso AS-IS | No demuestra madurez organizacional |
| Base de datos | Simulada, reproducible y probada técnicamente | Construir líneas base, escenarios y demostraciones | No representa comportamiento de clientes reales |
| Analítica descriptiva y predictiva | Implementada y probada técnicamente con datos ficticios | Aportar evidencia al modelo de planificación | No equivale a validación empresarial |
| Componente predictivo | Implementado y probado técnicamente con datos ficticios | Estimar turistas y probabilidad de alcanzar el mínimo | No equivale a precisión empresarial real |
| Estrategia y modelo de negocio | Supuestos del caso simulado | Orientar el diagnóstico | No proceden de entrevistas ni documentos empresariales |
| Modelo OKR | Diseñado en esta investigación | Organizar prioridad, resultados, iniciativas y aprendizaje | No constituye implantación organizacional |

*Nota.* Elaboración propia con base en el diseño de la investigación y la evidencia técnica registrada en el proyecto.

### 1.2.2 Proceso actual de planificación (AS-IS)

El proceso actual se infiere de las funciones transaccionales y de la estructura de datos, no de la observación de trabajadores. Primero se registran paquetes, destinos y rangos de fecha; después se crean reservas, se asocian turistas y se registran pagos. Las consultas permiten conocer elementos individuales y algunos reportes básicos, pero el flujo no formaliza una prioridad trimestral, resultados clave, responsables de iniciativas, check-ins semanales ni retrospectiva.

La aplicación puede responder preguntas operativas como qué turistas o reservas están registrados. Sin embargo, el proceso AS-IS no integra en una misma secuencia la ocupación esperada, el ritmo de reservas, la suficiencia de capacidad, la anticipación de las decisiones y un pronóstico de demanda. Tampoco vincula esas señales con hipótesis de acción revisables. La brecha, por tanto, no consiste en ausencia absoluta de datos, sino en la falta de un modelo que transforme datos transaccionales en una práctica sistemática de planificación y aprendizaje.

### 1.2.3 Diagnóstico estratégico acotado

La estrategia y el modelo de negocio se utilizan aquí como instrumentos diagnósticos. Bajo el supuesto de que la operadora compite mediante salidas confiables, adecuadas a la demanda y coordinadas con recursos disponibles, aparecen cinco necesidades: decidir qué salidas priorizar, conocer el estado de su demanda, anticipar desviaciones, coordinar iniciativas y verificar resultados. Cuando estas capacidades no están articuladas, la organización puede disponer de registros sin contar con una dirección compartida para utilizarlos.

Este diagnóstico no obliga a formular múltiples OKR corporativos ni a reproducir todas las áreas de una empresa. Para conservar el foco, la investigación plantea un objetivo estratégico demostrativo referido a la planificación de salidas. Las dimensiones comercial y operativa se incorporan como contribuciones internas cuando ayudan a mover sus resultados clave. Así, una iniciativa comercial para estimular reservas o una iniciativa operativa para confirmar capacidad son medios coordinados, no problemas de investigación independientes.

## 1.3 Análisis del problema

El análisis organiza causas, problema central y efectos sin atribuir causalidad empírica a una empresa real. Las relaciones representan hipótesis diagnósticas derivadas del proceso AS-IS, las condiciones de información y el marco de planificación seleccionado. Su función es mostrar qué elementos deberá atender el modelo y qué afirmaciones deberán comprobarse mediante evidencia simulada y trazabilidad.

### 1.3.1 Árbol de problemas

El árbol de problemas sitúa como núcleo la dificultad para planificar salidas turísticas de manera anticipada, coordinada y basada en evidencia. La lectura comienza con causas raíz relacionadas con objetivos, medición, uso de datos, seguimiento y aprendizaje; estas explican tres causas directas: prioridades no traducidas en resultados medibles, aprovechamiento insuficiente de los datos disponibles y ausencia de una dinámica formal de revisión. Por encima del problema se distinguen efectos directos —decisiones tardías, desajustes entre demanda, capacidad y recursos, e iniciativas con seguimiento insuficiente— y efectos finales vinculados con anticipación de riesgos, uso oportuno de recursos y aprendizaje entre ciclos. Las relaciones son hipótesis diagnósticas del caso y no impactos empresariales medidos.

![Figura 1. Árbol de problemas de la planificación de salidas turísticas](figuras/figura-01-arbol-problemas.svg)

*Nota.* Elaboración propia. Las relaciones son hipótesis del caso simulado y no resultados causales observados en una empresa.

### 1.3.2 Diagrama de Ishikawa

El Ishikawa complementa la secuencia del árbol mediante seis dimensiones causales. Dirección y prioridad reúne objetivo compartido, resultados medibles y criterios de decisión; método de planificación incorpora la relación entre KR, KPI, iniciativas, cadencia y retrospectiva; datos considera dispersión, fórmulas, líneas base y reglas temporales; analítica examina indicadores, tendencias, estimaciones y comunicación de límites; coordinación y seguimiento aborda responsables, revisiones y registro de decisiones; y tecnología y gobierno agrupa integración, calidad, privacidad, acceso y procedencia. Esta clasificación profundiza las causas sin convertirlas en hechos causales demostrados.

![Figura 2. Ishikawa de causas de la dificultad de planificación](figuras/figura-02-ishikawa.svg)

*Nota.* Elaboración propia. Las categorías ordenan el diagnóstico y no prueban causalidad empresarial.

Ambos diagramas convergen en una idea: la dificultad no se resuelve agregando un tablero aislado. El modelo necesita dirección, medición, anticipación, acción y aprendizaje. La herramienta tecnológica aporta acceso consistente a la evidencia, pero el valor se produce cuando dicha evidencia se relaciona con resultados e iniciativas y se revisa en momentos definidos.

**Tabla 2. Trazabilidad entre causas diagnosticadas y objetivos específicos**

| Causa o necesidad | Respuesta de investigación | Objetivo relacionado |
|---|---|---|
| Información disponible sin caracterización común | Identificar proceso, unidad, calidad, temporalidad y límites de los datos | OE-1 |
| Ausencia de líneas base y seguimiento integrado | Definir indicadores descriptivos reproducibles | OE-2 |
| Prioridad sin resultados, iniciativas ni cadencia | Diseñar la estructura y el ciclo OKR | OE-3 |
| Escasa anticipación de la demanda final | Diseñar predicción por salida en cortes temporales | OE-4 |
| Herramientas y evidencias desconectadas | Integrar y evaluar la coherencia del modelo | OE-5 |

*Nota.* Elaboración propia. La relación expresa la lógica de diseño que será evaluada; no afirma que la solución haya producido mejoras reales.

## 1.4 Planteamiento del problema

Una operadora puede registrar paquetes, salidas, reservas, turistas y pagos sin disponer de un mecanismo que convierta esos registros en una planificación coherente. En el caso simulado, la información existe y puede agregarse, pero no está integrada en un ciclo que establezca una prioridad, defina resultados medibles, anticipe la cantidad final de turistas, asigne iniciativas y capture aprendizaje periódico.

La ausencia de esa integración dificulta reconocer con anticipación qué salidas se apartan de la trayectoria esperada, cómo se relaciona la demanda con la capacidad y qué iniciativas requieren revisión. Las respuestas pueden llegar cuando queda poco tiempo para actuar, apoyarse en indicadores aislados o no registrar la relación entre una acción y el resultado que pretendía modificar. A su vez, sin retrospectiva, el siguiente ciclo no dispone de una síntesis estructurada de decisiones, obstáculos y aprendizajes.

El problema de investigación se formula, por tanto, como la falta de un modelo de planificación de salidas turísticas que articule OKR con analítica descriptiva y predictiva. La solución propuesta deberá mantener la decisión humana, exponer incertidumbre y reconocer la insuficiencia de datos cuando corresponda. Su demostración con datos ficticios permitirá evaluar coherencia y viabilidad técnica, pero no demostrar mejoras comerciales u operativas reales.

## 1.5 Pregunta de investigación

La pregunta delimita el producto académico como un modelo de planificación y ubica OKR y la analítica como componentes relacionados. No pregunta cómo construir una plataforma genérica ni cómo automatizar decisiones.

**¿Cómo diseñar un modelo de planificación de salidas turísticas basado en OKR y apoyado por analítica descriptiva y predictiva para una operadora de turismo?**

## 1.6 Objetivos de la investigación

Los objetivos responden a la secuencia diagnóstico, medición, diseño OKR, predicción e integración. Cada objetivo producirá evidencia verificable y conservará los límites del caso simulado.

### 1.6.1 Objetivo general

Diseñar un modelo de planificación de salidas turísticas basado en OKR y apoyado por analítica descriptiva y predictiva para una operadora de turismo.

### 1.6.2 Objetivos específicos

1. Caracterizar el proceso y las condiciones de información relevantes para la planificación de salidas turísticas en el caso de estudio.
2. Definir indicadores descriptivos que permitan establecer líneas base, monitorear demanda, ocupación y comportamiento de las salidas, y aportar evidencia a los resultados clave.
3. Diseñar la estructura y el ciclo de planificación basado en OKR, incluyendo objetivo, resultados clave, iniciativas, responsables, check-ins semanales y retrospectiva trimestral.
4. Diseñar un componente predictivo que estime la cantidad final de turistas no cancelados y la probabilidad de alcanzar el mínimo final por salida en cortes de 30, 14 y 7 días antes de su inicio, con evaluación temporal y límites de uso explícitos.
5. Integrar y evaluar la coherencia del modelo mediante trazabilidad, escenarios simulados, métricas analíticas y una demostración funcional, sin atribuir validación empresarial real.

## 1.7 Justificación

La investigación se justifica por la necesidad de conectar datos, prioridades y decisiones en una unidad concreta: la salida turística. Su aporte no depende de afirmar impactos inexistentes, sino de producir un modelo trazable que pueda demostrarse y evaluarse con límites explícitos.

### 1.7.1 Justificación práctica

El modelo ofrece una estructura para responder preguntas relevantes antes de una salida: cuál es su nivel de ocupación, cómo evoluciona la demanda, cuántos turistas podrían alcanzarse, qué desviaciones requieren atención y qué iniciativas están asociadas a los resultados. La utilidad práctica reside en ordenar el proceso de planificación y hacer visibles los supuestos de decisión. La aplicación existente reduce el esfuerzo de demostración porque ya gestiona entidades transaccionales, pero no constituye el centro de la contribución.

### 1.7.2 Justificación metodológica

La propuesta integra herramientas que suelen presentarse por separado. OKR establece la prioridad y los cambios medibles; los KPI describen el estado; el componente predictivo aporta anticipación; las iniciativas expresan hipótesis de acción; y los check-ins y la retrospectiva registran decisiones y aprendizaje. La trazabilidad `problema → objetivo → KR → evidencia → iniciativa → revisión` permite auditar si cada elemento cumple una función y evita convertir tareas de desarrollo en resultados empresariales.

### 1.7.3 Justificación tecnológica

La propuesta incorpora una aplicación web de analítica de datos que reúne indicadores, tendencias y estimaciones sin trasladar cálculos innecesarios a la interfaz. La herramienta diferencia ausencia de datos, historia insuficiente, advertencias y errores, y presenta evidencia para el seguimiento del modelo OKR. La interpretación y la decisión permanecen bajo responsabilidad de las personas encargadas de la planificación.

### 1.7.4 Justificación académica y ética

El trabajo aplica contenidos del Diplomado en Gestión Industrial y Analítica de Datos a un caso delimitado, relacionando gestión tecnológica, KPI, OKR, analítica descriptiva y predicción. La utilización de datos simulados protege información personal y permite reproducibilidad, aunque impone un límite central: los patrones obtenidos no pueden generalizarse a turistas o empresas reales. La monografía documentará procedencia, transformación, fecha de corte e incertidumbre, y presentará la insuficiencia de información como un resultado válido.

## 1.8 Alcance y delimitación

El alcance comprende el diseño completo del modelo y una demostración técnica proporcional a la evidencia disponible. Las delimitaciones siguientes evitan ampliar el trabajo hacia una implantación organizacional o una plataforma genérica.

### 1.8.1 Delimitación temática

El estudio aborda la planificación de salidas turísticas mediante un objetivo OKR demostrativo, resultados clave, KPI, iniciativas, responsables, check-ins y retrospectiva. Incluye analítica descriptiva y un componente predictivo para estimar turistas finales y la probabilidad de alcanzar el mínimo final. No evalúa desempeño individual, remuneración, cultura organizacional completa ni adopción corporativa integral de OKR.

### 1.8.2 Delimitación espacial y organizacional

El contexto es una operadora de turismo sujeta al marco normativo boliviano, representada como caso simulado. No se identifica una empresa, ciudad, oficina ni equipo real. Los roles que aparecen en el modelo son funciones de diseño y no personas observadas.

### 1.8.3 Delimitación temporal

La simulación cubre del 1 de enero de 2024 al 31 de diciembre de 2026. La historia elegible se limita a la información disponible hasta el 13 de noviembre de 2026. Para demostrar un ciclo completo, se utiliza el Q3 2026, del 1 de julio al 30 de septiembre, con línea base de enero de 2024 a junio de 2026. El periodo del 1 de octubre al 13 de noviembre se trata como seguimiento parcial posterior; las fechas siguientes son únicamente prospectivas.

### 1.8.4 Delimitación analítica y predictiva

La unidad de análisis es cada salida programada. Los indicadores se calculan de forma agregada y sin exponer datos personales. El componente predictivo utiliza dos variables objetivo: la cantidad final de turistas no cancelados y una etiqueta binaria que indica si esa cantidad alcanzó el mínimo final. Los cortes son 30, 14 y 7 días antes del inicio. La evaluación respeta el orden temporal; para la cantidad compara líneas base y modelos mediante el error absoluto medio, mientras que para la probabilidad utiliza métricas de discriminación y calidad probabilística. Si la historia o el mínimo resultan insuficientes, la aplicación web lo informa en lugar de presentar un resultado engañoso.

### 1.8.5 Exclusiones y límites de validez

Quedan fuera del estudio la implantación real de OKR, la atribución causal de mejoras, la automatización de promociones, capacidad o cancelaciones, y la refactorización de componentes técnicos no relacionados. La demostración funcional podrá respaldar que el diseño es técnicamente realizable, pero no probará que una empresa mejoró su desempeño. Las conclusiones se limitarán a la coherencia del modelo, la reproducibilidad de sus cálculos y el comportamiento observado en escenarios simulados.

## 1.9 Síntesis del capítulo

El capítulo estableció que el problema central no es la carencia de una aplicación, sino la falta de un modelo que transforme datos transaccionales en prioridades, resultados, iniciativas y aprendizaje para planificar salidas. El diagnóstico organizó causas mediante un árbol de problemas y un Ishikawa, formuló una pregunta coherente y delimitó cinco objetivos. Sobre esta base, el Capítulo II desarrollará los conceptos y antecedentes necesarios para sustentar el modelo, mientras que el Capítulo III definirá cómo se obtendrá y analizará la evidencia del caso simulado.
