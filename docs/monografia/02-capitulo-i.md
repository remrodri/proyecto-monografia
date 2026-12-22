# Capítulo I Introducción y antecedentes del tema de investigación

Este capítulo delimita el contexto de la investigación y construye la relación entre antecedentes, problema, objetivos, justificación y alcance. Su función es establecer por qué la planificación de salidas turísticas requiere información analítica y qué compromete exactamente el diseño propuesto.

## 1.1 Antecedentes

Los antecedentes se organizan en dos niveles complementarios. Primero se revisa el contexto general de la analítica aplicada al turismo; después se examinan estudios específicos de pronóstico, reservas y capacidad que orientan el diseño para salidas turísticas.

### 1.1.1 Antecedentes generales

La actividad turística genera datos mediante reservas, transacciones, productos y registros de visitantes. Su utilidad para la gestión depende de la capacidad de integrarlos, analizarlos y convertirlos en información vinculada con objetivos de decisión (Jiménez-Partearroyo et al., 2024; Mariani et al., 2018). En Bolivia, la Ley General de Turismo reconoce a las empresas operadoras de turismo receptivo entre los prestadores de servicios turísticos y establece un sistema de información sobre oferta, demanda y calidad de las actividades turísticas (Estado Plurinacional de Bolivia, 2012). Por su parte, el Instituto Nacional de Estadística utiliza registros administrativos para generar estadísticas de llegadas y pernoctaciones de visitantes, capacidad instalada y ocupación hotelera. Esta operación busca producir series de corto plazo que sirvan como instrumento para la toma de decisiones y la formulación de políticas del sector (Instituto Nacional de Estadística, 2025). Aunque su unidad de análisis pertenece al ámbito del hospedaje, constituye un antecedente nacional sobre el valor de estructurar datos de turismo, aplicar controles de consistencia y convertirlos en indicadores periódicos.

En el ámbito académico, la inteligencia de negocios y la analítica de datos han adquirido presencia creciente en turismo y hospitalidad. Mariani et al. (2018), mediante una revisión sistemática, identificaron un incremento de investigaciones que emplean técnicas analíticas sobre grandes volúmenes y distintas fuentes de datos. Los autores también señalaron que este campo mantiene fragmentación temática y metodológica, lo cual refuerza la necesidad de relacionar los problemas de gestión con fuentes, métodos de análisis y formas de visualización claramente definidas.

Ibrahim y Handayani (2022) identificaron funciones y problemas de los marcos de BI en organizaciones turísticas, incluidas necesidades de integración, análisis y presentación de información. En el plano arquitectónico, Bustamante et al. (2020) presentaron una plataforma que separa la integración de datos, el procesamiento analítico y la visualización web. En conjunto, estas fuentes muestran que la utilidad de BI surge de conectar datos y análisis con preguntas de gestión, requisitos organizacionales e interfaces comprensibles.

Estos antecedentes permiten observar una evolución desde la producción de reportes descriptivos hacia arquitecturas que integran datos, indicadores, visualización y análisis orientado a decisiones. Para una operadora de turismo, esta integración puede trasladarse a la planificación de salidas, donde es necesario relacionar producto, fecha, capacidad, reservas, turistas y demanda esperada.

### 1.1.2 Antecedentes específicos

El pronóstico de demanda turística constituye una línea de investigación consolidada. Song et al. (2019) revisaron 211 estudios publicados entre 1968 y 2018 y agruparon la evolución de los métodos en enfoques de series temporales, modelos econométricos, inteligencia artificial y métodos de juicio. Su revisión concluyó que los métodos se han diversificado y combinado, pero que ningún enfoque obtiene el mejor desempeño en todas las situaciones. Este resultado es relevante para la presente propuesta porque la selección de un modelo debe responder al volumen, granularidad y calidad de los datos disponibles, y no solamente a la sofisticación del algoritmo.

Li et al. (2024) evaluaron un marco con descomposición robusta y Temporal Fusion Transformer sobre tres series diarias de demanda turística, utilizando separación temporal, varios horizontes y ocho modelos de referencia. El trabajo aporta criterios recientes sobre validación temporal, variables externas e interpretabilidad. Sin embargo, sus datos y complejidad exceden los disponibles en el caso propuesto; por ello, se toma como antecedente metodológico y no como justificación automática para elegir Transformer o aprendizaje profundo.

Dowlut y Gobin-Rahimbux (2023) revisaron estudios de pronóstico de ocupación hotelera mediante técnicas de aprendizaje profundo. La investigación identificó variables utilizadas, algoritmos y métricas de evaluación, y resaltó la relación entre pronóstico de ocupación y decisiones de gestión. Este antecedente respalda la necesidad de definir de manera explícita la variable objetivo, los predictores disponibles antes del momento de estimación y las métricas con las que se evaluaría el componente predictivo.

En un nivel operativo más cercano a la presente investigación, Viverit et al. (2023) agruparon fechas de estancia según sus curvas históricas de reserva y evaluaron pronósticos a 7, 14, 30 y 50 días antes de la llegada. El estudio mostró que los patrones y horizontes informativos difieren entre grupos y que rupturas como la pandemia pueden volver inestables las curvas históricas. Este antecedente resulta pertinente porque una salida turística también acumula reservas antes de su realización; por ello, el tiempo entre reserva y salida, el momento de corte, la demanda acumulada y la necesidad de recalibración deben definirse antes de evaluar un modelo. La transferencia sigue siendo metodológica, pues el estudio predice ocupación hotelera y no turistas por salida.

La búsqueda inicial encontró abundante literatura sobre llegadas agregadas, destinos y ocupación hotelera, pero una cobertura académica más limitada sobre predicción por salida en operadores turísticos. Por esa razón, los estudios de reservas y gestión de capacidad se emplean como antecedentes metodológicos comparables, sin asumir que sus resultados se transfieren automáticamente al caso. El presente trabajo plantea una adaptación al nivel operativo de salidas turísticas de una operadora. La unidad de análisis propuesta es cada salida, y la variable objetivo será la cantidad de turistas esperada. A partir de esta estimación y de la capacidad planificada podrá derivarse la ocupación esperada. El aporte no consiste en proponer un algoritmo novedoso, sino en diseñar una solución web coherente que conecte datos transaccionales, indicadores descriptivos, estimación de demanda e interfaces de apoyo a decisiones.

## 1.2 Caracterización del problema

La caracterización sigue la secuencia metodológica de identificación, descripción y formulación. Esta organización permite reconocer las causas observadas, explicar sus relaciones y convertir el diagnóstico en una pregunta de investigación coherente.

### 1.2.1 Identificación de la problemática

La planificación de salidas turísticas exige tomar decisiones antes de la fecha de realización. Entre ellas se encuentran seleccionar productos y periodos, determinar capacidad, observar el ritmo de reservas, orientar acciones comerciales y preparar recursos operativos. Para fundamentar estas decisiones se necesita relacionar información histórica y vigente sobre reservas, turistas, destinos, paquetes, precios, fechas y resultados de salidas anteriores.

La caracterización se fundamenta en una revisión funcional y técnica de solo lectura del frontend, backend y base de datos del sistema, cuyos hallazgos se resumen en el anexo técnico de diagnóstico. Esta revisión muestra que existe una base transaccional capaz de registrar los principales elementos de la operación. Sin embargo, disponer de datos no equivale a contar con información analítica. En el sistema revisado, los reportes actuales realizan recuentos y visualizaciones generales, pero no existe un modelo formal de indicadores para la planificación, una definición explícita de capacidad por salida ni un componente que estime demanda futura.

La problemática identificada es, por tanto, la insuficiente transformación de datos operativos en información descriptiva y predictiva orientada a la planificación comercial y operativa de las salidas turísticas.

Conforme a la secuencia de identificación propuesta en la guía metodológica del docente, las causas se organizaron mediante un diagrama de Ishikawa. La representación no introduce causas hipotéticas ajenas al caso: sintetiza los hallazgos verificables del diagnóstico AS-IS en seis categorías relacionadas —datos, modelo de información, procesos, analítica, medición y planificación— y las vincula con el problema central.

**Figura 1**  
*Diagrama de Ishikawa: identificación de la problemática*

![Diagrama de Ishikawa de la problemática](figuras/figura-01-ishikawa.svg)

*Nota.* Elaboración propia con base en el diagnóstico técnico AS-IS presentado en el Anexo A.

### 1.2.2 Descripción de la problemática

La situación actual presenta cuatro brechas relacionadas. En primer lugar, los datos necesarios se encuentran distribuidos entre reservas, turistas, paquetes, destinos, tipos de tour, pagos y rangos de fecha. Aunque existen relaciones entre estos elementos, no se ha definido una capa analítica que concentre reglas, dimensiones y métricas.

En segundo lugar, los reportes existentes no establecen de manera uniforme qué representa cada indicador, qué estados de reserva deben incluirse, cuál es la dimensión temporal aplicable ni cómo se diferencia una reserva de la cantidad de turistas. Esta falta de reglas puede producir interpretaciones distintas sobre la misma operación.

En tercer lugar, la salida turística se encuentra representada de manera implícita por rangos de fecha y carece de un atributo de capacidad. Esta ausencia impide calcular ocupación, disponibilidad o nivel esperado de utilización, indicadores necesarios para relacionar demanda y recursos.

En cuarto lugar, no existe un componente predictivo que estime la cantidad de turistas esperada por salida. En consecuencia, la solución actual describe parcialmente registros pasados, pero no proporciona una estimación estructurada para anticipar escenarios de demanda.

Estas brechas limitan la posibilidad de responder de forma sistemática qué productos presentan mayor demanda, cómo evoluciona el comportamiento por temporada, qué salidas requieren una acción comercial o qué nivel de ocupación podría esperarse. Debido a que el caso utiliza datos simulados y no se realizó una intervención en una empresa real, el trabajo no atribuye decisiones intuitivas, pérdidas económicas ni efectos organizacionales medidos. La investigación se concentra en diseñar una solución que cubra las necesidades de información identificadas.

El árbol de problemas complementa la clasificación del Ishikawa al ordenar la relación causal. En las raíces se ubican tres grupos de causas directas: un modelo de información incompleto, un procesamiento analítico disperso y la ausencia de capacidad predictiva. El tronco conserva la formulación del problema central aprobada. En la parte superior se presentan efectos potenciales limitados a la capacidad informacional del sistema: dificultad para comparar desempeño, identificar salidas que requieren atención y anticipar la demanda en relación con la capacidad. No se representan pérdidas, impactos económicos ni resultados organizacionales como hechos, porque no fueron medidos.

**Figura 2**  
*Árbol de problemas*

![Árbol de problemas](figuras/figura-02-arbol-problemas.svg)

*Nota.* Elaboración propia. Los efectos se formulan como limitaciones potenciales del sistema de información y no como impactos empresariales comprobados.

### 1.2.3 Formulación del problema de investigación

¿Cómo diseñar una aplicación web de analítica descriptiva y predictiva que apoye la planificación comercial y operativa de salidas turísticas en una operadora de turismo?

## 1.3 Planteamiento de objetivos

Los objetivos traducen el problema formulado en resultados verificables de investigación y diseño. El objetivo general conserva el núcleo de la pregunta, mientras que los objetivos específicos ordenan el tránsito desde el diagnóstico hasta la estrategia de validación.

### 1.3.1 Objetivo general

Diseñar una aplicación web de analítica descriptiva y predictiva para apoyar la planificación comercial y operativa de salidas turísticas en una operadora de turismo.

### 1.3.2 Objetivos específicos

1. Diagnosticar el proceso actual de gestión de información y las necesidades de planificación comercial y operativa de salidas turísticas.
2. Determinar los datos, variables e indicadores descriptivos requeridos para analizar la demanda y el desempeño de las salidas turísticas.
3. Diseñar la arquitectura, el modelo de datos, el componente de analítica descriptiva y las interfaces de la aplicación web propuesta.
4. Diseñar un componente predictivo para estimar la cantidad de turistas esperada por salida a partir de información histórica y variables relevantes.
5. Establecer una estrategia de validación que permita valorar la coherencia, utilidad y viabilidad del diseño propuesto.

## 1.4 Justificación del tema de investigación

La pertinencia del trabajo se examina desde dimensiones prácticas, técnicas, académicas, metodológicas y económicas. A continuación, estas razones se complementan con un alcance que delimita los resultados comprometidos y evita atribuir impactos que no fueron medidos.

### 1.4.1 Justificación

**Justificación práctica.** La propuesta organizará los datos de la operación alrededor de preguntas concretas de planificación. El diseño permitirá especificar indicadores, tendencias y estimaciones que faciliten comparar productos, observar la evolución de la demanda y anticipar el comportamiento de una salida. Debido a que no se realiza una intervención empresarial, estos aportes se expresan como utilidad esperada y no como impacto ya demostrado.

**Justificación técnica.** El trabajo integrará modelo de datos, procesamiento, indicadores, visualización y predicción dentro de una arquitectura web. También resolverá en el diseño aspectos necesarios para la analítica, como capacidad por salida, normalización de fechas, estados de reserva, momento de corte y reglas de inclusión. La separación entre servicios transaccionales y analíticos permitirá que las fórmulas y criterios se mantengan consistentes.

**Justificación académica.** La investigación permitirá aplicar conocimientos del Diplomado en Gestión Industrial y Analítica de Datos a un problema del sector turístico. El caso articula preparación de datos, análisis descriptivo, indicadores, visualización, modelado predictivo y apoyo a decisiones, evitando reducir el trabajo a la elaboración de un dashboard aislado.

**Justificación metodológica.** La propuesta seguirá un proceso trazable desde el diagnóstico hasta la validación del diseño. Los datos simulados deberán generarse mediante reglas reproducibles y se distinguirán de la evidencia real. La variable predictiva, los predictores, las métricas y los escenarios de validación se definirán antes de atribuir resultados al modelo.

**Justificación económica.** Una solución de estas características puede contribuir a orientar promociones, ajustar capacidad y utilizar mejor los recursos asociados con una salida. No obstante, la investigación no cuantificará ahorros, rentabilidad o incremento de ventas porque dichos efectos requerirían implementación, operación y medición en una organización real.

### 1.4.2 Alcance del tema de investigación

El trabajo comprende el diagnóstico de necesidades de información y el diseño integral de una aplicación web de analítica descriptiva y predictiva. Incluye el modelo de datos objetivo, la definición de la salida turística, capacidad, indicadores comerciales y operativos, arquitectura, procesamiento analítico, visualizaciones, componente predictivo, interfaces y estrategia de validación.

La variable predictiva principal será la cantidad de turistas esperada por salida. La ocupación se obtendrá como indicador derivado al relacionar dicha estimación con la capacidad planificada. El periodo simulado, el horizonte de predicción y el momento de corte serán definidos en las especificaciones de datos y predicción.

El resultado académico comprometido es el diseño. Los componentes implementados posteriormente podrán presentarse como prototipo y evidencia de viabilidad, siempre que exista respaldo verificable. Quedan fuera del alcance inmediato la medición de impacto real en una empresa, el despliegue productivo, la corrección integral de la aplicación existente, la refactorización general de autenticación y la política de cancelación.

El caso de estudio se aplica al contexto de una operadora de turismo con datos simulados. Por ello, el documento no presentará los patrones generados como comportamiento real del mercado ni atribuirá entrevistas, procesos o resultados a una empresa determinada.
