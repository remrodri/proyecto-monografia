# Capítulo II Marco teórico

Este capítulo reúne el sustento bibliográfico y conceptual necesario para relacionar turismo, planificación, inteligencia de negocios y predicción. La exposición parte del mapeo de literatura, continúa con conceptos generales y concluye con fundamentos específicos del diseño analítico por salida.

## 2.1 Bibliometría

La bibliometría describe cómo se localizó, depuró y examinó el universo de publicaciones vinculado con la investigación. Sus resultados contextualizan la evolución del campo sin sustituir la revisión crítica de las fuentes seleccionadas para fundamentar la propuesta.

### 2.1.1 Propósito y procedimiento de revisión

La revisión bibliográfica tuvo como propósito identificar fundamentos y tendencias relacionados con inteligencia de negocios, analítica descriptiva, pronóstico de demanda, reservas, capacidad, ocupación y sistemas de apoyo a decisiones en turismo. Su función es delimitar el conocimiento disponible y sustentar las decisiones posteriores del diseño; no pretende constituir un estudio bibliométrico exhaustivo ni demostrar por sí misma la eficacia de una solución tecnológica.

Las preguntas de búsqueda se organizaron alrededor de tres ejes. El primero examinó cómo la inteligencia de negocios y la analítica apoyan decisiones en turismo. El segundo abordó las variables, indicadores y métodos utilizados para analizar y pronosticar demanda, reservas y ocupación. El tercero buscó antecedentes de integración entre datos, procesamiento analítico, backend e interfaces web, con particular interés en la planificación de operadores y salidas turísticas.

El protocolo estableció como periodo principal el comprendido entre el 1 de enero de 2015 y el 10 de noviembre de 2026, e incluyó publicaciones en inglés, español y portugués. OpenAlex se utilizó como fuente principal de descubrimiento y metadatos; Crossref sirvió para verificar DOI y datos bibliográficos; SciELO y Redalyc se incorporaron para ampliar la búsqueda regional. Los repositorios institucionales y sitios editoriales se emplearon para recuperar legalmente los textos seleccionados. No se dispuso de acceso institucional a Scopus o Web of Science, por lo que los resultados describen el corpus recuperado y no la totalidad mundial de la producción científica.

Se ejecutaron siete familias de búsqueda: BI y decisiones en turismo; dashboards e indicadores; pronóstico de demanda; curvas y anticipación de reservas; operadores, paquetes y salidas; y búsquedas equivalentes en español y portugués. La inclusión en el corpus de mapeo exigió relación explícita con turismo u hospitalidad y al menos un núcleo analítico pertinente. Se excluyeron los trabajos donde el turismo era incidental, los documentos fuera del alcance analítico o temporal, los tipos documentales no admisibles, los registros con información insuficiente, las versiones duplicadas y las publicaciones retractadas o con alertas incompatibles con su uso.

El proceso conservó cuatro niveles de control: recuperación original, deduplicación, cribado humano y síntesis. La decisión humana se basó en título y resumen cuando este se encontraba disponible, o en título y metadatos cuando no existía resumen. Pertenecer al mapeo no significa que el texto completo haya sido leído ni que la fuente haya ingresado a la bibliografía final. Para el corpus de síntesis se exigieron texto completo revisado, valoración de calidad y correspondencia concreta con una afirmación o componente del estudio.

### 2.1.2 Flujo del corpus

Las siete búsquedas definitivas en OpenAlex recuperaron inicialmente 744 registros. La deduplicación por identificadores redujo este conjunto a 738 y una depuración secundaria de versiones dejó 735 registros únicos para el análisis bibliométrico. Este universo es la base de las distribuciones temporales, idiomáticas, documentales y de fuentes que se presentan a continuación.

**Tabla 1**  
*Flujo del corpus OpenAlex*

| Etapa | Registros | Variación respecto de la etapa anterior |
|---|---:|---:|
| Recuperaciones brutas | 744 | — |
| Después de deduplicar por DOI/OpenAlex ID | 738 | -6 |
| Después de la depuración secundaria | 735 | -3 |
| Incluidos por cribado humano | 595 | — |
| Excluidos por cribado humano | 138 | — |
| Duplicados confirmados durante el cribado | 2 | — |

La Figura 3 resume el flujo principal y separa la búsqueda regional complementaria del universo OpenAlex. Esta distinción evita sumar resultados solapados como si fueran registros únicos.

**Figura 3**  
*Flujo de recuperación, depuración y selección bibliográfica*

![Flujo bibliográfico](figuras/figura-03-flujo-bibliografico.svg)

*Nota.* Elaboración propia a partir de la evidencia bibliométrica reproducible.

El flujo muestra que el universo de descubrimiento no equivale al corpus de síntesis. Las diez fuentes finales exigieron texto revisado, valoración de calidad y correspondencia con una afirmación o componente de la investigación.

*Nota.* Elaboración propia a partir de los archivos reproducibles del protocolo bibliográfico. Las tres últimas filas descomponen los 735 registros depurados.

Los 735 registros fueron organizados inicialmente en 553 candidatos de mapeo, 156 casos de revisión manual y 26 candidatos con evidencia limitada. Esta clasificación solo distribuyó el trabajo; las decisiones finales fueron revisadas individualmente. El resultado fue de 595 inclusiones, 138 exclusiones y 2 duplicados. Las búsquedas regionales aportaron 49 resultados visibles: 12 se incorporaron al mapeo, 35 se excluyeron y 2 ya se encontraban representados en OpenAlex. Por ello, las 12 incorporaciones regionales se informan de manera separada y no alteran las distribuciones calculadas sobre los 735 registros OpenAlex.

El corpus de síntesis quedó limitado a diez referencias: dos fuentes oficiales bolivianas y ocho fuentes académicas. Todas cuentan con texto completo revisado, nota crítica, uso admisible y valoración de calidad. Cinco de las ocho fuentes académicas pertenecen al periodo 2021–2026; los trabajos anteriores se conservaron por su aporte directo a BI turística, pronóstico o arquitectura analítica. Esta selección responde a pertinencia, calidad, vigencia y cobertura conceptual, no a un ranking de citación.

### 2.1.3 Distribución temporal, documental e idiomática

La producción recuperada muestra una tendencia ascendente. En el periodo 2015–2020 se registraron 212 publicaciones, mientras que entre 2021 y la fecha de corte de 2026 se recuperaron 523. Los años 2025 y 2026 concentran 243 registros, equivalentes al 33,1 % del corpus. El valor de 2026 debe interpretarse considerando que la búsqueda se cerró el 10 de noviembre y que OpenAlex puede indexar versiones con fechas editoriales anticipadas.

**Tabla 2**  
*Publicaciones recuperadas por año*

| Año | Publicaciones | Porcentaje |
|---:|---:|---:|
| 2015 | 13 | 1,8 % |
| 2016 | 22 | 3,0 % |
| 2017 | 36 | 4,9 % |
| 2018 | 41 | 5,6 % |
| 2019 | 45 | 6,1 % |
| 2020 | 55 | 7,5 % |
| 2021 | 70 | 9,5 % |
| 2022 | 71 | 9,7 % |
| 2023 | 60 | 8,2 % |
| 2024 | 79 | 10,7 % |
| 2025 | 116 | 15,8 % |
| 2026 | 127 | 17,3 % |

*Nota.* Elaboración propia con metadatos de OpenAlex recuperados el 10 de noviembre de 2026. Los porcentajes pueden presentar diferencias de redondeo.

El corpus está compuesto por 725 artículos y 10 revisiones según el tipo asignado por OpenAlex. El inglés domina con 674 registros (91,7 %); el español reúne 26 (3,5 %) y el portugués 6 (0,8 %). Los 29 registros restantes corresponden a otros idiomas. Esta concentración evidencia un sesgo lingüístico del conjunto recuperado y justifica el complemento regional, pero no autoriza a inferir que la investigación latinoamericana sea inexistente.

Las revistas con mayor presencia fueron *Annals of Tourism Research* con 36 registros, *Tourism Economics* con 20, *Current Issues in Tourism* con 17 y *Tourism Management* con 16. También se encontraron 17 registros sin fuente informada. Estas frecuencias describen dónde se publicaron los trabajos recuperados; no constituyen una clasificación de calidad editorial.

### 2.1.4 Tendencias temáticas y brecha de investigación

La familia de pronóstico de demanda concentró 351 registros, equivalentes al 47,8 % del corpus OpenAlex. Las búsquedas de BI y decisiones reunieron 173 registros (23,5 %), mientras que la familia orientada a operadores, paquetes y salidas alcanzó 120 (16,3 %). Las curvas y anticipación de reservas representaron 51 registros (6,9 %); los dashboards e indicadores, 21 (2,9 %); la búsqueda en español, 21 (2,9 %); y la búsqueda en portugués, 4 (0,5 %). Un registro puede pertenecer a más de una búsqueda, por lo que estas frecuencias reflejan recuperación por familia y no categorías temáticas mutuamente excluyentes.

La literatura revisada confirma la convergencia de dos líneas. La primera transforma datos turísticos en indicadores, reportes y visualizaciones para comprender el desempeño y apoyar decisiones. La segunda utiliza modelos estadísticos y de aprendizaje automático para anticipar demanda. Mariani et al. (2018) identificaron un campo creciente de BI y big data en turismo, aunque fragmentado en sus fuentes, métodos y formas de uso. Jiménez-Partearroyo et al. (2024) actualizaron esta discusión al diferenciar la función integradora y descriptiva de BI de la orientación predictiva y exploratoria de business analytics. En el ámbito del pronóstico, Song et al. (2019) documentaron la evolución desde series temporales y econometría hacia inteligencia artificial y métodos combinados, sin encontrar un método universalmente superior.

La principal brecha no consiste en una ausencia absoluta de estudios, sino en la diferencia entre sus unidades de análisis y la necesidad del proyecto. Una parte importante de la literatura pronostica llegadas agregadas a destinos, demanda diaria de atracciones u ocupación hotelera. Los estudios recientes aportan criterios valiosos sobre variables, horizontes, curvas de reserva, partición temporal e interpretabilidad (Dowlut & Gobin-Rahimbux, 2023; Li et al., 2024; Viverit et al., 2023), pero no validan directamente la estimación de turistas para una salida concreta de una operadora. En consecuencia, la investigación adopta esos principios metodológicos y los adapta a la unidad “salida turística”, sin trasladar automáticamente algoritmos ni resultados de precisión obtenidos en otros contextos.

La bibliometría permite concluir que existe base suficiente para articular datos, BI, analítica descriptiva y pronóstico turístico. A la vez, muestra la necesidad de definir de forma explícita la unidad de análisis, el momento de predicción y la relación entre reservas, turistas y capacidad. Estas decisiones conectan la revisión con los objetivos de determinar variables e indicadores, diseñar la arquitectura analítica y especificar el componente predictivo.

## 2.2 Marco teórico conceptual

El marco conceptual define los términos que articulan el problema y la solución: turismo, producto, operadora, planificación, información, inteligencia de negocios y calidad de datos. Estas definiciones establecen un vocabulario común para interpretar los apartados posteriores.

### 2.2.1 Turismo, producto y operadora de turismo

La Ley General de Turismo de Bolivia define el turismo como una actividad vinculada al desplazamiento temporal de personas fuera de su residencia habitual y reconoce conceptos relacionados como turista, atractivo turístico, destino y prestador de servicios. Asimismo, incluye a las empresas operadoras de turismo receptivo entre los prestadores reconocidos y establece la importancia de disponer de información sobre oferta, demanda y calidad de las actividades turísticas (Estado Plurinacional de Bolivia, 2012).

Dentro de ese marco, un producto turístico articula atractivos, servicios y condiciones de un destino. Para esta investigación se requiere además una definición operacional que no aparece expresamente en la norma: la salida turística será la realización programada de un producto turístico en fechas determinadas, con capacidad, precio y condiciones operativas propias. Esta definición permite distinguir el producto general —por ejemplo, un paquete o recorrido— de cada instancia concreta que debe planificarse.

La operadora de turismo constituye el contexto organizacional del caso de estudio, pero no se atribuye la aplicación a una empresa real registrada. Su actividad se representa mediante datos simulados sobre paquetes, destinos, reservas, turistas y fechas. El propósito no es evaluar la gestión de una organización existente, sino diseñar una solución coherente con decisiones habituales de planificación comercial y operativa.

### 2.2.2 Planificación comercial y operativa

Planificar significa decidir anticipadamente qué se ofrecerá, cuándo, con qué recursos y bajo qué condiciones. En el plano comercial interesa conocer la demanda, comparar productos, observar el ritmo de reservas y orientar acciones de promoción o venta. En el plano operativo interesa dimensionar capacidad, preparar recursos y detectar salidas con ocupación esperada insuficiente o cercana al límite.

Ambos planos se relacionan: una promoción puede modificar reservas y ocupación, mientras que una restricción de capacidad condiciona las decisiones comerciales. Por ello, la información analítica debe vincular demanda, oferta, tiempo y recursos. Ibrahim y Handayani (2022) identifican entre las funciones de BI turística los reportes, dashboards, indicadores de desempeño, tendencias, planificación y pronóstico. Jiménez-Partearroyo et al. (2024) también relacionan BI y analítica con demanda, eficiencia operativa, asignación de recursos y toma de decisiones. Estas funciones sustentan el valor esperado de la solución, pero no demuestran todavía un impacto real en una operadora.

### 2.2.3 Dato, información, indicador y decisión

Un dato representa un registro elemental, como la fecha de una reserva, el número de turistas o el precio de un paquete. Adquiere valor informativo cuando se integra, contextualiza y relaciona con una pregunta. Un indicador resume esa información mediante una regla definida y permite observar una condición relevante, por ejemplo turistas confirmados, ocupación, anticipación promedio o variación respecto de un periodo anterior.

La diferencia es importante porque acumular registros o construir gráficos no garantiza apoyo a decisiones. Cada indicador debe declarar qué mide, cuál es su unidad, qué periodo utiliza, qué estados incluye y qué decisión pretende orientar. El Instituto Nacional de Estadística (2025) distingue en el ámbito hotelero llegadas, pernoctaciones, capacidad y ocupación, y documenta controles de consistencia aplicados a registros administrativos. Aunque esas variables no equivalen directamente a las de una salida turística, ilustran la necesidad de conservar definiciones y reglas de cálculo estables.

La decisión es el uso de información para elegir o ajustar una acción. El sistema de apoyo no reemplaza el criterio del responsable: organiza evidencia para comparar alternativas, detectar señales y comprender estimaciones. Por tanto, los indicadores y predicciones deben acompañarse de contexto, filtros, fecha de actualización y límites de interpretación.

### 2.2.4 Inteligencia de negocios y analítica de datos

La inteligencia de negocios puede entenderse como el conjunto de procesos y componentes que integran datos, los transforman en información y los presentan mediante métricas, reportes y visualizaciones para apoyar decisiones. En turismo, sus retos abarcan fuentes heterogéneas, limpieza, calidad, privacidad, integración y correspondencia con problemas de gestión (Mariani et al., 2018). Ibrahim y Handayani (2022) agregan dimensiones organizacionales, humanas, de procesos y tecnológicas que condicionan su adopción.

La analítica descriptiva responde principalmente qué ocurrió y cómo se comporta la operación conocida. Resume datos históricos o actuales mediante conteos, razones, tendencias, comparaciones y segmentaciones. Un dashboard constituye una forma de presentar estos resultados, pero su utilidad depende de la definición de indicadores y no solo de su apariencia visual.

La analítica predictiva utiliza patrones históricos y variables disponibles para estimar un resultado futuro. En turismo suele aplicarse a llegadas, ocupación o demanda, mediante series temporales, modelos econométricos, aprendizaje automático o combinaciones de métodos (Song et al., 2019). Predicción y pronóstico se utilizan en este trabajo para referirse a la estimación anticipada de la cantidad de turistas, conservando el horizonte y momento de corte como elementos explícitos.

BI y analítica predictiva no son componentes aislados. Jiménez-Partearroyo et al. (2024) plantean una relación complementaria: BI aporta infraestructura de datos, indicadores y comprensión del desempeño, mientras que business analytics amplía la capacidad de explorar y anticipar resultados. En el proyecto, la descripción permitirá comprender salidas pasadas y vigentes; la predicción estimará turistas esperados para apoyar decisiones antes de la fecha de realización.

### 2.2.5 Aplicación web y sistema de apoyo a decisiones

Una aplicación web analítica conecta fuentes de datos, reglas de procesamiento y una interfaz accesible para el usuario. Bustamante et al. (2020) presentan una plataforma turística organizada en capas de fuentes y extracción, integración, procesamiento y visualización. Este antecedente muestra la conveniencia de separar responsabilidades y definir dimensiones, métricas y granularidad antes de construir la presentación web.

En esta investigación, la aplicación propuesta se concibe como un sistema de apoyo a decisiones porque combinará datos transaccionales, indicadores descriptivos y estimaciones en una interfaz de consulta. Su finalidad es facilitar interpretación y planificación; no automatizar decisiones ni ocultar la incertidumbre del pronóstico. La arquitectura concreta, sus contratos y componentes serán desarrollados en las especificaciones de diseño posteriores.

### 2.2.6 Calidad de datos y datos simulados

La calidad analítica depende de que los datos sean completos, consistentes, trazables y temporalmente interpretables. Mariani et al. (2018) e Ibrahim y Handayani (2022) señalan la integración y calidad como condiciones de BI, mientras que Bustamante et al. (2020) evidencia la necesidad de integrar fuentes heterogéneas antes del análisis. En el contexto boliviano, el Instituto Nacional de Estadística (2025) documenta controles de completitud, atípicos, faltantes, codificación y coherencia temporal sobre registros administrativos turísticos.

El caso de estudio utiliza datos simulados. Estos permiten comprobar reglas, flujos, formatos y coherencia interna del diseño, pero no representan el comportamiento observado de una empresa o mercado. En consecuencia, cualquier patrón, indicador o precisión obtenida con ellos deberá identificarse como resultado de simulación. Su propósito será valorar la viabilidad técnica y metodológica, no demostrar impacto comercial ni generalizar demanda real.

## 2.3 Marco teórico específico

El marco específico traslada los conceptos generales a la unidad de análisis de la investigación. Se desarrollan las variables, indicadores, cortes temporales, criterios de evaluación y decisiones arquitectónicas necesarias para estimar turistas y apoyar la planificación de cada salida.

### 2.3.1 Demanda turística y unidad de análisis

La demanda turística varía a través del tiempo y puede depender de estacionalidad, precios, calendario, condiciones económicas, eventos y comportamiento de búsqueda o reserva. Song et al. (2019) muestran que esta complejidad ha dado lugar a múltiples familias de pronóstico y que ningún método domina en todos los escenarios. Dowlut y Gobin-Rahimbux (2023) identifican datos históricos, índices de búsqueda y factores contextuales entre las variables utilizadas en estudios recientes. Li et al. (2024), por su parte, combinan series temporales y variables externas en varios horizontes, aunque con un volumen y complejidad superiores a los inicialmente disponibles en este proyecto.

La unidad de análisis condiciona la interpretación. Llegadas a un país, visitantes diarios de un atractivo, habitaciones ocupadas y turistas de una salida son resultados diferentes. Para la propuesta, la unidad será una salida turística programada y la variable objetivo será la cantidad de turistas esperada en esa salida. Esta es una decisión de diseño derivada del problema, no una variable validada directamente por la literatura revisada.

### 2.3.2 Reservas, turistas, capacidad y ocupación

Una reserva representa una transacción o compromiso de compra; puede incluir uno o varios turistas. Por ello, contar reservas no equivale a contar personas. La capacidad representa el número máximo planificado de turistas que puede atender una salida. La ocupación relaciona turistas y capacidad mediante una razón, mientras que la disponibilidad expresa los cupos restantes bajo las reglas operativas definidas.

Estas diferencias deben preservarse en el modelo de datos y los indicadores. La fuente oficial boliviana distingue llegadas, pernoctaciones, habitaciones, camas ocupadas y capacidad instalada en hospedaje (Instituto Nacional de Estadística, 2025). Su unidad no es la salida turística, pero demuestra que indicadores próximos requieren definiciones separadas. En el diseño propuesto, la cantidad estimada de turistas será el resultado predictivo principal y la ocupación esperada se derivará al dividir esa estimación entre la capacidad planificada.

### 2.3.3 Anticipación y curvas de reserva

Las reservas se acumulan durante los días o semanas anteriores al servicio. Su trayectoria puede expresarse mediante una curva de reserva, donde cada punto representa la demanda acumulada a cierta distancia de la fecha de realización. De esta curva se derivan conceptos como anticipación, ritmo de reservas y variación reciente.

Viverit et al. (2023) estudian curvas hoteleras y muestran que distintas fechas pueden presentar patrones y horizontes informativos diferentes. Evalúan estimaciones a 7, 14, 30 y 50 días antes de la llegada, y advierten que rupturas contextuales pueden alterar los agrupamientos históricos. La transferencia a este proyecto es conceptual: una salida también acumula turistas reservados antes de realizarse, pero no se asume que deba emplearse el mismo algoritmo ni los mismos cortes.

El momento de corte determina qué información estaba disponible cuando se produjo una predicción. Si se estima la demanda 30 días antes de la salida, no deben utilizarse reservas realizadas después de ese día. Definir cortes comparables permite estudiar cómo cambia la incertidumbre conforme se aproxima la salida y evita evaluar el modelo con información futura.

### 2.3.4 Indicadores comerciales y operativos

Los indicadores deben responder a preguntas de planificación. En el plano comercial pueden considerarse turistas reservados, número de reservas, ingresos confirmados, precio promedio, anticipación y ritmo reciente. En el plano operativo resultan pertinentes capacidad, ocupación confirmada, cupos disponibles, ocupación esperada y diferencias entre lo confirmado y lo estimado.

Ibrahim y Handayani (2022) señalan que los marcos de BI turística combinan métricas de desempeño, tendencias, comparación, planificación y pronóstico. Jiménez-Partearroyo et al. (2024) vinculan BI y analítica con demanda, eficiencia y asignación de recursos. Estas fuentes justifican organizar información alrededor de decisiones, pero la fórmula, periodicidad y regla de inclusión de cada indicador corresponderán al diseño detallado. No se incorporará una métrica solo porque el dato exista.

### 2.3.5 Variables y preparación de datos

Las variables candidatas para el componente predictivo pueden agruparse en cuatro familias. Las temporales incluyen mes, temporada, día de la semana, feriados, anticipación y días restantes. Las de producto describen paquete, destino, tipo de tour, duración, precio y capacidad. Las variables de reserva resumen demanda acumulada, ritmo reciente, cantidad de operaciones y tamaño de los grupos. Las variables de contexto comprenden eventos o señales externas disponibles antes del corte.

La literatura respalda estas familias, pero no garantiza que todas sean útiles en el caso. Song et al. (2019) recomiendan considerar datos desagregados y cambios estructurales; Dowlut y Gobin-Rahimbux (2023) muestran que la selección depende del dominio y la disponibilidad; Viverit et al. (2023) destacan la trayectoria de reservas; y Li et al. (2024) incorporan información externa y varios horizontes. La selección final deberá basarse en disponibilidad, calidad, relación con el objetivo y conocimiento previo al momento de estimación.

Antes de analizar, los datos deben integrarse y transformarse de manera reproducible. La preparación incluye identificar salidas, normalizar fechas, consolidar turistas por reserva, aplicar estados válidos, calcular capacidad y construir observaciones por corte temporal. También debe conservarse el vínculo con el dato original para explicar cada indicador o predicción. Esta capa permanece propuesta y no se presenta como implementada.

### 2.3.6 Formulación del problema predictivo y fuga de información

El problema predictivo se formula como la estimación de la cantidad final de turistas de una salida usando únicamente información conocida en un corte anterior a su realización. Cada observación debe identificar la salida, la fecha de corte, los turistas acumulados hasta ese momento, las características del producto y otras variables disponibles. El horizonte expresa la distancia entre corte y salida.

Existe fuga de información cuando el entrenamiento o la predicción utiliza datos que en la práctica solo se conocerían después del corte. Ejemplos son el total final de turistas, reservas posteriores, ingresos finales o indicadores calculados con toda la trayectoria. La separación temporal aplicada por Li et al. (2024) y los horizontes explícitos de Viverit et al. (2023) sustentan la necesidad de respetar el orden temporal. En el diseño, las particiones de entrenamiento, validación y prueba deberán preservar esa secuencia y evitar que observaciones futuras influyan en las pasadas.

### 2.3.7 Línea base, métricas e interpretabilidad

La evaluación de un modelo requiere compararlo con una línea base comprensible. Una referencia sencilla puede ser el promedio histórico de salidas similares, el último valor disponible o una regla basada en la demanda acumulada. Song et al. (2019) enfatizan que no existe un método universalmente mejor; Li et al. (2024) comparan su propuesta con varias líneas base y horizontes. Por tanto, la sofisticación algorítmica no será un criterio suficiente de selección.

Entre las métricas frecuentes se encuentran MAE, RMSE y errores relativos (Dowlut & Gobin-Rahimbux, 2023). MAE expresa el error promedio en la unidad de turistas y facilita interpretación operativa. RMSE penaliza con mayor intensidad los errores grandes. Las métricas relativas pueden ayudar a comparar escalas, pero se vuelven inestables cuando los valores reales son cercanos a cero. El diseño posterior definirá el conjunto final de métricas y deberá reportarlas por horizonte y, cuando sea pertinente, por tipo de producto o nivel de demanda.

La interpretabilidad permite comprender por qué una estimación cambia y qué variables se relacionan con ella. Li et al. (2024) incorporan mecanismos de atención e importancia de variables, pero tales medidas no demuestran causalidad. Para el sistema propuesto, la explicación deberá ser proporcional al método elegido: mostrar variables utilizadas, corte, horizonte, intervalo o rango de incertidumbre y advertencias de uso puede ser más útil que presentar únicamente una cifra.

### 2.3.8 Arquitectura analítica e integración web

Una solución analítica requiere conectar el sistema transaccional con una capa de preparación, servicios analíticos y una interfaz. Bustamante et al. (2020) organizan una plataforma de BI turística en fuentes y ETL, integración, procesamiento y visualización. Jiménez-Partearroyo et al. (2024) destacan la complementariedad entre infraestructura BI y capacidades analíticas. Estos antecedentes respaldan la separación de responsabilidades, aunque no determinan tecnologías concretas.

En el estado objetivo, los registros de reservas, turistas, paquetes y fechas alimentarán una preparación controlada. El backend aplicará reglas e indicadores comunes y expondrá resultados descriptivos y predictivos; el frontend ofrecerá filtros, comparaciones y explicaciones. Esta arquitectura es TO-BE: permanece en estado propuesto hasta que una spec posterior defina contratos, datos y criterios de aceptación, y solo podrá declararse implementada o probada con evidencia técnica.

### 2.3.9 Actualización, límites y uso responsable

Los patrones turísticos pueden cambiar por temporada, producto, comportamiento de compra o rupturas externas. Viverit et al. (2023) muestran cómo una alteración como la pandemia modifica curvas y agrupamientos; Li et al. (2024) reconoce la necesidad de validar los modelos en otros contextos. En consecuencia, el diseño deberá prever monitoreo, comparación periódica con la línea base y recalibración cuando el error o las condiciones cambien.

La predicción será un apoyo y no una decisión automática. Sus resultados deberán presentarse junto con la demanda confirmada, la capacidad, el horizonte y los límites de los datos. Al trabajar con información simulada, la validación inicial demostrará coherencia y viabilidad del diseño, no desempeño real de mercado. Esta delimitación conserva la relación entre teoría, problema y propuesta sin anticipar resultados que todavía no existen.

En síntesis, el marco específico establece que la solución debe diferenciar reservas, turistas, capacidad y ocupación; construir variables disponibles antes del corte; evaluar modelos en orden temporal contra una línea base; comunicar incertidumbre e integrar los resultados dentro de una arquitectura web trazable. Estos principios fundamentan los objetivos de determinar indicadores, diseñar la arquitectura y especificar la estimación de turistas por salida, mientras que sus decisiones técnicas concretas serán desarrolladas en las siguientes etapas de la monografía.
