# Capítulo III Marco práctico

Este capítulo explica cómo se desarrolló la investigación y cómo se obtuvo el diagnóstico que sustenta la propuesta. Primero se presenta el diseño metodológico y luego se exponen los hallazgos verificables del sistema actual, manteniendo separados el AS-IS y la solución TO-BE.

## 3.1 Metodología

La metodología organiza el enfoque, las unidades de análisis, las técnicas, el procedimiento y la estrategia de validación. Su propósito es hacer trazable el paso desde las preguntas de investigación hasta los artefactos de diseño y sus criterios de revisión.

### 3.1.1 Enfoque de investigación

La investigación adopta un enfoque mixto de carácter aplicado, con predominio del diseño. El componente cualitativo se utiliza para interpretar el funcionamiento del sistema, analizar sus artefactos técnicos, delimitar las necesidades de información y relacionarlas con decisiones comerciales y operativas. El componente cuantitativo se aplicará en la definición de indicadores, la construcción de datos simulados, el análisis descriptivo y la evaluación temporal del componente predictivo.

La combinación de ambos componentes responde al problema planteado. La inspección cualitativa permite comprender qué datos existen, cómo se relacionan y qué limitaciones presenta la aplicación. El análisis cuantitativo permite especificar fórmulas, observar patrones simulados y comparar estimaciones. Ninguno de los dos se utiliza para afirmar resultados sobre una empresa real, puesto que el caso de estudio es tecnológico y emplea datos ficticios.

### 3.1.2 Tipo y diseño del estudio

El estudio es aplicado porque busca resolver una necesidad concreta de planificación mediante el diseño de una solución web. Es descriptivo porque caracteriza el estado actual de los datos, relaciones, reportes y brechas analíticas. También es propositivo, ya que su resultado principal será un diseño integral compuesto por modelo de datos, indicadores, arquitectura, componente predictivo, interfaces y estrategia de validación.

El diseño de investigación es no experimental. No se manipula una organización real ni se asignan tratamientos a personas o grupos. La revisión del sistema corresponde a una observación técnica de sus artefactos en el estado disponible. La evaluación posterior utilizará escenarios y datos simulados generados bajo reglas explícitas; por tanto, sus resultados servirán para comprobar coherencia y viabilidad, no para estimar efectos causales o impacto empresarial.

El caso de estudio se sitúa en el contexto de una operadora de turismo representada mediante una aplicación transaccional desarrollada por el autor. El frontend, el backend y la base de datos constituyen el soporte técnico del caso. Esta delimitación permite estudiar un problema concreto sin inventar identidad, procesos, entrevistas o resultados de una empresa externa.

### 3.1.3 Unidades de análisis y fuentes de evidencia

La unidad principal del diseño analítico es la salida turística: la realización programada de un paquete en fechas determinadas y con una capacidad planificada. En el estado actual, esta unidad está representada de forma implícita por los rangos de fecha. En el estado objetivo deberá identificarse de manera inequívoca y relacionarse con reservas, turistas, producto, destino, precio, capacidad y estado.

Para el diagnóstico se utilizaron tres unidades de observación técnica:

- los componentes del frontend relacionados con navegación, gestión y reportes;
- los modelos, controladores, rutas y reglas del backend;
- las colecciones y relaciones del conjunto MongoDB restaurado.

Para la fase analítica posterior, las observaciones corresponderán a salidas simuladas y, cuando el problema predictivo lo requiera, a combinaciones entre salida y momento de corte. No existe una población ni una muestra de personas. Tampoco se aplicaron encuestas o entrevistas. El conjunto actual contiene pocos registros y se utiliza para comprobar relaciones y pantallas, no como muestra estadística representativa.

Las fuentes de evidencia son los repositorios propios, el dump de base de datos, la aplicación levantada, el diagnóstico técnico, las specs, los prototipos y los artefactos analíticos que se produzcan. La bibliografía fundamenta conceptos y criterios, pero no sustituye la verificación técnica del caso.

### 3.1.4 Métodos, técnicas e instrumentos

Se aplican los siguientes métodos y técnicas:

**Análisis documental.** Permite revisar normas, literatura, specs, modelos y documentación del sistema. Sus instrumentos son el protocolo bibliográfico, las notas críticas, la matriz concepto–fuente–objetivo y las listas de verificación académica.

**Inspección técnica de artefactos.** Se utiliza para identificar entidades, relaciones, reglas, estados, reportes y limitaciones del frontend, backend y base de datos. Sus instrumentos son la guía de revisión técnica, las consultas agregadas, el inventario de componentes y el Anexo A.

**Modelado y especificación.** Convierte las necesidades identificadas en requisitos, definiciones de datos, fórmulas, contratos, diagramas e interfaces. Sus instrumentos serán las specs del módulo, el diccionario de datos, la matriz de indicadores, los contratos de API y los prototipos.

**Análisis cuantitativo.** Se aplicará a los datos simulados para calcular distribuciones, tendencias, ocupación, ritmo de reservas y otras métricas especificadas. Los instrumentos serán scripts reproducibles, tablas de control y salidas gráficas con su fuente de datos.

**Modelado predictivo y comparación.** Se utilizará para valorar alternativas que estimen turistas por salida. El instrumento será un proceso reproducible que preserve cortes temporales, compare una línea base con modelos candidatos y registre métricas por horizonte.

**Validación basada en evidencia.** Comprueba trazabilidad, consistencia técnica y utilidad esperada mediante criterios previamente definidos. Sus instrumentos serán matrices de trazabilidad, casos de prueba, escenarios de decisión, listas de control y prototipos. Un juicio de expertos solo se incorporará si se realiza efectivamente y conserva participantes, instrumento, respuestas y análisis; no es requisito para sostener el diseño.

### 3.1.5 Matriz metodológica

**Tabla 3**  
*Matriz metodológica por objetivo específico*

| Objetivo | Actividades principales | Técnica e instrumento | Evidencia o resultado |
|---|---|---|---|
| OE-1. Diagnosticar la gestión de información y las necesidades de planificación | Revisar aplicación, repositorios, modelos, relaciones, reportes y datos existentes | Inspección técnica; guía de revisión; consultas agregadas | Diagnóstico AS-IS, brechas y Anexo A |
| OE-2. Determinar datos, variables e indicadores | Definir unidad, reglas, dimensiones, fórmulas y decisiones asociadas | Modelado; diccionario de datos; matriz de indicadores | Modelo analítico y catálogo trazable de indicadores |
| OE-3. Diseñar arquitectura, analítica descriptiva e interfaces | Separar responsabilidades, definir contratos y prototipar vistas/estados | Especificación; diagramas; contratos de API; prototipos | Arquitectura TO-BE, servicios y diseño de interfaces |
| OE-4. Diseñar la estimación de turistas por salida | Construir dataset por corte, seleccionar línea base y candidatos, definir partición y métricas | Proceso predictivo reproducible; matriz de variables y evaluación | Diseño del componente predictivo y criterios de comparación |
| OE-5. Establecer una estrategia de validación | Verificar trazabilidad, consistencia, escenarios, prototipos y, si existe, implementación | Matriz de validación; casos de prueba; escenarios | Dictamen proporcional al estado alcanzado y límites documentados |

*Nota.* Elaboración propia. Los resultados de OE-2 a OE-5 se producirán en specs posteriores; la tabla define el procedimiento y no declara que ya hayan sido implementados o validados.

### 3.1.6 Procedimiento de investigación

El procedimiento se organiza en seis fases secuenciales con retroalimentación controlada.

La Figura 4 presenta la secuencia y muestra que el ciclo de calidad acompaña todo el proceso. El orden evita diseñar modelos o interfaces antes de delimitar el problema, fundamentarlo y diagnosticar la situación actual.

**Figura 4**  
*Procedimiento de investigación*

![Procedimiento de investigación](figuras/figura-04-procedimiento-investigacion.svg)

*Nota.* Elaboración propia.

**Fase 1. Delimitación del problema.** Se establecen título, pregunta, objetivos, alcance, unidad predictiva y distinción entre diseño e implementación. La salida de esta fase corresponde a las SPEC 000 y 001 y al Capítulo I.

**Fase 2. Fundamentación bibliográfica.** Se ejecuta un protocolo de búsqueda, depuración y selección; se construyen resultados bibliométricos y una matriz conceptual; y se redacta el marco teórico. Esta fase produjo la SPEC 002 y el Capítulo II.

**Fase 3. Diagnóstico AS-IS.** Se inspeccionan frontend, backend y base de datos para identificar entidades, relaciones, reportes, volumen, integridad y brechas. Su salida es el diagnóstico técnico y la sección 3.2.

**Fase 4. Diseño TO-BE.** Se especificarán la salida turística, capacidad, fechas, estados, datos simulados, indicadores, arquitectura, servicios analíticos, interfaces y manejo de errores. Cada componente deberá mantener trazabilidad con una necesidad y un objetivo.

**Fase 5. Diseño predictivo y prototipado.** Se definirá el dataset por salida y corte, la variable objetivo, los predictores admisibles, las particiones temporales, la línea base, los modelos candidatos, las métricas y la forma de comunicar resultados. Si se desarrolla código, su estado se registrará como prototipado, implementado o probado solo con evidencia.

**Fase 6. Validación y cierre.** Se contrastará la propuesta con requisitos, escenarios de planificación y consistencia técnica. Las conclusiones responderán a los objetivos con base en entregables verificables y sin generalizar resultados simulados.

El ciclo SDD se aplica transversalmente en cada fase mediante Plan, Build, auditoría inicial, corrección condicionada y auditoría final. Esto permite que las decisiones queden registradas antes de modificar el diseño y que un entregable no se declare aprobado con hallazgos críticos o importantes abiertos.

### 3.1.7 Tratamiento de datos simulados

La base disponible no contiene volumen ni horizonte suficientes para entrenar y evaluar un modelo defendible. Por ello se diseñará un conjunto histórico ficticio que conserve las reglas del dominio y sea reproducible. La generación deberá utilizar una semilla o configuración controlada y registrar periodo, número de salidas, productos, capacidades, precios, reservas, turistas, estados y fechas.

La simulación deberá respetar al menos las siguientes reglas:

- cada reserva se vinculará con una salida y un producto existentes;
- la cantidad de turistas de una reserva será positiva y coherente con la capacidad;
- las fechas de reserva antecederán a la salida;
- las cancelaciones y estados se generarán mediante reglas explícitas;
- la demanda podrá incorporar estacionalidad y diferencias por producto, pero esas reglas se declararán como supuestos;
- para evitar fuga de información, las variables conocidas después del corte no se utilizarán como predictores;
- los conjuntos de entrenamiento, validación y prueba preservarán orden temporal.

Los resultados obtenidos servirán para detectar errores de diseño, comparar el proceso con una línea base y demostrar que la arquitectura puede manejar el flujo previsto. No permitirán afirmar precisión sobre demanda real, rentabilidad, reducción de costos ni comportamiento de clientes de una empresa.

### 3.1.8 Estrategia de validación

La validación será proporcional al resultado académico principal, que es el diseño. Se aplicarán cuatro niveles mínimos:

1. **Trazabilidad:** cada requisito, dato, indicador, vista y componente predictivo deberá relacionarse con el problema y un objetivo.
2. **Consistencia técnica:** modelos, contratos, fórmulas y diagramas deberán expresar la misma solución y considerar errores, falta de datos y seguridad básica.
3. **Escenarios de decisión:** se comprobará si la propuesta permite interpretar salidas con baja demanda, ocupación cercana al límite, diferencias por producto y cambios en el ritmo de reservas.
4. **Prototipos o pruebas reproducibles:** las interfaces y procesos se evaluarán con casos documentados. Si existe implementación, se agregarán pruebas técnicas acordes con su estado.

Para el componente predictivo, la evaluación deberá comparar una línea base y modelos candidatos mediante métricas compatibles con la cantidad de turistas. La separación temporal evitará que la prueba influya en el entrenamiento. Las métricas se interpretarán junto con el horizonte, la escala y la utilidad operativa; no se elegirá un modelo solo por complejidad.

La categoría `VALIDADO` solo se utilizará cuando exista una matriz que demuestre el cumplimiento del criterio académico acordado. Un diseño completo puede permanecer `ESPECIFICADO`, y una pantalla puede estar `PROTOTIPADA`, sin que ello implique funcionamiento productivo.

### 3.1.9 Consideraciones éticas y límites

No se recolectan datos personales nuevos ni se interviene sobre participantes. Los registros existentes son ficticios y se utilizarán de forma agregada. El diseño aplicará minimización: atributos personales como edad o nacionalidad solo se considerarán si responden a una necesidad justificada y se presentarán de manera que no identifiquen individuos.

Se preservará la autoría de la aplicación y la trazabilidad de los cambios mediante repositorios y documentación. También se distinguirán fuentes académicas, evidencia técnica propia y datos simulados. Las principales limitaciones metodológicas son la ausencia de una empresa real observada, la falta de validación con demanda real y la dependencia inicial de simulación. Estas condiciones no invalidan el diseño, pero restringen las conclusiones a coherencia, utilidad esperada y viabilidad técnica.

## 3.2 Diagnóstico del caso de estudio

El diagnóstico sintetiza la revisión funcional, técnica y de datos realizada sobre la aplicación existente. Se limita a condiciones observables y documentadas, y utiliza esas evidencias para establecer las brechas que debe atender el diseño analítico.

### 3.2.1 Alcance del diagnóstico

El diagnóstico se efectuó mediante inspección de solo lectura del frontend React, el backend Express/Mongoose y la base MongoDB restaurada en Docker. Se revisaron modelos, relaciones, rutas, contextos y reportes, además de conteos agregados de las colecciones. Se excluyeron autenticación, seguridad integral, despliegue, diseño visual general y deuda técnica sin relación directa con el módulo analítico.

La aplicación se encontró operativa como sistema transaccional y constituye una base viable para integrar la propuesta. El diagnóstico no evalúa procesos de una empresa real ni recoge opiniones de usuarios; caracteriza la capacidad técnica del sistema y sus brechas frente a la planificación definida en el problema.

### 3.2.2 Situación funcional y modelo de datos AS-IS

El sistema administra usuarios, personal, turistas, destinos, tipos de tour, paquetes, rangos de fechas, reservas y pagos. Una reserva conecta turistas, paquete, rango de fechas, vendedor, pagos, precio total, estado y fechas de creación o actualización. El paquete aporta destino, tipo de tour, duración, precio e itinerario.

La salida turística no existe como entidad denominada explícitamente de ese modo. `Date_Ranges` cumple ese papel mediante un conjunto de fechas en formato de texto, estado, guías y paquete asociado. Esta estructura permite vincular reservas y producto, pero no contiene capacidad planificada ni expresa de manera directa los atributos analíticos de una salida.

En la revisión se observaron 26 reservas, 6 rangos de fechas, 6 paquetes, 6 destinos, 8 tipos de tour, 26 turistas, 32 pagos y 7 usuarios. Cinco salidas tenían reservas y una no. Veinticinco reservas estaban pendientes y una cancelada; cuatro salidas estaban pendientes y dos completadas. No se observaron reservas sin paquete, salida o fecha de creación, ni rangos sin paquete o fechas. Esta comprobación respalda integridad referencial básica del conjunto revisado, pero no demuestra calidad histórica ni suficiencia estadística.

### 3.2.3 Reportes y procesamiento actual

El frontend dispone de un módulo de reportes que calcula indicadores en el navegador a partir de colecciones cargadas mediante contextos React. Entre sus salidas se encuentran cantidad de reservas, reservas mensuales, reservas por destino, paquetes por vendedor, tendencia acumulada y asignaciones de guías.

Estos reportes constituyen un antecedente funcional y visual, pero no una capa analítica centralizada. El backend expone principalmente operaciones transaccionales y no ofrece una API especializada para indicadores o predicciones. En consecuencia, las reglas de agregación dependen del frontend y pueden resultar difíciles de reutilizar, verificar o escalar.

Además, no se documenta uniformemente si las métricas excluyen cancelaciones, qué fecha determina el periodo, ni cuándo se cuentan reservas frente a turistas. El backend y el frontend también utilizan vocabularios parcialmente diferentes para estados de reserva. Estas condiciones pueden producir resultados inconsistentes si no se resuelven antes de diseñar los indicadores.

### 3.2.4 Brechas para la planificación

El diagnóstico identifica cinco brechas principales:

1. **Salida implícita.** La unidad central está representada por rangos de fecha, pero no se encuentra formalizada para analítica.
2. **Capacidad ausente.** Sin cupo por salida no pueden calcularse ocupación, disponibilidad ni riesgo de sobreventa.
3. **Fechas no normalizadas.** Las fechas almacenadas como cadenas dificultan orden, agrupación y comparación temporal confiable.
4. **Reglas analíticas dispersas.** No existe una definición única de estados, filtros, fórmulas y dimensiones temporales.
5. **Datos insuficientes para predicción.** Veintiséis reservas y cinco salidas con demanda observada no permiten evaluar generalización de un modelo.

Estas brechas explican por qué la aplicación puede operar transacciones y, a la vez, no responder de forma sistemática qué salidas necesitan promoción, cuál es su ocupación o cuántos turistas pueden esperarse.

### 3.2.5 Datos reutilizables y datos requeridos

La propuesta puede reutilizar relaciones ya existentes. La cantidad de turistas vinculada con reservas y salidas permite construir demanda observada. El precio total y los pagos pueden sustentar indicadores comerciales. La diferencia entre creación de reserva y fecha de salida permite calcular anticipación después de normalizar las fechas. Los paquetes aportan producto, destino, tipo, duración y precio; los estados, guías y asistencia aportan información operativa.

Se requieren nuevos datos y reglas: capacidad por salida; fechas de inicio y fin normalizadas; vocabulario unificado de estados; regla para incluir o excluir reservas; momento de corte; variables temporales; y, si el alcance posterior lo justifica, costos o eventos. También se necesita un historial simulado más amplio y reproducible.

Los atributos personales deberán minimizarse. Nacionalidad o edad derivada solo se incorporarán de forma agregada cuando respondan a una pregunta analítica concreta. El componente predictivo priorizará variables de salida, producto, temporalidad y reservas antes que información individual.

### 3.2.6 Condiciones de avance y síntesis AS-IS/TO-BE

La aplicación es viable como punto de partida; no se identificó una razón técnica para detener el diseño. Antes de implementar métricas dependientes de ocupación o entrenar un prototipo predictivo deben resolverse dos condiciones imprescindibles: incorporar capacidad planificada por salida y disponer de datos históricos ficticios suficientes y temporalmente coherentes.

La Figura 5 sintetiza la transición entre las condiciones observadas y el estado objetivo. El lado TO-BE representa decisiones especificadas y no componentes implementados.

**Figura 5**  
*Transformación de la situación AS-IS hacia el diseño TO-BE*

![Comparación AS-IS y TO-BE](figuras/figura-05-as-is-to-be.svg)

*Nota.* Elaboración propia. Los componentes TO-BE se encuentran especificados.

**Tabla 4**  
*Síntesis del diagnóstico y estado objetivo*

| Dimensión | AS-IS verificado | Necesidad TO-BE |
|---|---|---|
| Salida turística | Representada implícitamente por `Date_Ranges` | Entidad o concepto formal con identidad y atributos analíticos |
| Capacidad | No registrada | Cupo planificado por salida |
| Fechas | Arreglo de cadenas | Inicio/fin normalizados y comparables |
| Indicadores | Agregaciones principalmente en frontend | Fórmulas, filtros y dimensiones centralizados |
| Estados | Diferencias entre frontend y backend | Vocabulario y reglas de inclusión unificados |
| API analítica | No existe | Servicios descriptivos y predictivos separados |
| Historial | 26 reservas y pocas salidas | Dataset simulado reproducible y suficiente para pruebas |
| Predicción | No existe | Estimación de turistas por salida con corte y horizonte explícitos |
| Interfaz | Reportes generales | Módulo de planificación con contexto, filtros y límites |

*Nota.* Elaboración propia a partir de la revisión técnica focalizada. Las necesidades TO-BE son propuestas y no se presentan como implementadas.

El diagnóstico cumple OE-1 y proporciona entradas para los objetivos restantes. Las decisiones de datos, indicadores, arquitectura y predicción fueron desarrolladas posteriormente en la SPEC 004 y se encuentran en estado `ESPECIFICADO`. Su avance a `PROTOTIPADO`, `IMPLEMENTADO`, `PROBADO` o `VALIDADO` dependerá de evidencia verificable.
