# Capítulo II — Marco teórico

Este capítulo desarrolla los fundamentos que sostienen el modelo de planificación propuesto. La revisión se organiza por su función dentro del problema: primero se examinan antecedentes sobre inteligencia de negocios, analítica y pronóstico turístico; después se precisan los conceptos de planificación, KPI y OKR; a continuación se definen los fundamentos específicos para analizar y predecir la demanda por salida; finalmente se establece el marco normativo boliviano aplicable. La síntesis no pretende trasladar automáticamente resultados de hotelería o destinos hacia una operadora, sino identificar principios metodológicos que puedan adaptarse con límites explícitos.

## 2.1 Antecedentes investigativos

Los antecedentes seleccionados muestran dos líneas relacionadas. La primera estudia cómo la inteligencia de negocios y la analítica apoyan decisiones en turismo. La segunda analiza la evolución del pronóstico de demanda, desde métodos convencionales hasta técnicas de aprendizaje automático. Ambas líneas resultan necesarias: la primera explica cómo convertir datos en información utilizable; la segunda aporta criterios para anticipar la demanda sin tratar una estimación como certeza.

### 2.1.1 Inteligencia de negocios y analítica en turismo

Ibrahim y Handayani (2022) revisaron marcos de inteligencia de negocios aplicados a organizaciones turísticas. Entre las funciones identificadas aparecen análisis de datos, reportes, tableros, visualización, métricas, KPI, indicadores de tendencia, herramientas de planificación y pronóstico. Los autores también organizan problemas de implementación vinculados con organización, personas y tecnología. Esta amplitud es relevante porque confirma que una solución analítica no se reduce a elegir gráficos: requiere definir usuarios, decisiones, datos, procesos y condiciones técnicas.

Para la presente investigación, ese antecedente respalda tres decisiones. Primero, la analítica descriptiva debe responder preguntas de planificación y no acumular métricas sin propósito. Segundo, la predicción se incorpora como una función complementaria dentro de una arquitectura de información. Tercero, los problemas de calidad, adopción e integración deben exponerse junto con los resultados. Sin embargo, la revisión cubre múltiples sectores turísticos y no estudia específicamente salidas programadas; por ello, sus funciones se utilizan como marco y se adaptan a la unidad de análisis definida.

Jiménez-Partearroyo et al. (2024) examinan la contribución de la inteligencia de negocios y la analítica de negocios al turismo, relacionándolas con innovación estratégica, desafíos operativos y participación del cliente. Su trabajo refuerza que el valor de estas capacidades depende de cómo se integran en las decisiones y no solamente de la disponibilidad de tecnología. La distinción es central para esta monografía: calcular ocupación, ritmo de reservas o una demanda estimada no constituye por sí mismo un modelo de planificación. La información necesita una prioridad, responsables, criterios de revisión y acciones asociadas.

La transferencia hacia el caso se realiza en un nivel funcional. Las publicaciones respaldan la utilidad de integrar datos, indicadores, tendencias y pronósticos, pero no demuestran que una operadora boliviana obtendrá mejoras por implementar el modelo. El caso utiliza datos simulados y evalúa coherencia y viabilidad técnica; no replica las organizaciones, muestras ni métodos empíricos de los estudios revisados.

### 2.1.2 Evolución del pronóstico de demanda turística

Song et al. (2019) revisan cinco décadas de investigación sobre pronóstico de demanda turística y agrupan métodos de series temporales, econométricos, basados en inteligencia artificial y de juicio. Su conclusión metodológica más relevante es que los métodos se han diversificado y combinado, pero no existe una técnica universalmente superior para todos los contextos. El desempeño depende del problema, la granularidad, el horizonte, las variables y la calidad de los datos. Esta conclusión justifica comparar candidatos con una línea base en lugar de seleccionar un algoritmo complejo por anticipado.

La revisión de Dowlut y Gobin-Rahimbux (2023) se concentra en técnicas de aprendizaje profundo para pronosticar demanda y ocupación hotelera. Los autores muestran diversidad de arquitecturas, variables y medidas de error, y advierten que los resultados no son directamente comparables cuando cambian los destinos, horizontes y definiciones de demanda. Para el caso de estudio, esta advertencia es más importante que adoptar una arquitectura concreta: el volumen de información por salida puede ser insuficiente para modelos profundos, y el método deberá ajustarse al tamaño y estructura del conjunto disponible.

Li et al. (2024) presentan un marco basado en transformadores que integra descomposición robusta, optimización de hiperparámetros y predicción multivariable. El estudio representa la evolución reciente hacia modelos capaces de capturar relaciones temporales complejas y abordar robustez e interpretabilidad. No obstante, sus conjuntos, escala y objetivo difieren de la estimación de turistas finales por salida. En esta monografía funciona como evidencia de posibilidades metodológicas y de la necesidad de controlar ajuste, costo e interpretación, no como obligación de implementar un transformador.

### 2.1.3 Curvas de reserva y horizontes previos a la salida

Viverit et al. (2023) proponen agrupar fechas de estancia según la forma de sus curvas históricas de reserva y generar pronósticos en diferentes horizontes antes de la llegada. El antecedente demuestra que la demanda acumulada no sigue necesariamente un patrón único: algunas fechas reciben reservas con gran anticipación y otras concentran el crecimiento cerca de la prestación. También muestra que la semejanza de curvas puede ser más informativa que utilizar de forma automática el periodo inmediatamente anterior.

La salida turística comparte con la estancia hotelera una característica temporal: las reservas se acumulan antes de una fecha de servicio. Esta similitud permite transferir tres principios. La demanda debe observarse en cortes previos comparables; el patrón de acumulación puede variar entre grupos; y la evaluación debe utilizar únicamente información conocida en cada corte. No se transfieren, en cambio, la definición de habitación, los supuestos de revenue management ni los resultados de precisión obtenidos en hoteles.

Los cortes de 30, 14 y 7 días definidos en el estudio responden a esa lógica. El corte de 30 días ofrece anticipación para revisar iniciativas; el de 14 días permite actualizar la trayectoria; y el de 7 días aproxima el estado cercano al inicio. La selección no implica que los tres horizontes sean igualmente útiles. Su evaluación deberá mostrar cuánto cambia el error a medida que se incorpora información reciente y si existe historia suficiente para sostener cada estimación.

### 2.1.4 Síntesis crítica de antecedentes

Los antecedentes convergen en que la información puede mejorar la visibilidad de un problema turístico, pero difieren en unidad, escala y finalidad. Las revisiones de inteligencia de negocios abarcan organizaciones y destinos; los estudios predictivos se concentran principalmente en llegadas u ocupación hotelera; y las técnicas recientes requieren volúmenes y estructuras que no pueden suponerse en el caso. La contribución de la monografía consiste en articular estos conocimientos con un ciclo de planificación por salida y no en reproducir un modelo previo.

**Tabla 3. Aporte y transferencia de los antecedentes académicos**

| Fuente | Aporte utilizado | Transferencia al caso | Elemento que no se transfiere |
|---|---|---|---|
| Ibrahim y Handayani (2022) | Funciones y problemas de BI turística | Catálogo de funciones descriptivas y de planificación | Un marco organizacional completo |
| Jiménez-Partearroyo et al. (2024) | Integración de BI/BA con decisiones y capacidades | Analítica subordinada a la planificación | Impactos observados en otros contextos |
| Song et al. (2019) | Evolución y diversidad de métodos | Comparar línea base y candidatos | Preferencia universal por un algoritmo |
| Dowlut y Gobin-Rahimbux (2023) | Métodos profundos y heterogeneidad de evaluación | Adecuar complejidad al volumen de datos | Resultados hoteleros de precisión |
| Viverit et al. (2023) | Curvas de reserva y horizontes | Cortes 30, 14 y 7 días | Equivalencia entre habitaciones y turistas |
| Li et al. (2024) | Robustez, ajuste e interpretabilidad reciente | Criterios para evaluar candidatos avanzados | Uso obligatorio de transformadores |

*Nota.* Elaboración propia a partir de las fuentes indicadas.

## 2.2 Marco teórico conceptual

El marco conceptual define las relaciones entre planificación, medición, acción y aprendizaje. Su función es impedir confusiones frecuentes, como utilizar KPI y KR como sinónimos, considerar una iniciativa terminada como un resultado alcanzado o presentar un pronóstico como una decisión automática. Los conceptos se adaptan al alcance de una operadora simulada y a un ciclo trimestral demostrativo.

### 2.2.1 Planificación de salidas turísticas

En esta investigación, planificar una salida significa preparar decisiones antes de su inicio mediante una secuencia explícita de prioridades, evidencia y revisión. La planificación relaciona qué cambio se busca, cómo se medirá, qué señales tempranas existen, qué acciones se intentarán y en qué momentos se revisarán. No equivale a programar una fecha ni a consultar una lista de reservas, aunque ambas actividades aportan insumos.

La salida programada funciona como unidad de coordinación. En ella confluyen una oferta concreta, fechas, capacidad, reservas, turistas, pagos y recursos necesarios. La planificación puede incorporar dimensiones comerciales —por ejemplo, anticipación y ritmo de reservas— y operativas —por ejemplo, capacidad y confirmación de recursos— sin convertirlas en dos investigaciones separadas. Ambas contribuyen al objetivo común de preparar salidas con mayor anticipación y evidencia.

### 2.2.2 Datos, información y evidencia para decidir

Un dato representa un registro elemental, como la fecha de una reserva, el estado de una salida o un turista asociado. La información surge cuando esos registros se organizan con una regla y un contexto, por ejemplo, turistas confirmados por salida a catorce días del inicio. La evidencia para planificar incorpora además procedencia, fecha de cálculo, calidad y límites, de modo que una persona pueda valorar si la señal es suficiente para sustentar una decisión.

Esta progresión es importante porque un valor sin contexto puede inducir interpretaciones incorrectas. Una ocupación de 50 % significa algo distinto a treinta días que a un día del inicio. Del mismo modo, un pronóstico sin horizonte, versión o medida histórica de error no expresa su incertidumbre. El modelo deberá presentar conjuntamente valor, corte temporal, fuente y advertencias.

### 2.2.3 Métricas e indicadores clave de desempeño

Una métrica cuantifica una característica; un KPI selecciona una medida especialmente relevante para interpretar el desempeño de un proceso o resultado. El material del módulo diferencia KPI de eficacia, relacionados con el logro, y de eficiencia, relacionados con el uso de recursos. También distingue el KPI, que puede monitorear una condición de manera continua, del KR, que asigna a una medida una línea base, una meta y un periodo de cambio (Diplomado en Gestión Industrial y Analítica de Datos, 2026).

En el caso, reservas, turistas, capacidad e ingresos son métricas básicas. Ocupación, anticipación de reserva, porcentaje de salidas que alcanzan un umbral a tiempo o error predictivo pueden funcionar como KPI si resultan decisivos para planificar. Un KPI se convierte en medida de un KR cuando se formula el cambio esperado, por ejemplo, incrementar desde una línea base hasta una meta la proporción de salidas que alcanza el umbral de ocupación antes de catorce días.

### 2.2.4 Objetivos y resultados clave

OKR relaciona un objetivo cualitativo con resultados clave medibles. El objetivo expresa una dirección significativa y comprensible; el KR describe una evidencia de avance o logro. La formulación debe conservar pocos elementos para mantener el enfoque y evitar que el sistema se convierta en un inventario de actividades. Según el material del módulo, un KR puede estructurarse mediante verbo de cambio, métrica, línea base, meta y plazo (Diplomado en Gestión Industrial y Analítica de Datos, 2026).

Schett (2026) sostiene que los OKR producen valor cuando conectan intención estratégica, resultados y acciones dentro de un sistema de responsabilidad y conversaciones. Los resultados clave no deben permanecer como deseos desconectados del trabajo, y las acciones necesitan alinearse con aquello que pretenden modificar. Para la propuesta, esta relación se expresa como `objetivo → KR → evidencia → iniciativa → revisión`.

Un KR no es una tarea. Construir un tablero, ejecutar una campaña o configurar un algoritmo son productos o iniciativas. Se convierten en resultados solo si la investigación justifica expresamente un KR de entrega, situación que debe utilizarse con cautela. El modelo prioriza cambios observables en las salidas y utiliza el desarrollo tecnológico como medio.

### 2.2.5 Iniciativas como hipótesis de acción

Las iniciativas describen qué se intentará para influir en un KR. El módulo de Gestión Tecnológica las trata como hipótesis: una actividad puede ejecutarse completamente sin producir el cambio esperado. Por ello, deben tener relación con uno o varios KR, responsable, plazo, forma de verificación e interdependencias. Su priorización puede considerar impacto esperado, confianza y facilidad o esfuerzo (Diplomado en Gestión Industrial y Analítica de Datos, 2026).

Esta interpretación introduce flexibilidad sin perder dirección. El equipo mantiene el compromiso con el objetivo y los resultados, pero puede ajustar o abandonar una iniciativa si la evidencia no muestra contribución. Para una salida con ritmo inferior al esperado, por ejemplo, una acción promocional es una hipótesis comercial; no constituye por sí misma una mejora de ocupación. La ocupación observada y su evolución permiten evaluar la hipótesis.

### 2.2.6 Check-ins y retrospectiva

El check-in es una revisión breve y periódica del avance, la confianza, los obstáculos y las próximas acciones. Su propósito no es actualizar porcentajes por rutina, sino facilitar decisiones durante el ciclo. El material del módulo propone revisar resultados, iniciativas y bloqueos, mientras Schett (2026) enfatiza conversaciones que mantengan el sistema activo y eviten que los OKR queden desconectados del trabajo.

El modelo adopta check-ins semanales dentro de un ciclo trimestral. Cada revisión registra valor actual del KR, confianza, evidencia, obstáculos, decisión sobre iniciativas, responsable y siguiente acción. Al finalizar el trimestre, la retrospectiva compara líneas base, metas y resultados, examina hipótesis y documenta aprendizajes. La retrospectiva no altera cifras para aparentar éxito; explica qué ocurrió, qué se aprendió y qué debe cambiar en el siguiente ciclo.

### 2.2.7 Analítica descriptiva y predictiva

La analítica descriptiva responde qué ocurrió y cuál es el estado actual mediante agregaciones, distribuciones, tendencias y comparaciones. En la propuesta establece líneas base, identifica trayectorias y permite revisar KPI. La analítica predictiva estima un resultado aún no observado a partir de información disponible al momento del cálculo. Su salida debe incluir horizonte, versión, suficiencia y advertencias.

La predicción puede formularse como regresión o clasificación. La regresión estima una cantidad, como el número final de turistas. La clasificación estima la pertenencia a una categoría, como alcanzar o no alcanzar el mínimo de una salida. En este trabajo ambas formulaciones se complementan: la primera aproxima la demanda final y la segunda expresa una probabilidad orientativa respecto de un umbral económico u operativo. Ninguna probabilidad representa certeza ni sustituye el juicio de la persona responsable.

La regresión logística es adecuada para el segundo problema porque transforma una combinación de variables conocidas al corte en un valor entre cero y uno. Ese valor se interpreta como probabilidad estimada de la clase positiva. El Brier score mide el error cuadrático promedio entre probabilidad y resultado; log-loss penaliza con mayor intensidad las predicciones seguras que resultan incorrectas; ROC-AUC resume la capacidad de ordenar casos positivos por encima de negativos; y precisión, sensibilidad y F1 describen el comportamiento después de aplicar un umbral.

Ibrahim y Handayani (2022) sitúan reportes, visualización, KPI, tendencias y pronóstico dentro de las funcionalidades de inteligencia de negocios turística. Jiménez-Partearroyo et al. (2024) refuerzan la necesidad de conectar esas capacidades con decisiones. Por ello, el módulo analítico no se plantea como una pantalla separada del modelo: aporta evidencia a los KR y a la revisión de iniciativas.

**Tabla 4. Diferencias entre elementos del modelo**

| Elemento | Pregunta | Ejemplo en el caso | Error que debe evitarse |
|---|---|---|---|
| Objetivo | ¿Qué cambio prioritario se busca? | Planificar salidas con anticipación y confianza | Convertirlo en una cifra o tarea |
| KR | ¿Cómo se comprobará el avance? | Aumentar salidas que alcanzan un umbral a tiempo | Medir solo ejecución de actividades |
| KPI | ¿Qué condición relevante se monitorea? | Ocupación, anticipación o ritmo de reservas | Acumular métricas sin decisión asociada |
| Iniciativa | ¿Qué se intentará para mover un KR? | Acción comercial o confirmación temprana de recursos | Considerarla éxito por estar terminada |
| Check-in | ¿Qué debe mantenerse o ajustarse? | Revisar avance, confianza y obstáculos | Limitarlo a actualizar porcentajes |
| Predicción | ¿Qué resultado futuro se estima? | Turistas finales esperados por salida | Tratarla como certeza o acción automática |

*Nota.* Elaboración propia con base en el material del módulo, Schett (2026) y las fuentes de analítica turística.

## 2.3 Marco teórico específico

El marco específico traduce los conceptos generales a reglas aplicables a salidas programadas. Define unidad, población, indicadores, curva de reservas, variable predictiva, cortes, evaluación y gobierno de resultados. Estas reglas anticipan el diseño metodológico del Capítulo III sin presentar resultados que todavía no han sido calculados.

### 2.3.1 Salida turística como unidad de análisis

La unidad principal es una salida turística programada, entendida como la realización fechada de un paquete con capacidad y relaciones hacia reservas, turistas y pagos. Esta unidad permite construir una fila analítica por salida y, para predicción, varias observaciones por salida correspondientes a los cortes de 30, 14 y 7 días. La granularidad evita mezclar reservas individuales con resultados finales de salida.

La población histórica elegible comprende salidas cuya información necesaria se encuentre disponible hasta el 13 de noviembre de 2026. Los registros posteriores al corte son prospectivos. Una salida sin capacidad válida puede conservarse para controles de calidad, pero no debe producir ocupación aparente. Una salida sin historia suficiente puede mostrarse descriptivamente y declarar insuficiencia predictiva.

### 2.3.2 Demanda, reservas y turistas finales

La reserva representa una intención o transacción sujeta a estado; el turista constituye la persona asociada a una reserva; y la demanda final del modelo se define como turistas no cancelados vinculados a la salida. La distinción es necesaria porque una reserva puede incluir varias personas y porque las cancelaciones no deben contarse como demanda realizada. Las reglas de inclusión deberán permanecer consistentes entre agregaciones descriptivas y preparación predictiva.

La variable objetivo se expresa como:

```text
turistas_finales_salida = conteo de turistas asociados a reservas no canceladas al cierre de la salida
```

La definición no implica utilizar ese valor antes de tiempo. Para cada corte predictivo, turistas finales es la etiqueta que se observará posteriormente; las variables explicativas solo pueden incluir información conocida hasta la fecha del corte.

### 2.3.3 Capacidad y ocupación

La capacidad representa el máximo válido de turistas previsto para una salida. La ocupación observada relaciona turistas no cancelados con capacidad:

```text
ocupacion_observada (%) = turistas_no_cancelados / capacidad_valida × 100
```

La ocupación esperada utiliza la predicción en el numerador:

```text
ocupacion_esperada (%) = turistas_finales_estimados / capacidad_valida × 100
```

Ambas medidas requieren capacidad positiva. Si la capacidad es nula, ausente o inválida, el modelo debe emitir un estado de calidad y evitar divisiones o porcentajes engañosos. Un valor superior a 100 % no se recorta ni se presenta como ocupación normal: se conserva para revelar una condición de sobrecapacidad o inconsistencia que requiere revisión. La ocupación apoya la interpretación de demanda frente a cupos, pero no decide automáticamente aumentar capacidad, promocionar o cancelar.

### 2.3.4 Curva de reservas y ritmo de demanda

Una curva de reservas representa la acumulación de demanda conforme se acerca la fecha de la salida. Viverit et al. (2023) muestran que las curvas pueden adoptar patrones diferentes y que agrupar fechas semejantes puede aportar información al pronóstico. En el caso, la curva se construye con eventos conocidos antes de cada corte y puede expresarse como turistas o reservas acumuladas por días de anticipación.

El ritmo de demanda describe el cambio entre dos momentos comparables. Un ritmo inferior al histórico o esperado puede generar una señal para el check-in, pero no demuestra por sí mismo la causa del desvío. Las comparaciones deberán segmentarse cuando existan suficientes observaciones por paquete, destino, temporada u otra característica pertinente; si el grupo es demasiado pequeño, se mostrará una referencia más general o un estado de insuficiencia.

### 2.3.5 Diseño de cortes predictivos

Cada corte crea una fotografía temporal de la salida. Para una salida con fecha de inicio `t`, los cortes se ubican en `t-30`, `t-14` y `t-7`. Las variables pueden incluir demanda acumulada al corte, capacidad, anticipación media disponible, ritmo reciente, paquete, destino y calendario, siempre que el valor existiera en ese momento. Los cambios posteriores quedan excluidos.

El horizonte de 30 días es principal porque ofrece mayor tiempo de reacción, aunque previsiblemente contiene menos información acumulada. Los horizontes de 14 y 7 días permiten estudiar actualización y estabilidad. Esta tensión entre anticipación y precisión debe mostrarse en los resultados: una estimación más cercana puede reducir error, pero deja menos tiempo para ajustar iniciativas.

### 2.3.6 Fuga de información y partición temporal

Existe fuga de información cuando el entrenamiento o la predicción utiliza datos que no estaban disponibles en el momento simulado de decisión. Ejemplos son incluir turistas finales, pagos posteriores al corte, estado final o una transformación calculada con todo el periodo. La fuga produce una precisión aparente que no podría reproducirse en uso real.

La separación de entrenamiento y prueba deberá respetar el tiempo. Las salidas más antiguas forman el conjunto de entrenamiento y las posteriores el conjunto de evaluación, sin distribuir aleatoriamente observaciones de una misma salida entre ambos. Si se ajustan hiperparámetros, el procedimiento debe realizarse dentro del periodo de entrenamiento. Estas reglas son consistentes con la importancia del horizonte y la comparabilidad destacada por Viverit et al. (2023) y con la heterogeneidad de evaluaciones revisada por Dowlut y Gobin-Rahimbux (2023).

### 2.3.7 Línea base, modelos candidatos y evaluación

La evaluación de la cantidad comienza con una línea base sencilla. Puede utilizar demanda acumulada al corte o un ajuste histórico de la proporción restante en salidas comparables. Después se comparan candidatos de complejidad controlada, como regresión regularizada y árboles de regresión, siempre que el volumen de datos lo permita. La probabilidad de alcanzar el mínimo se evalúa por separado mediante regresión logística regularizada. Song et al. (2019) justifican la comparación empírica porque ningún método domina todos los contextos; Li et al. (2024) muestran posibilidades de arquitecturas avanzadas, pero también la importancia del ajuste y robustez.

La métrica principal es el error absoluto medio:

```text
MAE = promedio(|turistas_finales_observados - turistas_finales_estimados|)
```

El MAE se interpreta en turistas, lo que facilita explicar el error promedio de la estimación de cantidad. Debe informarse por horizonte y, cuando el tamaño lo permita, por grupos relevantes. Para la clasificación probabilística se emplean Brier score y log-loss como medidas de calidad, ROC-AUC como medida de discriminación y precisión, sensibilidad y F1 para interpretar el umbral seleccionado. Una mejora técnica no es suficiente para atribuir valor empresarial.

### 2.3.8 Incertidumbre, suficiencia y decisión humana

Una estimación debe mostrar fecha de cálculo, horizonte, versión, demanda acumulada, valor esperado, medida de error histórica y advertencias. Cuando existan pocos casos comparables, cambios de distribución o datos inválidos, el resultado debe declarar baja suficiencia. El modelo no rellenará una predicción solo para mantener completa la interfaz.

La decisión permanece en una persona responsable. Un pronóstico bajo puede motivar la revisión de iniciativas, restricciones o información adicional; no activa automáticamente promociones, cambios de capacidad ni cancelaciones. Esta regla mantiene la analítica como evidencia y permite incorporar conocimientos que no están representados en los datos.

### 2.3.9 Integración entre OKR y analítica

La integración se estructura como una cadena trazable:

```text
problema de planificación
→ objetivo prioritario
→ resultados clave
→ KPI y predicción como evidencia
→ iniciativas priorizadas
→ check-in y decisión
→ retrospectiva y aprendizaje
```

Los KPI descriptivos establecen línea base y avance; la predicción introduce una señal anticipada; las iniciativas intentan mover el resultado; y el check-in registra interpretación y decisión. Schett (2026) y el material del diplomado respaldan la necesidad de conectar resultados con acciones y conversaciones. Las fuentes de BI turística respaldan la integración de funciones analíticas, pero la forma concreta de la cadena constituye el diseño propio de la monografía.

### 2.3.10 Calidad, privacidad y reproducibilidad

La calidad comprende referencias válidas, fechas normalizadas, estados conocidos, capacidad positiva, ausencia de duplicados y consistencia entre reservas, turistas y pagos. Cada indicador deberá declarar su fórmula y reglas de inclusión. La simulación conservará semilla, versión, fecha de corte y trazabilidad para poder regenerarse y auditarse.

Aunque los datos son ficticios, el diseño minimiza información personal y presenta resultados agregados. El frontend no necesita recibir colecciones completas para recalcular indicadores; la agregación corresponde a la capa analítica del backend. Estas decisiones reducen exposición y aseguran que distintas interfaces consuman la misma definición.

## 2.4 Marco normativo

El marco normativo delimita el contexto turístico boliviano y las funciones generales de una operadora. No se utiliza para afirmar cumplimiento legal de una empresa real ni para convertir la monografía en una auditoría regulatoria. Su función es asegurar que la unidad y el contexto organizacional sean compatibles con las categorías oficiales.

### 2.4.1 Ley General de Turismo N.º 292

La Ley N.º 292 establece políticas generales y el régimen del turismo en el Estado Plurinacional de Bolivia. Reconoce el turismo como actividad económica estratégica y dispone su desarrollo sustentable. Entre sus objetivos incorpora el fortalecimiento de la capacidad de planificación sobre la base de sistemas de información y estadísticas del sector (Estado Plurinacional de Bolivia, 2012).

La norma define a los prestadores de servicios turísticos e incluye a empresas operadoras de turismo receptivo, además de otros servicios de intermediación, transporte, información, asistencia y guíaje. También establece derechos de los turistas relacionados con el cumplimiento de condiciones y servicios ofertados. Para la investigación, estos elementos respaldan la pertinencia de estudiar información, planificación y preparación del servicio, sin derivar de la ley una obligación específica de utilizar OKR o predicción.

### 2.4.2 Reglamento de las empresas de viajes y turismo

El reglamento oficial diferencia operadoras, agencias y mayoristas. Define a las operadoras como empresas dedicadas a servicios de turismo organizado para el mercado receptivo e interno y les atribuye funciones como organizar paquetes, circuitos, itinerarios, transporte, hospedaje, alimentación, guías y servicios complementarios. También establece obligaciones vinculadas con cumplimiento del servicio, coordinación, seguridad, contacto digital y provisión de información (Ministerio de Culturas y Turismo, s. f.).

Estas funciones justifican que una salida se analice como punto de convergencia entre oferta, demanda y preparación. Sin embargo, el reglamento consultado no muestra una fecha de aprobación inequívoca en su portada; por honestidad bibliográfica se utiliza `s. f.` y se remite al listado oficial vigente. La monografía no evaluará registro, categorización ni cumplimiento documental de una operadora real.

### 2.4.3 Implicaciones normativas para el diseño

El modelo debe respetar tres implicaciones. Primero, la información presentada no puede contradecir condiciones ofrecidas ni ocultar incertidumbre relevante. Segundo, la planificación debe reconocer que una operadora coordina servicios y recursos de terceros, por lo que la capacidad y confirmación operativa son restricciones pertinentes. Tercero, el tratamiento de datos debe mantener finalidad, minimización y presentación agregada, aunque el conjunto utilizado sea simulado.

El marco normativo no autoriza decisiones automáticas ni valida los indicadores seleccionados. Las fórmulas, KR y cortes predictivos se justifican mediante el problema, la metodología y la evidencia del caso. La normativa aporta el contexto de actividad y responsabilidades; el modelo académico define cómo organizar información para planificar.

## 2.5 Modelo conceptual integrado

La revisión permite proponer un modelo conceptual en cinco capas. La primera corresponde al contexto de la operadora y a la salida programada. La segunda reúne datos transaccionales y reglas de calidad. La tercera transforma datos en KPI descriptivos y estimaciones predictivas. La cuarta utiliza OKR para formular resultados e iniciativas. La quinta incorpora check-ins, decisiones y retrospectiva. La aplicación web atraviesa las capas como mecanismo de acceso y trazabilidad, pero no reemplaza ninguna de ellas.

**Tabla 5. Capas del modelo conceptual**

| Capa | Contenido | Producto esperado | Fundamento principal |
|---|---|---|---|
| Contexto | Operadora, paquetes, salidas y restricciones | Unidad y alcance definidos | Ley N.º 292 y reglamento |
| Datos | Reservas, turistas, capacidad, pagos y fechas | Dataset controlado y reproducible | Reglas del caso y calidad |
| Analítica | Líneas base, tendencias, ocupación y pronóstico | Evidencia por salida y corte | Ibrahim y Handayani; Jiménez-Partearroyo et al.; Dowlut y Gobin-Rahimbux; Viverit et al.; Li et al.; Song et al. |
| Planificación OKR | Objetivo, KR, KPI, iniciativas y responsables | Ciclo trimestral alineado | Módulo 5 y Schett (2026) |
| Aprendizaje | Check-ins, decisiones y retrospectiva | Registro de ajustes y aprendizajes | Módulo 5 y Schett (2026) |

*Nota.* Elaboración propia a partir de las fuentes indicadas y del diseño de SPEC 009.

La proposición central es que la analítica adquiere valor para la planificación cuando sus resultados se incorporan en una estructura de prioridades, acciones y revisión. A la inversa, un OKR pierde capacidad de orientación si sus KR carecen de líneas base y evidencia confiable. El modelo integra ambos componentes sin confundirlos: OKR organiza el cambio y la analítica informa su seguimiento.

## 2.6 Síntesis del capítulo

El capítulo estableció que la inteligencia de negocios turística combina funciones descriptivas, visuales y predictivas, pero necesita integración organizacional y criterios de uso. Los antecedentes de pronóstico muestran diversidad de métodos, importancia del horizonte y ausencia de una técnica universal. Las curvas de reserva sustentan cortes previos a la salida, mientras que la evaluación temporal y la línea base evitan una precisión aparente.

En el plano conceptual, se diferenciaron objetivo, KR, KPI, iniciativa, check-in y predicción. En el plano específico, se definieron salida, demanda final, capacidad, ocupación, curva de reservas, cortes, fuga de información, MAE, incertidumbre y decisión humana. El marco normativo confirmó la pertinencia de información y planificación dentro de las funciones turísticas bolivianas. Estos fundamentos orientarán el Capítulo III, donde se documentará el procedimiento para caracterizar datos, calcular indicadores, diseñar el ciclo OKR y evaluar el componente predictivo.
