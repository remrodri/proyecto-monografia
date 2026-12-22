# Capítulo IV Marco conclusivo

Este capítulo integra los resultados de diseño y muestra cómo responden al problema y a los objetivos planteados. La exposición articula el modelo teórico adaptado, los componentes de la solución, la propuesta de construcción y las conclusiones dentro del alcance académico definido.

## 4.1 Modelo teórico adaptado

El modelo teórico adaptado representa la cadena que convierte datos transaccionales en información para planificar salidas turísticas. Sus componentes permiten relacionar entradas, transformación analítica, estimación y presentación de resultados con los objetivos de la investigación.

### 4.1.1 Principio del modelo

El modelo teórico adaptado relaciona datos operativos, preparación analítica, descripción, predicción y decisión. Su punto de partida es que una aplicación transaccional registra hechos, pero la planificación requiere transformarlos mediante definiciones estables y presentarlos en el momento en que todavía es posible actuar. La solución propuesta no sustituye el criterio del responsable comercial u operativo; organiza información y estimaciones para que las decisiones sean trazables.

La adaptación se realiza sobre una unidad concreta: la salida turística. Mientras la literatura trabaja con frecuencia con llegadas agregadas, destinos u ocupación hotelera, el diseño establece que cada salida es una instancia fechada de un paquete, con capacidad y estado propios. La variable predictiva es la cantidad final de turistas esperada por salida; la ocupación esperada se deriva al relacionarla con la capacidad.

El modelo combina dos capacidades complementarias. La inteligencia de negocios integra datos, métricas y visualización, mientras que la analítica predictiva anticipa resultados bajo un horizonte definido (Jiménez-Partearroyo et al., 2024). La arquitectura separa fuentes, integración, procesamiento y visualización, siguiendo un principio compatible con plataformas BI turísticas por capas (Bustamante et al., 2020). El diseño no copia la tecnología de esos antecedentes, sino que adapta su separación de responsabilidades al sistema existente.

### 4.1.2 Cadena de transformación

La cadena propuesta contiene seis niveles:

1. **Registro transaccional:** reservas, turistas, paquetes, destinos, pagos y salidas.
2. **Normalización:** fechas, estados, referencias y reglas de inclusión.
3. **Preparación analítica:** agregados descriptivos y snapshots por salida y corte.
4. **Análisis:** indicadores históricos/actuales y estimación predictiva.
5. **Presentación:** API versionada e interfaces con filtros, contexto y advertencias.
6. **Decisión:** interpretación humana para promoción, capacidad y preparación operativa.

Cada nivel conserva trazabilidad con el anterior. Una cifra de ocupación debe indicar turistas incluidos y capacidad; una predicción debe identificar corte, horizonte, demanda confirmada, línea base, modelo y fecha de generación. Este principio responde a los problemas de integración, calidad y correspondencia con decisiones señalados en la literatura de BI turística (Ibrahim & Handayani, 2022; Mariani et al., 2018).

### 4.1.3 Relación entre componentes y objetivos

**Tabla 5**  
*Modelo adaptado y objetivos de la investigación*

| Componente | Función | Objetivo |
|---|---|---|
| Salida y contrato de datos | Formalizar unidad, capacidad, fechas y estados | OE-2 y OE-3 |
| Indicadores descriptivos | Explicar demanda y desempeño conocido | OE-2 y OE-3 |
| Arquitectura y API | Integrar datos, backend y frontend | OE-3 |
| Dataset por corte y modelo | Estimar turistas finales por salida | OE-4 |
| Interfaz de planificación | Presentar contexto y apoyar acciones | OE-3 y OE-5 |
| Matriz de validación | Comprobar trazabilidad, consistencia y viabilidad | OE-5 |

*Nota.* Elaboración propia. Los componentes se encuentran especificados; no se presentan como implementados.

## 4.2 Resultados del diseño

Los resultados se expresan como artefactos especificados y no como una implementación validada. En los apartados siguientes se presentan el modelo de datos, los indicadores, la arquitectura, el componente predictivo, las interfaces y la estrategia de validación.

### 4.2.1 Modelo de datos objetivo

El primer resultado es la formalización de `TourDeparture`. Esta entidad representa una salida programada y contiene identificador, paquete, inicio, fin, capacidad, estado, apertura/cierre de venta, guías y marcas de auditoría. La solución puede implementarse evolucionando `Date_Ranges` o creando una colección nueva; la decisión física no modifica el contrato conceptual.

La Figura 6 sitúa `TourDeparture` como núcleo que relaciona producto, reservas, turistas, pagos, snapshots y predicciones. El diagrama expresa un contrato lógico y no una colección ya migrada.

**Figura 6**  
*Modelo de datos objetivo centrado en la salida turística*

![Modelo de datos objetivo](figuras/figura-06-modelo-datos.svg)

*Nota.* Elaboración propia a partir del contrato de datos TO-BE.

Las fechas se almacenarán como valores temporales normalizados. La capacidad será un entero positivo y obligatorio antes de calcular ocupación. Los estados de salida serán `draft`, `open`, `confirmed`, `completed` y `cancelled`. Para reservas se adopta `pending`, `confirmed`, `cancelled` y `completed`; `paid` se reserva al dominio de pagos y no se utilizará como estado de reserva.

La demanda vigente suma turistas —no reservas— asociados con reservas incluidas al corte. Las canceladas se excluyen. El ingreso reservado corresponde a `totalPrice` de esas reservas, mientras que los pagos registrados se informan por separado; ninguno se denomina utilidad porque no se han especificado costos.

La preparación predictiva utiliza una fila por salida y fecha de corte. Esto permite que la misma salida contribuya con observaciones a diferentes horizontes sin utilizar información futura. Los datos simulados deberán registrar semilla, versión, periodo y escenario, y mantenerse identificados como `simulated`.

### 4.2.2 Indicadores descriptivos y predictivos

Se definieron trece indicadores mínimos. Los primeros nueve describen situación y comportamiento conocidos; los siguientes tres incorporan estimación y capacidad; el último controla desempeño histórico del modelo.

**Tabla 6**  
*Indicadores propuestos para planificación*

| Grupo | Indicadores | Aplicación |
|---|---|---|
| Demanda | turistas vigentes, reservas vigentes, tamaño medio de grupo | comprender volumen y composición |
| Comercial | ingreso reservado, pagos registrados | seguimiento de venta y cobranza |
| Capacidad | ocupación confirmada, cupos disponibles | ajustar promoción y preparación |
| Temporal | anticipación y ritmo de reservas | observar ventana y aceleración de compra |
| Predictivo | turistas esperados, ocupación esperada, brecha esperada | anticipar demanda y utilización |
| Control | MAE histórico | monitorear error por horizonte |

*Nota.* Elaboración propia. Las fórmulas y reglas completas se encuentran en el catálogo de indicadores.

La ocupación confirmada se calcula como turistas vigentes divididos entre capacidad; la esperada sustituye el numerador por turistas predichos. Si la capacidad no existe o no es positiva, el sistema no calcula el porcentaje y devuelve un estado de dominio. La anticipación mide días entre creación de reserva e inicio; el ritmo mide turistas añadidos dentro de una ventana por día.

Los filtros incluyen periodo de salida, paquete, destino, tipo, estado y horizonte. Toda vista temporal indicará si utiliza fecha de reserva o fecha de salida. Esta regla evita que dos gráficos con títulos similares representen dimensiones diferentes.

### 4.2.3 Arquitectura analítica

La arquitectura mantiene MongoDB y los módulos transaccionales, pero incorpora una capa analítica en el backend. Un normalizador convierte fechas y estados; el preparador genera agregados y snapshots; el servicio descriptivo calcula indicadores; y un adaptador predictivo desacopla la tecnología del modelo. La API entrega resultados versionados al frontend.

La Figura 7 muestra el flujo arquitectónico y la cadena que acompaña cada resultado hasta su interpretación y validación. La retroalimentación permitirá incorporar resultados reales futuros al monitoreo sin modificar los registros originales.

**Figura 7**  
*Arquitectura analítica y cadena de trazabilidad*

![Arquitectura y trazabilidad](figuras/figura-07-arquitectura-trazabilidad.svg)

*Nota.* Elaboración propia. La arquitectura se encuentra especificada, no implementada.

Se proponen endpoints para resumen, tendencias, listado y detalle de salidas, predicción y métricas del modelo. Cada respuesta contiene datos y metadatos: fecha de generación, filtros, origen y versión de definición. Los códigos de dominio distinguen ausencia de datos, historia insuficiente, capacidad inválida, modelo vencido, filtros inválidos y error técnico.

Esta separación corrige el acoplamiento observado, donde el navegador carga colecciones y calcula reportes. En el TO-BE, el backend será la fuente única de fórmulas. El frontend consumirá agregados y se concentrará en presentación e interacción. Se reutilizará la autenticación existente y se aplicarán los roles actuales; el rediseño integral de seguridad queda fuera de alcance.

### 4.2.4 Diseño predictivo

El problema se formula como estimar turistas finales no cancelados usando información conocida en un corte anterior. Los cortes iniciales son 30, 14 y 7 días antes de la salida, sujetos a suficiencia. Los predictores candidatos incluyen demanda y reservas acumuladas, ritmo reciente, días restantes, calendario, paquete, destino, tipo, precio, capacidad y desempeño de salidas comparables.

La Figura 8 integra los cortes, las variables disponibles, la evaluación temporal, el control de fuga y el monitoreo. Una predicción solo será interpretable cuando conserve horizonte, versión, rango, línea base y evidencia de desempeño.

**Figura 8**  
*Flujo predictivo por cortes, control de fuga y monitoreo*

![Flujo predictivo](figuras/figura-08-flujo-predictivo.svg)

*Nota.* Elaboración propia. Con datos simulados se demuestra el método y no precisión empresarial.

Se excluye cualquier variable calculada después del corte, como demanda final, reservas posteriores o estado final. El conjunto se divide cronológicamente en entrenamiento, validación y prueba; una salida no se distribuye entre particiones y el preprocesamiento se ajusta solo con entrenamiento. Estas decisiones trasladan al diseño los principios de horizontes explícitos y separación temporal utilizados en estudios recientes (Li et al., 2024; Viverit et al., 2023).

La evaluación utiliza dos líneas base: demanda acumulada al corte y acumulado ajustado por la proporción histórica restante de salidas comparables. Los candidatos iniciales son una regresión regularizada y un árbol o ensamble controlado. No se exige aprendizaje profundo, porque la literatura no identifica un método universalmente superior y el algoritmo debe responder al volumen y estructura de los datos (Song et al., 2019).

MAE será la métrica primaria porque expresa error en turistas. RMSE permitirá observar errores grandes y WAPE se utilizará cuando su denominador sea estable. Los resultados deberán reportarse por horizonte y compararse con la línea base. La frecuencia de uso de una técnica o un error publicado en otro contexto no determinarán la selección (Dowlut & Gobin-Rahimbux, 2023).

La respuesta predictiva incluirá salida, corte, horizonte, turistas confirmados, estimación final, rango, línea base, versión, fecha y advertencias. Si la predicción supera capacidad, no se truncará silenciosamente; se mostrará como riesgo. Si no existe historia suficiente, se presentarán los datos confirmados sin fabricar una estimación.

### 4.2.5 Diseño de interfaces

El módulo se denomina `Planificación analítica` y contiene cinco vistas: resumen, tendencias, salidas, detalle y calidad/modelo. El resumen presenta KPIs y alertas; tendencias muestra evolución; salidas permite comparar; el detalle integra curva, capacidad, confirmados y esperados; y calidad/modelo informa disponibilidad y desempeño probado.

La Figura 9 condensa la interfaz en un canvas que conecta necesidad, información, estimación y decisión humana. La ficha evita mostrar la predicción aislada al incorporar contexto, confirmados, calidad y advertencias.

**Figura 9**  
*Canvas del sistema de apoyo a decisiones por salida*

![Canvas del sistema de apoyo a decisiones](figuras/figura-09-canvas-decision.svg)

*Nota.* Elaboración propia. El canvas representa un diseño y no una pantalla implementada.

La tabla de salidas incluirá fecha, producto, estado, capacidad, turistas confirmados, ocupación confirmada, turistas esperados, ocupación esperada, horizonte y alerta. El orden inicial priorizará salidas próximas. La vista de detalle mostrará la curva acumulada, el ritmo reciente, la predicción junto con línea base y rango, la fecha de cálculo y la procedencia del dato.

Confirmado y esperado se distinguirán mediante texto, color e iconos, sin depender exclusivamente del color. Las tablas conservarán valores exactos y los gráficos mostrarán patrones. Los estados obligatorios cubren carga, filtros sin resultados, salida sin reservas, capacidad inválida, historia insuficiente, modelo vencido, error recuperable y datos simulados.

### 4.2.6 Validación diseñada

La matriz contiene doce criterios. Los primeros verifican trazabilidad y contrato de datos; otros controlan fórmulas, API, preparación temporal, comparación con línea base, interfaz, errores, privacidad y reproducibilidad. En esta etapa la matriz se encuentra especificada, no ejecutada.

Los escenarios incluyen una salida sin reservas; una salida con capacidad 30 y 18 turistas; una estimación de 25 con rango; demanda esperada superior a capacidad; capacidad inválida; historia insuficiente; filtros sin resultados; y modelo vencido. Estos escenarios permiten evaluar utilidad y comportamiento sin afirmar impacto empresarial.

### 4.2.7 Aporte diferenciador del diseño

La propuesta se diferencia de un dashboard convencional porque no termina en la presentación de gráficos. Cada salida reúne situación observada, capacidad, estimación, incertidumbre, calidad y una interpretación orientativa. La relación entre estos elementos permite que el usuario comprenda qué se conoce, qué se estima, con qué limitaciones y qué decisión podría evaluar sin delegar su responsabilidad al sistema.

**Tabla 7**  
*Comparación entre un dashboard convencional y la propuesta*

| Enfoque convencional | Propuesta de la monografía |
|---|---|
| Reportes generales | Análisis centrado en cada salida turística |
| Datos históricos aislados | Datos históricos, confirmados y estimación futura |
| Indicadores sin decisión asociada | Indicadores vinculados con preguntas y acciones posibles |
| Predicción presentada como valor único | Predicción con corte, horizonte, rango, línea base y advertencias |
| Visualización informativa | Sistema de apoyo a decisiones con responsabilidad humana |
| Calidad no visible | Estado de calidad y suficiencia de los datos |
| Sin seguimiento del modelo | Comparación posterior con el resultado real y monitoreo del error |

*Nota.* Elaboración propia. La comparación describe capacidades especificadas y no una implementación validada.

La calidad de datos se presenta mediante una ficha que resume referencias válidas, fechas normalizadas, capacidad positiva, estados conocidos y suficiencia histórica. La ficha del modelo indica variable estimada, corte, horizonte, versión, línea base, MAE histórico cuando exista evidencia, fecha de actualización y advertencias. Si alguno de estos elementos no está disponible, la interfaz lo expresa como limitación y no lo reemplaza con una cifra aparente.

## 4.3 Propuesta

La propuesta reúne los componentes diseñados en una secuencia de construcción coherente. También establece su trazabilidad con las brechas diagnosticadas y explicita los límites que deben preservarse durante una implementación posterior.

### 4.3.1 Descripción integral

Se propone incorporar a la aplicación existente un módulo web que transforme reservas y turistas en información para planificar salidas. El administrador formaliza cada salida y su capacidad. La capa analítica normaliza y agrega los datos. Los servicios descriptivos presentan demanda, ocupación, ingresos, anticipación y ritmo. El componente predictivo estima turistas finales en cortes definidos. El frontend reúne esta información y sus límites en vistas orientadas a decisiones.

La propuesta mantiene los flujos transaccionales existentes y evita una refactorización general. Los cambios se concentran en los elementos que bloquean o condicionan el módulo: salida, capacidad, fechas, estados, historial simulado, backend analítico, contratos e interfaces. La autenticación no se rediseña y la política de cancelación no se incorpora como funcionalidad nueva.

### 4.3.2 Secuencia recomendada de construcción

1. Formalizar o migrar la salida y añadir capacidad.
2. Unificar estados y normalizar fechas.
3. Generar historial simulado reproducible.
4. Implementar y probar indicadores en backend.
5. Exponer API descriptiva y estados de dominio.
6. Construir las vistas de resumen, salidas y detalle.
7. Preparar dataset por corte y líneas base.
8. Comparar modelos candidatos temporalmente.
9. Integrar predicción con contexto y advertencias.
10. Ejecutar la matriz de validación y registrar estados reales.

La secuencia evita que la interfaz o el modelo dependan de datos aún ambiguos. Cada etapa puede producir evidencia sin exigir que la siguiente se complete.

### 4.3.3 Trazabilidad de la propuesta

**Tabla 8**  
*Trazabilidad entre brecha y solución*

| Brecha diagnosticada | Solución propuesta | Estado |
|---|---|---|
| Salida implícita | Contrato `TourDeparture` | Especificado |
| Capacidad ausente | Campo obligatorio y validación | Especificado |
| Fechas en texto | Normalización temporal | Especificado |
| Estados divergentes | Vocabulario canónico | Especificado |
| Reglas dispersas | Backend analítico y catálogo de indicadores | Especificado |
| Sin API analítica | Endpoints `/api/v1/analytics` | Especificado |
| Historia insuficiente | Generación simulada reproducible | Especificado; pendiente de construir |
| Sin predicción | Dataset por corte, líneas base y candidatos | Especificado |
| Reportes generales | Módulo de planificación y estados | Especificado |

*Nota.* Elaboración propia. `Especificado` no equivale a implementado, probado o validado.

La trazabilidad se extiende hasta la decisión: cada causa del problema se relaciona con un objetivo, un dato o regla, un indicador, un componente, una interfaz y un criterio de validación. Esta cadena evita que una visualización o predicción se incorpore solo por disponibilidad técnica y permite comprobar qué necesidad pretende atender.

**Tabla 9**  
*Matriz de apoyo a decisiones por salida turística*

| Situación | Evidencia presentada | Interpretación orientativa | Acción que el usuario puede evaluar |
|---|---|---|---|
| Ocupación baja y salida próxima | confirmados, capacidad, ritmo y brecha esperada | riesgo de cupos ociosos | revisar promoción, mantener seguimiento o reevaluar la salida |
| Ritmo creciente y ocupación esperada alta | curva, ritmo, predicción y rango | posible presión sobre capacidad | revisar cupos, recursos y disponibilidad operativa |
| Historia insuficiente | confirmados, calidad y advertencia | no existe respaldo para estimar | decidir con información observada y esperar nuevos datos |
| Predicción con error histórico elevado | rango, línea base y MAE por horizonte | incertidumbre relevante | evitar automatizar y solicitar revisión humana |
| Demanda esperada superior a capacidad | capacidad, esperados y brecha negativa | posible demanda no atendida | evaluar ampliación, nueva salida o cierre de ventas |

*Nota.* Elaboración propia. Las acciones son orientativas y no se ejecutan automáticamente.

### 4.3.4 Límites de la propuesta

El diseño no demuestra reducción de costos, aumento de ventas o precisión en una organización real. Los datos simulados permitirán evaluar coherencia y viabilidad técnica, pero no describen el mercado. La estimación dependerá de la calidad del historial, de la estabilidad del comportamiento y del momento de corte. El responsable conservará la decisión final.

La arquitectura considera privacidad, errores y versionado en proporción al prototipo académico, pero no certifica seguridad ni disponibilidad productiva. Cualquier implementación deberá avanzar de estado únicamente con commits, pruebas y evidencias verificables.

## 4.4 Conclusiones y recomendaciones

El cierre contrasta los resultados alcanzados con el objetivo general y con cada objetivo específico. Las recomendaciones se formulan como acciones posteriores y no se presentan como logros ya implementados o validados.

### 4.4.1 Conclusión general

La pregunta de investigación puede responderse mediante un diseño que articule la operación alrededor de la salida turística y conecte datos normalizados, indicadores descriptivos, estimación de turistas y una interfaz de planificación. La propuesta resultante define esa cadena completa: formaliza la salida y su capacidad, centraliza reglas en el backend, incorpora trece indicadores, formula un problema predictivo por corte y presenta resultados con contexto, advertencias y estados de error.

El aporte alcanzado es de diseño. Los trece cambios de la solución se encuentran `ESPECIFICADO`; no se afirma que el módulo haya sido implementado, probado o validado con demanda real. Esta delimitación permite sostener académicamente la solución y, al mismo tiempo, establece una ruta verificable para una implementación posterior.

La contribución específica reside en conectar la cadena dato–indicador–predicción–interpretación–decisión con controles de calidad, incertidumbre y monitoreo. Esta integración permite diferenciar el diseño de un tablero descriptivo convencional y conserva trazabilidad desde el problema hasta los criterios con los que una implementación futura deberá evaluarse.

### 4.4.2 Conclusiones por objetivo específico

**OE-1 — Diagnosticar la gestión de información y las necesidades de planificación.** La revisión técnica confirmó que la aplicación transaccional relaciona reservas, turistas, paquetes, destinos, pagos y rangos de fechas, y que constituye una base viable. También identificó cinco brechas: salida implícita, ausencia de capacidad, fechas en texto, reglas analíticas dispersas e historia insuficiente. El diagnóstico no atribuye prácticas a una empresa real y diferencia integridad referencial básica de calidad analítica.

**OE-2 — Determinar datos, variables e indicadores.** Se definió la salida como unidad central, la cantidad de turistas como medida de demanda y la capacidad como denominador operativo. Se establecieron reglas de estados y se diseñaron trece indicadores que separan reservas, turistas, ingresos, pagos, ocupación, anticipación, ritmo, estimación y error. Cada indicador conserva fórmula, unidad, dimensión y decisión asociada.

**OE-3 — Diseñar arquitectura, modelo de datos, analítica descriptiva e interfaces.** La propuesta especifica una arquitectura por capas que mantiene MongoDB y los flujos transaccionales, pero traslada normalización, agregación e indicadores a un módulo analítico del backend. La API versionada entrega metadatos y errores de dominio. El frontend se organiza en cinco vistas y dispone de wireframes y estados para ausencia de datos, capacidad inválida, historia insuficiente y fallos.

**OE-4 — Diseñar el componente predictivo.** Se formuló la estimación de turistas finales por salida con una fila por salida y corte. Se propusieron horizontes iniciales de 30, 14 y 7 días, líneas base, regresión regularizada y un modelo basado en árboles como candidatos. El diseño preserva orden temporal, evita fuga de información y utiliza MAE como métrica principal, sin imponer aprendizaje profundo ni prometer precisión.

**OE-5 — Establecer una estrategia de validación.** Se construyó una matriz de doce criterios y ocho escenarios que cubren trazabilidad, contratos, fórmulas, API, partición temporal, comparación con líneas base, interfaces, privacidad y reproducibilidad. Esta matriz define cómo se valorará el diseño y una futura implementación; todavía no convierte sus criterios pendientes en resultados validados.

### 4.4.3 Recomendaciones

1. Implementar primero la salida, capacidad, fechas y estados, porque todos los indicadores y el modelo dependen de esas definiciones.
2. Generar el historial simulado mediante un script versionado, semilla fija y escenarios documentados; nunca mezclarlo silenciosamente con datos reales.
3. Construir y probar los indicadores en el backend antes de desarrollar gráficos, para evitar divergencias de fórmulas.
4. Evaluar las líneas base antes de modelos más complejos y conservar particiones temporales por salida.
5. Presentar predicción, rango, horizonte y demanda confirmada conjuntamente; no automatizar promociones o capacidad.
6. Ejecutar los doce criterios de validación y actualizar los estados CAM solo con evidencia de código, pruebas o matrices cerradas.
7. Realizar posteriormente pruebas con usuarios o juicio de expertos únicamente mediante un instrumento formal y sin inventar participación.
8. Si se dispone de datos reales, recalibrar variables, horizontes y umbrales antes de interpretar el desempeño como evidencia empresarial.
9. Atender la deuda técnica general después de estabilizar el módulo, manteniendo autenticación y funcionalidades no relacionadas fuera de esta primera implementación.
