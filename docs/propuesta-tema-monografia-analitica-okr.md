# Propuesta y justificación del tema de monografía

Este documento presenta de forma autónoma la idea de investigación, el problema que busca atender y la solución de diseño propuesta. Su finalidad es servir como base para explicar el tema ante docentes, tutores o evaluadores, sin asumir que la persona lectora conoce antecedentes técnicos o académicos del proyecto.

## Título propuesto

El título de trabajo resume el producto que se diseñará, las capacidades que integrará y la decisión empresarial que pretende apoyar:

> **Diseño de una aplicación web para la gestión de OKR apoyada en analítica descriptiva y predictiva para la planificación comercial y operativa de salidas turísticas en una operadora de turismo**

El término **diseño** delimita el compromiso académico principal. La monografía definirá la solución, sus datos, indicadores, modelos, arquitectura, interfaces y mecanismos de validación. Una implementación posterior podrá demostrar viabilidad, pero no será necesaria para sostener el aporte central del trabajo.

## Idea central

Una operadora de turismo administra destinos, paquetes, fechas de salida, reservas, turistas, cupos, pagos y otras variables de operación. Estos datos pueden permitirle comprender qué ocurrió, reconocer tendencias y anticipar la demanda de próximas salidas. Sin embargo, disponer de datos o tableros no garantiza que la organización los convierta en prioridades, metas medibles y acciones coordinadas.

La idea consiste en diseñar una aplicación web orientada a la **formulación, alineación y seguimiento de OKR** para la planificación comercial y operativa de salidas turísticas. El marco OKR constituye el eje principal de la propuesta porque permite definir objetivos prioritarios, resultados clave, iniciativas, responsables, guardarraíles y ciclos de revisión. La **analítica descriptiva y predictiva** funciona como herramienta de apoyo: transforma los registros operativos en KPI, líneas base, tendencias y estimaciones que permiten formular resultados clave, evaluar su trayectoria y sustentar decisiones durante el ciclo. La aplicación no decidirá por la persona responsable; organizará la evidencia para gestionar los OKR de manera oportuna, trazable y coherente.

## Contexto del problema

La planificación de una salida turística implica decisiones relacionadas con promoción, cupos, asignación de personal, transporte, proveedores, confirmación o reprogramación y seguimiento comercial. Estas decisiones se vuelven más difíciles cuando la información se encuentra dispersa, se consulta de forma manual o se limita a mostrar totales históricos sin una interpretación orientada a la acción.

En un escenario de este tipo, la organización puede ejecutar actividades comerciales y operativas sin una conexión explícita con objetivos prioritarios y resultados medibles. Incluso cuando conoce cuántas reservas existen, puede carecer de una línea base, una meta, una trayectoria esperada y una revisión que permita determinar si las iniciativas están produciendo el cambio buscado. El problema principal no es la ausencia de gráficos, sino la dificultad para gestionar prioridades mediante OKR sustentados en evidencia suficiente.

La investigación utilizará un caso de estudio con datos ficticios y controlados. Por ello, las situaciones descritas constituyen una caracterización de diseño que deberá sustentarse mediante diagnóstico técnico y metodológico; no representan resultados medidos en una empresa real.

## Dolor central

El dolor central puede expresarse de la siguiente manera:

> **Dificultad para traducir las prioridades comerciales y operativas de una operadora de turismo en objetivos alineados, resultados medibles y ciclos de seguimiento sustentados en datos.**

Este dolor combina tres necesidades. Primero, formular y alinear pocas prioridades mediante objetivos comprensibles. Segundo, definir resultados clave con líneas base, metas, fuentes y responsables. Tercero, utilizar indicadores y predicciones para revisar la trayectoria de esos resultados y ajustar las iniciativas durante el ciclo.

## Manifestaciones del dolor

La problemática puede manifestarse de distintas formas, que deberán comprobarse o delimitarse durante el diagnóstico:

- ausencia de una línea base y una meta explícita para las prioridades;
- indicadores observados sin relación clara con objetivos organizacionales;
- iniciativas ejecutadas sin comprobar si modifican el resultado esperado;
- prioridades comerciales y operativas sin alineación explícita;
- trabajo habitual o listas de tareas confundidos con resultados;
- dependencia del criterio individual y de revisiones manuales;
- coordinación limitada entre las necesidades comerciales y operativas;
- reportes centrados en totales históricos y no en la trayectoria de los KR;
- dificultad para comparar el ritmo de reservas entre salidas;
- falta de una estimación anticipada de turistas esperados;
- detección tardía de salidas con baja demanda o presión sobre la capacidad;
- escasa trazabilidad entre una señal analítica, la decisión adoptada y el aprendizaje obtenido.

Estas manifestaciones no deben presentarse como hechos empresariales comprobados hasta contar con evidencia. En la monografía funcionarán como categorías de diagnóstico y como fundamento para los requisitos de la solución.

## Causas posibles

El problema puede analizarse mediante cinco grupos de causas. Esta clasificación orienta el diagnóstico y evita reducir la solución a la simple creación de un dashboard.

### Datos

Las fechas pueden encontrarse en formatos inadecuados para análisis, la capacidad por salida puede no estar formalizada y los estados de las reservas pueden carecer de reglas uniformes. También puede existir un volumen histórico insuficiente para evaluar modelos predictivos de manera defendible.

### Procesos

La planificación puede apoyarse en consultas manuales, criterios no documentados y revisiones reactivas. Sin una cadencia definida, las decisiones aparecen cuando el problema ya es visible y no cuando surgen las primeras señales.

### Información y analítica

Los reportes transaccionales muestran lo registrado, pero no necesariamente incorporan indicadores de anticipación, comparaciones temporales, curvas de reserva, alertas o pronósticos. También puede faltar información sobre la calidad y vigencia de cada resultado.

### Dirección y alineación

Los KPI pueden observarse como números aislados, sin conectarlos con un objetivo prioritario. A su vez, una lista de tareas puede confundirse con resultados, dificultando determinar si las iniciativas realmente generaron un cambio.

### Tecnología

La aplicación puede carecer de una capa analítica explícita en el backend, de entidades para representar ciclos y resultados clave, y de interfaces que unan indicadores, predicciones, responsables e iniciativas.

## Efectos potenciales

Si las causas anteriores no se atienden, pueden producirse efectos que la investigación tratará como riesgos o consecuencias potenciales, no como impactos medidos:

- promoción tardía de salidas con ritmo de reserva insuficiente;
- asignación inadecuada de recursos frente a la demanda esperada;
- presión sobre cupos o proveedores detectada demasiado tarde;
- dificultad para priorizar esfuerzos comerciales;
- reuniones centradas en opiniones y no en evidencia común;
- iniciativas completadas sin conocer su efecto;
- optimización de una métrica a costa de calidad, cancelaciones o carga operativa;
- pérdida del aprendizaje entre un ciclo de planificación y el siguiente.

La monografía no buscará demostrar que todos estos efectos ocurrieron. Su propósito será diseñar una solución capaz de reducir la incertidumbre y estructurar mejor la toma de decisiones ante esos riesgos.

## Problema de investigación

La brecha puede resumirse como la falta de un sistema de gestión que traduzca prioridades de planificación en OKR y utilice evidencia analítica para formularlos y revisarlos. El nivel estratégico define qué cambio importa; el marco OKR lo convierte en objetivos y resultados clave; y la analítica proporciona líneas base, KPI, tendencias y predicciones. Cuando estos niveles permanecen separados, las actividades pueden ejecutarse sin conocer su contribución al resultado y los datos pueden observarse sin una prioridad que oriente su uso.

En consecuencia, la pregunta de investigación propuesta es:

> **¿Cómo diseñar una aplicación web para la gestión de OKR, apoyada en analítica descriptiva y predictiva, que contribuya a la planificación comercial y operativa de salidas turísticas en una operadora de turismo?**

## Solución propuesta

Se propone diseñar una aplicación web con una cadena de gestión explícita:

```text
Prioridades comerciales y operativas
            ↓
Objetivos y resultados clave
            ↓
Necesidades de medición y líneas base
            ↓
KPI, tendencias y predicciones
            ↓
Iniciativas, responsables y guardarraíles
            ↓
Revisión periódica, decisión humana y aprendizaje
```

La solución se organizará alrededor de un módulo de gestión OKR que permita formular prioridades, asociarlas con métricas verificables, alinear contribuciones comerciales y operativas, organizar iniciativas y revisar su avance. El módulo analítico actuará como soporte del ciclo: explicará qué ocurrió, cómo evoluciona una salida y qué podría ocurrir bajo un horizonte determinado.

## Gestión de OKR apoyada por analítica descriptiva y predictiva

Cada componente tendrá una función diferente y complementaria. Esta distinción es esencial para evitar que la propuesta se convierta en una colección de gráficos o en un formulario de metas sin evidencia.

| Componente | Pregunta que responde | Resultado de diseño |
|---|---|---|
| Objetivo OKR | ¿Qué cambio prioritario se busca? | Dirección cualitativa, comprensible y temporal. |
| Resultado clave | ¿Qué evidencia demostrará el avance? | Métrica con línea base, meta, plazo y fuente. |
| Iniciativa | ¿Qué trabajo se realizará para mover el KR? | Acción o experimento con responsable y fecha. |
| Guardarraíl | ¿Qué no debe deteriorarse? | Límite de calidad, cancelación, carga o sostenibilidad. |
| KPI | ¿El proceso mantiene un desempeño saludable o qué métrica alimenta un KR? | Indicadores continuos de control y seguimiento. |
| Analítica descriptiva | ¿Cuál es la línea base y cómo evoluciona el resultado? | KPI, filtros, tendencias, ocupación y ritmo de reservas. |
| Analítica predictiva | ¿Qué trayectoria o demanda puede esperarse? | Estimación por salida, horizonte, error y límites. |
| Revisión | ¿Qué se aprendió y qué debe ajustarse? | Decisión documentada y próxima acción. |

El OKR determinará qué evidencia resulta necesaria; la analítica no definirá por sí sola la estrategia. Una predicción tampoco será un KR: será una fuente de evidencia para interpretar su trayectoria o anticipar una desviación. Del mismo modo, una campaña de promoción no será un resultado clave, sino una iniciativa cuya utilidad deberá evaluarse mediante cambios observables.

## Ejemplo conceptual del sistema OKR

El siguiente ejemplo es únicamente ilustrativo. Sus valores no representan resultados de una empresa y deberán reemplazarse o conservarse expresamente como simulados dentro de los escenarios de validación.

### OKR estratégico ilustrativo

**Objetivo:** fortalecer la planificación de las salidas turísticas mediante decisiones anticipadas, coordinadas y sustentadas en datos.

- **KR estratégico 1:** aumentar la proporción simulada de salidas que alcanzan su umbral de ocupación objetivo dentro del ciclo.
- **KR estratégico 2:** reducir la proporción simulada de decisiones comerciales u operativas adoptadas fuera del horizonte definido.
- **KR estratégico 3:** mantener cancelaciones y sobrecarga operativa dentro de guardarraíles establecidos.

### Contribución comercial ilustrativa

El objetivo táctico comercial podría orientarse a intervenir oportunamente las salidas cuyo ritmo de reservas se encuentre por debajo de lo esperado. Sus iniciativas podrían incluir segmentación, campañas o revisión de canales, mientras los KR medirían cambios en conversión, anticipación u ocupación y no la cantidad de campañas ejecutadas.

### Contribución operativa ilustrativa

El objetivo táctico operativo podría enfocarse en preparar capacidad, personal y proveedores de acuerdo con la demanda estimada. Sus KR podrían medir la proporción de salidas preparadas dentro del plazo o la reducción de ajustes tardíos, acompañados de guardarraíles sobre calidad y carga de trabajo.

## Objetivo general

El propósito central de la investigación se expresa mediante el siguiente objetivo:

> **Diseñar una aplicación web para la gestión de OKR apoyada en analítica descriptiva y predictiva para la planificación comercial y operativa de salidas turísticas en una operadora de turismo.**

## Objetivos específicos

Los objetivos específicos organizan el recorrido desde el diagnóstico hasta la validación del diseño:

1. Diagnosticar las brechas de priorización, alineación, medición y seguimiento que afectan la planificación comercial y operativa de salidas turísticas.
2. Fundamentar los conceptos de turismo, estrategia, KPI, OKR, analítica descriptiva y predictiva y sistemas de apoyo a decisiones pertinentes para la propuesta.
3. Diseñar el modelo de gestión OKR para formular, alinear y revisar objetivos estratégicos y tácticos aplicados a las salidas turísticas.
4. Diseñar los componentes de analítica descriptiva y predictiva que proporcionen líneas base, KPI, tendencias y estimaciones para los resultados clave.
5. Diseñar la aplicación web que integre ciclos, objetivos, resultados clave, iniciativas, responsables, guardarraíles, evidencia analítica y revisiones periódicas.
6. Validar el diseño mediante trazabilidad, consistencia técnica, prototipos y escenarios simulados, sin atribuir resultados a una empresa real.

## Justificación

La investigación se justifica desde dimensiones prácticas, tecnológicas, metodológicas, académicas y formativas. Cada dimensión aporta una razón distinta para desarrollar la propuesta.

### Justificación práctica

La planificación de salidas requiere convertir prioridades en resultados verificables antes de que finalice el proceso de reservas. Una solución que gestione OKR y utilice estado actual, tendencia y estimación futura como evidencia puede facilitar la alineación de decisiones comerciales y operativas.

### Justificación tecnológica

El diseño articula una aplicación web de gestión OKR con una capa analítica descriptiva y predictiva. Esto permite especificar cómo objetivos, resultados clave, iniciativas y revisiones consumen servicios, indicadores y pronósticos sin depender de procesos manuales aislados.

### Justificación metodológica

La propuesta establece trazabilidad desde la prioridad hasta el aprendizaje: cada objetivo se relacionará con resultados clave, evidencia analítica, iniciativas, decisiones y criterios de validación. Además, separará diagnóstico AS-IS, solución TO-BE, datos simulados y estados de implementación.

### Justificación académica

El trabajo estudia la gestión de OKR como mecanismo de ejecución estratégica y utiliza inteligencia de negocios turística, pronóstico de demanda y sistemas de apoyo a decisiones como instrumentos de medición. Su aporte no consistirá en inventar un nuevo algoritmo, sino en diseñar una aplicación coherente y verificable para el contexto de salidas turísticas.

### Justificación formativa

El tema permite aplicar como núcleo los contenidos de alineación estratégica, formulación, despliegue y revisión de OKR. La definición de KPI, el análisis descriptivo, el modelado predictivo, la visualización y la calidad de datos aportarán la evidencia necesaria para el ciclo. De esta manera, la monografía demuestra la relación entre gestión, tecnología y datos.

## Relevancia del marco OKR

Los OKR constituyen el eje de la propuesta porque permiten convertir prioridades en objetivos, resultados clave, iniciativas y ciclos de aprendizaje. La analítica se incorpora como herramienta porque el marco necesita líneas base, métricas confiables, tendencias y señales anticipadas para revisar la trayectoria de los resultados.

La propuesta aplicará pocos OKR y evitará convertir todo el trabajo operativo en objetivos. Los KPI continuarán vigilando la salud del proceso; solo algunos se utilizarán temporalmente como resultados clave cuando exista una prioridad de cambio. Las iniciativas podrán modificarse durante el ciclo si la evidencia indica que no mueven el resultado, mientras los guardarraíles evitarán mejorar una métrica a costa de otra dimensión importante.

## Alcance

La monografía abarcará el diseño integral de la solución. Este alcance incluirá:

- diagnóstico de priorización, alineación, medición y seguimiento;
- integración de un OKR estratégico y dos OKR tácticos;
- definición de KR, KPI asociados, iniciativas, responsables y guardarraíles;
- diseño del ciclo de formulación, revisión y cierre;
- formalización de la salida turística como unidad de análisis;
- diseño del modelo de datos requerido;
- definición de indicadores comerciales y operativos;
- diseño de analítica descriptiva con filtros y tendencias;
- diseño predictivo de turistas esperados por salida;
- diseño de arquitectura, servicios e interfaces;
- prototipos y escenarios simulados;
- estrategia de validación del diseño.

El alcance se mantendrá centrado en la planificación de salidas turísticas. No intentará cubrir toda la administración de una empresa ni todos los posibles usos de OKR.

## Delimitaciones y exclusiones

Para mantener un trabajo defendible, se establecen las siguientes delimitaciones:

- la investigación se compromete con el diseño y no con el despliegue productivo;
- los datos del caso serán ficticios y no se usarán para inferir resultados de una empresa real;
- la variable predictiva principal será la cantidad de turistas esperada por salida;
- la ocupación se calculará como indicador derivado cuando exista capacidad válida;
- las decisiones seguirán bajo responsabilidad humana;
- no se diseñará una política automática de precios o cancelaciones;
- no se vinculará el cumplimiento de OKR con remuneración individual;
- no se abordará la refactorización completa de autenticación u otras deudas técnicas ajenas al módulo;
- no se afirmará precisión predictiva hasta ejecutar una evaluación temporal con datos suficientes.

## Metodología propuesta

El trabajo tendrá carácter aplicado, descriptivo y propositivo, con diseño no experimental y enfoque mixto. El componente cualitativo permitirá analizar procesos, necesidades, reglas y decisiones; el componente cuantitativo organizará datos, indicadores, líneas base, metas y criterios de evaluación.

El procedimiento general comprenderá las siguientes etapas:

1. revisión documental y conceptual sobre estrategia, OKR y soporte analítico;
2. diagnóstico AS-IS de priorización, alineación, seguimiento, aplicación y datos;
3. identificación de brechas y requisitos;
4. formulación del modelo OKR y su alineación;
5. determinación de las necesidades de medición de los resultados clave;
6. diseño del modelo de datos, indicadores y componente predictivo;
7. diseño de arquitectura e interfaces para la gestión del ciclo;
8. construcción de escenarios simulados;
9. validación de trazabilidad y consistencia;
10. elaboración de conclusiones y recomendaciones.

No se requerirá una muestra estadística de personas para sostener el diseño. Si posteriormente se obtiene acceso a usuarios o expertos, su revisión podrá incorporarse como validación complementaria, siempre que se documente el instrumento y la evidencia real.

## Datos e indicadores previstos

La unidad principal será la salida turística. Entre los datos necesarios estarán paquete, destino, fecha, capacidad, reservas, turistas, estado, importe, canal y anticipación. Los indicadores podrán incluir reservas confirmadas, turistas acumulados, ocupación, ritmo de reservas, anticipación media, conversión, ingresos, cancelaciones y diferencia entre demanda esperada y capacidad.

Cada indicador deberá declarar definición, fórmula, unidad, granularidad, reglas de inclusión, fuente, frecuencia de actualización y limitaciones. Los indicadores que alimenten un KR también deberán incluir línea base, meta, plazo y responsable.

## Diseño predictivo previsto

El componente predictivo estimará la cantidad de turistas esperada por salida en cortes iniciales de 30, 14 y 7 días. La evaluación deberá respetar el orden temporal para evitar utilizar información futura y comparará el modelo con una línea base sencilla. El error absoluto medio podrá utilizarse como métrica principal, acompañado de otras medidas cuando sean interpretables para la decisión.

La interfaz no mostrará una predicción como certeza. Deberá presentar horizonte, fecha de cálculo, error conocido, suficiencia de datos y advertencias. Si no existe historia suficiente, la aplicación deberá indicarlo en lugar de producir una cifra engañosa.

## Validación propuesta

La validación se concentrará en comprobar la calidad del diseño y no en simular éxito empresarial. Se utilizarán cuatro vías complementarias:

- **trazabilidad:** relación entre problema, objetivos, datos, indicadores, predicción, OKR, interfaces y decisiones;
- **consistencia técnica:** compatibilidad entre modelo de datos, reglas, arquitectura y contratos;
- **prototipos:** comprobación de que la información necesaria puede representarse de manera comprensible;
- **escenarios simulados:** recorrido controlado de situaciones como baja demanda, presión de capacidad, datos insuficientes o desviación de un KR.

Una validación con usuarios o expertos sería valiosa, pero solo se presentará si realmente se ejecuta y conserva evidencia.

## Viabilidad

El tema es viable porque puede desarrollarse de manera incremental. La monografía puede completarse como diseño defendible aun cuando la implementación total no se realice. Los datos ficticios permiten construir escenarios reproducibles, mientras la arquitectura web y los componentes analíticos pueden especificarse mediante modelos, contratos y prototipos.

La viabilidad también depende de limitar el alcance. Diseñar un OKR estratégico y dos tácticos ofrece evidencia suficiente de alineación sin intentar implantar un programa corporativo completo. De forma similar, una única variable predictiva principal evita dispersar el esfuerzo en múltiples modelos sin datos adecuados.

## Aporte diferenciador

La contribución central será diseñar la gestión de OKR con evidencia analítica integrada. Un sistema convencional puede limitarse a registrar metas o mostrar gráficos; la propuesta pretende recorrer el ciclo completo desde la prioridad hasta el aprendizaje:

> **prioridad → objetivo → resultado clave → necesidad de medición → KPI y predicción → iniciativa → revisión → aprendizaje**

Este recorrido permite que la estrategia determine qué debe medirse y que la evidencia analítica ayude a revisar si las iniciativas mueven los resultados. La propuesta incorpora responsables, calidad de datos, incertidumbre predictiva y guardarraíles, elementos que reducen el riesgo de gestionar la operación mediante tareas aisladas o un único número.

## Beneficiarios

Los beneficiarios directos serían las personas responsables de planificación comercial y operativa, quienes contarían con una visión compartida de salidas, metas, señales y responsabilidades. De manera indirecta, la coordinación podría favorecer a personal operativo, proveedores y turistas, aunque la monografía no afirmará beneficios efectivos sin una implementación y evaluación posteriores.

## Resultados esperados del trabajo

Los resultados esperados son entregables de diseño, no mejoras empresariales ya obtenidas:

- caracterización estructurada del problema;
- modelo conceptual de gestión OKR apoyada por analítica;
- modelo de datos objetivo;
- catálogo de KPI y guardarraíles;
- especificación del problema predictivo;
- arquitectura de la aplicación;
- formulación de tres OKR alineados;
- fichas de KR e iniciativas;
- prototipos de interfaces;
- escenarios simulados de decisión;
- matriz de trazabilidad y validación;
- recomendaciones para una implementación futura.

## Riesgos del trabajo y respuesta prevista

La investigación reconoce riesgos que deben controlarse desde el diseño:

| Riesgo | Respuesta prevista |
|---|---|
| Datos históricos insuficientes | Diseñar generación reproducible y declarar límites de validación. |
| Confusión entre KPI y KR | Definir función, temporalidad y criterio de uso de cada métrica. |
| Metas arbitrarias | Identificar valores como simulados y exigir línea base verificable en una aplicación real. |
| Predicción tratada como certeza | Mostrar horizonte, error, vigencia y advertencias. |
| Exceso de alcance | Limitarse a salidas turísticas y a tres OKR demostrativos. |
| Optimización dañina de métricas | Incorporar guardarraíles y revisión humana. |
| Diseño presentado como implementación | Aplicar estados documentales y exigir evidencia antes de cambiar el estado. |

## Fundamentación bibliográfica inicial

La propuesta se apoyará en bibliografía sobre inteligencia de negocios turística, pronóstico de demanda, sistemas de apoyo a decisiones y OKR. La literatura reciente señala la utilidad de BI y analítica para organizaciones turísticas y la necesidad de tratar cuidadosamente funciones, calidad e integración (Ibrahim & Handayani, 2022; Jiménez-Partearroyo et al., 2024). Los estudios de pronóstico turístico respaldan el uso de información temporal y modelos evaluados con rigor, sin convertir una predicción en certeza (Dowlut & Gobin-Rahimbux, 2023; Li et al., 2024).

Para el componente de gestión, Schett (2026) ofrece un marco reciente que conecta objetivos, resultados clave y acciones, además de alineación, guardarraíles y ciclos de revisión. Silva y Santos (2024) aportan una revisión académica del uso de OKR y advierten que la evidencia científica todavía es limitada, razón por la cual la monografía presentará OKR como marco de diseño y no como garantía automática de desempeño.

## Síntesis para exposición

La idea puede explicarse oralmente de la siguiente manera:

> En una operadora de turismo pueden ejecutarse actividades comerciales y operativas sin una conexión clara con objetivos prioritarios y resultados medibles. El dolor central es la dificultad para formular, alinear y seguir OKR sustentados en evidencia. Mi propuesta es diseñar una aplicación web para gestionar objetivos, resultados clave, iniciativas, responsables, guardarraíles y revisiones. La analítica descriptiva proporcionará líneas base, KPI y tendencias, mientras que la analítica predictiva ayudará a anticipar la cantidad de turistas esperada y posibles desviaciones. Así, la analítica será una herramienta para gestionar los OKR y no el fin principal de la aplicación. La decisión seguirá siendo humana y el trabajo tendrá alcance de diseño, validado mediante trazabilidad, consistencia, prototipos y escenarios simulados.

## Mensaje final

La monografía propone diseñar un sistema de gestión de OKR en el que cada prioridad se traduzca en resultados medibles y cada revisión disponga de evidencia descriptiva y predictiva. Su valor principal reside en aplicar OKR a la planificación comercial y operativa de salidas turísticas, utilizando la analítica como herramienta para establecer líneas base, observar trayectorias, anticipar desviaciones y aprender durante el ciclo.

## Referencias iniciales

Dowlut, N., & Gobin-Rahimbux, B. (2023). Forecasting resort hotel tourism demand using deep learning techniques: A systematic literature review. *Heliyon, 9*(7), e18385. https://doi.org/10.1016/j.heliyon.2023.e18385

Ibrahim, N., & Handayani, P. W. (2022). A systematic literature review of business intelligence framework for tourism organizations: Functions and issues. *Interdisciplinary Journal of Information, Knowledge, and Management, 17*, 523–541. https://doi.org/10.28945/5025

Jiménez-Partearroyo, M., Medina-López, A., & Rana, S. (2024). Business intelligence and business analytics in tourism: Insights through Gioia methodology. *International Entrepreneurship and Management Journal, 20*(3), 2287–2321. https://doi.org/10.1007/s11365-024-00973-7

Li, X., Xu, Y., Law, R., & Wang, S. (2024). Enhancing tourism demand forecasting with a transformer-based framework. *Annals of Tourism Research, 107*, 103791. https://doi.org/10.1016/j.annals.2024.103791

Schett, P. (2026). *The OKR blueprint: A proven framework for implementing objectives and key results at scale*. Kogan Page.

Silva, R., & Santos, G. (2024). Surveying the academic literature on the use of OKR (Objectives and Key Results): An update. *iSys: Revista Brasileira de Sistemas de Informação, 17*(1). https://doi.org/10.5753/isys.2024.3885

