# Capítulo III — Marco práctico

Este capítulo define cómo se obtendrá, preparará, analizará y evaluará la evidencia necesaria para diseñar el modelo de planificación. La metodología separa el diagnóstico AS-IS de la propuesta TO-BE y diferencia los resultados técnicos ya comprobados de los procedimientos aún pendientes. El estudio no involucra una empresa real ni participantes humanos; utiliza documentación, repositorios propios y datos ficticios reproducibles. En consecuencia, sus conclusiones podrán referirse a coherencia metodológica y viabilidad técnica, pero no a impacto empresarial.

## 3.1 Enfoque y tipo de investigación

La investigación es aplicada porque utiliza conocimientos de planificación, OKR y analítica para diseñar una solución orientada a un problema concreto. Es descriptiva porque caracteriza el proceso, la estructura de datos y el comportamiento agregado de las salidas; y es propositiva porque construye un modelo que integra objetivo, resultados clave, indicadores, predicción, iniciativas y revisión. El diseño es no experimental: no manipula condiciones de una empresa ni asigna tratamientos, sino que analiza un caso simulado y evalúa artefactos de diseño y el funcionamiento técnico de la aplicación web.

El enfoque combina análisis cuantitativo con revisión documental y técnica. El componente cuantitativo comprende perfilado de datos, indicadores descriptivos y evaluación predictiva. El componente documental examina normativa, literatura, presentaciones del módulo, contratos y evidencias del proyecto. No se afirma un estudio cualitativo de personas, pues no existen entrevistas, grupos focales ni observación participante. Las interpretaciones organizacionales se identifican como supuestos de diseño.

El alcance principal es diseñar y demostrar. El modelo queda `DISEÑADO` cuando sus componentes, reglas y criterios están definidos; `IMPLEMENTADO` cuando existe código o datos verificables; y `PROBADO` cuando una comprobación reproducible respalda su funcionamiento. Ninguna de estas categorías equivale a `VALIDADO` en una empresa real.

## 3.2 Diseño del estudio de caso

Se adopta un caso instrumental simulado de una operadora de turismo en el contexto normativo boliviano. El caso permite estudiar cómo registros transaccionales pueden transformarse en evidencia para planificar salidas. Su finalidad no es representar estadísticamente a todas las operadoras ni describir una organización existente, sino comprobar la coherencia de un modelo sobre una estructura funcional y datos controlados.

### 3.2.1 Unidad de análisis y unidades de observación

La unidad principal es cada salida turística programada. Técnicamente, una salida corresponde a una evolución explícita de `Date_Ranges` y relaciona paquete, destino, fechas, capacidad, reservas, turistas y pagos. Esta unidad permite calcular indicadores finales y comparar demanda con cupos.

Para el componente predictivo se utiliza una unidad secundaria: `salida × fecha de corte`. Cada salida puede originar observaciones a 30, 14 y 7 días antes del inicio. Se construyen dos etiquetas: la cantidad final de turistas no cancelados y una etiqueta binaria igual a uno cuando esa cantidad alcanza el mínimo final de la salida. Los predictores contienen solo datos disponibles hasta el corte. Una salida solo puede aportar etiquetas históricas cuando su fecha de finalización y los eventos que determinan el resultado son anteriores o iguales al 13 de noviembre de 2026; para la clasificación también debe disponer de un mínimo válido. Esta estructura separa los resultados finales de la fotografía temporal utilizada para estimarlos.

### 3.2.2 Población y selección de casos

No existe una muestra de personas. La población analítica está formada por las salidas simuladas y sus eventos relacionados dentro del periodo definido. Para análisis descriptivo podrán incluirse todas las salidas que cumplan las reglas de calidad y filtros. Para modelado predictivo se incluirán únicamente salidas con fecha de inicio y resultado final observables antes de la fecha de corte, capacidad y referencias coherentes, además de información suficiente para construir cada fotografía temporal.

La selección será censal dentro del conjunto elegible. No se realizará muestreo probabilístico, porque el objetivo es aprovechar todos los casos simulados disponibles y preservar el orden temporal. Las exclusiones se registrarán por causa: fecha inválida, relación rota, resultado aún no observable, ausencia de capacidad cuando la variable la requiera o insuficiencia para un corte.

## 3.3 Delimitación temporal

La simulación abarca salidas entre el 1 de enero de 2024 y el 31 de diciembre de 2026. La fecha máxima de información disponible es el 13 de noviembre de 2026. Esta diferencia es esencial: una salida posterior al corte puede existir en la base y servir para demostración prospectiva, pero no puede tratarse como resultado histórico final.

La línea base para el ciclo OKR demostrativo se construirá con información disponible entre enero de 2024 y junio de 2026. El ciclo completo elegido es el Q3 2026, del 1 de julio al 30 de septiembre. El periodo del 1 de octubre al 13 de noviembre funciona como seguimiento parcial posterior. Las fechas del 14 de noviembre al 31 de diciembre son prospectivas.

La preparación predictiva aplicará una regla de fecha de corte: cada variable reflejará el estado conocido hasta ese momento. Por ejemplo, una predicción calculada treinta días antes no podrá usar pagos, reservas o actualizaciones producidos después de esa fecha. Esta reconstrucción temporal evita fuga de información.

## 3.4 Fuentes de información

Las fuentes se clasifican por su función y estado. Esta clasificación evita mezclar bibliografía conceptual con evidencia interna o resultados técnicos de la aplicación web.

**Tabla 6. Fuentes del estudio y función metodológica**

| Fuente | Contenido | Función | Estado y límite |
|---|---|---|---|
| Corpus de diez fuentes | Normativa, OKR, BI/BA y pronóstico | Fundamentar conceptos y decisiones metodológicas | Fuentes aprobadas en T-910 |
| Presentaciones del módulo | KPI, OKR, iniciativas y ciclo | Base pedagógica del modelo | No sustituyen evidencia empresarial |
| Repositorio backend | Modelos, servicios, pruebas y contratos | Verificar reglas, agregaciones y simulación | Evidencia técnica propia |
| Repositorio frontend | Navegación, roles y consumo de API | Verificar integración funcional | No valida usabilidad organizacional |
| MongoDB local | Salidas, paquetes, reservas, turistas y pagos ficticios | Diagnóstico, indicadores y modelado | Datos simulados, no observaciones reales |
| Evidencias SPEC 008 | Builds, pruebas, conteos, hashes y contratos | Comprobar implementación alcanzada | Validez técnica local |
| Libro OKR Q3 2026 | Objetivos, KR, iniciativas, check-ins y retrospectiva | Demostrar instrumentos del ciclo | Valores y resultados simulados |

*Nota.* Elaboración propia. La fuente determina qué tipo de afirmación puede realizarse.

## 3.5 Procedencia, reproducibilidad y ética de los datos

Los datos fueron generados mediante el proceso `t807-v1`, con semilla `20261113`, periodo de 2024 a 2026 y fecha de corte 2026-11-13. El generador conserva `simulationId`, versión, semilla y clave de simulación en las colecciones creadas. La ejecución aprobada utiliza `simulationId` `sim_f12700f935143b4c838d99dc` y `datasetHash` `5e1459b7ac8efdc488d6b7a7fce6dbffaa5f5188415730016fd49aadf677c512`, lo que permite comprobar que ejecuciones equivalentes producen el mismo resultado.

La aplicación fue idempotente: una segunda ejecución no insertó duplicados ni modificó los 6.973 documentos simulados ya existentes. Los registros legados ficticios fueron preservados mediante conteos y hashes. Estas propiedades respaldan reproducibilidad técnica, no realismo empresarial. Una distribución coherente puede ser útil para probar fórmulas y flujos aun cuando no reproduzca la conducta de turistas reales.

No se utilizarán nombres, documentos, teléfonos o correos en tablas, gráficos ni respuestas analíticas. Los endpoints trabajan con agregados e identificadores técnicos y no exponen turistas, comprobantes ni pagos individuales. Aunque los datos sean ficticios, la minimización se aplica como regla de diseño para que el prototipo no dependa de revelar información personal.

El protocolo de privacidad, ética y reproducibilidad se sintetiza en el Anexo E. Este instrumento permite verificar procedencia, minimización, fecha de corte, semilla y límites de interpretación antes de reutilizar la evidencia.

La investigación no atribuirá decisiones, problemas o beneficios a trabajadores o empresas reales. Los propósitos, roles y elecciones estratégicas son supuestos del caso. Los resultados se presentarán como `simulados`, `implementados técnicamente` o `probados`, según la evidencia, y nunca como impacto causal.

## 3.6 Variables y categorías de análisis

Las variables cuantitativas permiten describir la salida y construir predicciones; las categorías organizan el modelo de planificación. La operacionalización anticipa qué se observará y cómo se interpretará.

El diccionario ampliado de campos, reglas y trece indicadores se presenta en el Anexo B. El cuerpo conserva las variables principales para explicar el método, mientras el anexo facilita revisión y futura implementación.

**Tabla 7. Operacionalización cuantitativa principal**

| Variable | Definición operacional | Unidad | Momento | Regla de calidad |
|---|---|---|---|---|
| Turistas vigentes | Turistas asociados a reservas no canceladas | turistas | fecha de cálculo | Referencias válidas y sin duplicación |
| Reservas vigentes | Reservas en estados incluidos | reservas | fecha de cálculo | Excluir `cancelled`; reconocer alias legado |
| Capacidad | Cupos positivos definidos por salida | turistas | vigente al corte | Entero positivo; inválida queda no disponible |
| Ocupación | Turistas vigentes / capacidad × 100 | porcentaje | al corte o final | No calcular con capacidad inválida |
| Anticipación | Diferencia entre creación de reserva e inicio | días | por reserva | No negativa salvo caso documentado |
| Ritmo | Cambio de turistas o reservas por ventana | turistas/día | entre cortes | Ventanas comparables |
| Ingreso reservado | Suma de precios de reservas incluidas | moneda | al corte | Valores no negativos |
| Pagos registrados | Pagos vinculados y deduplicados | moneda | al corte | Fecha no posterior al corte |
| Turistas finales | Turistas no cancelados al cierre | turistas | final de salida | Etiqueta solo cuando el resultado es observable |
| Error absoluto | Diferencia absoluta entre observado y estimado | turistas | evaluación | Mismo horizonte y población |

*Nota.* Elaboración propia a partir del contrato analítico de SPEC 008 y del marco teórico.

Las categorías cualitativas complementan estas variables porque permiten examinar cómo la evidencia se transforma en resultados, iniciativas y aprendizaje. La Tabla 8 define la evidencia mínima y el criterio con que se revisará cada elemento del ciclo, sin convertir las actividades en medidas de logro.

**Tabla 8. Categorías del modelo OKR**

| Categoría | Evidencia mínima | Criterio de revisión |
|---|---|---|
| Objetivo | Prioridad cualitativa vinculada al problema | Claridad, foco y alineación |
| Resultado clave | Indicador, línea base, meta y plazo | Cambio medible, no actividad |
| KPI | Fórmula, fuente, frecuencia y decisión | Relevancia y reproducibilidad |
| Iniciativa | Hipótesis, KR relacionado, responsable y plazo | Impacto, confianza y facilidad |
| Check-in | Avance, confianza, obstáculo y próxima acción | Decisión registrada |
| Retrospectiva | Resultado, explicación y aprendizaje | Diferenciar logro, actividad e hipótesis |

*Nota.* Elaboración propia con base en el material del módulo y Schett (2026).

## 3.7 Matriz metodológica

La matriz asegura que cada objetivo produzca evidencia y un producto verificable. También delimita lo que no puede concluirse a partir de cada resultado.

**Tabla 9. Matriz metodológica de la investigación**

| Objetivo específico | Pregunta operativa | Variables o categorías | Fuente | Método | Producto y límite |
|---|---|---|---|---|---|
| OE-1. Caracterizar proceso e información | ¿Qué condiciones permiten o limitan planificar cada salida? | Unidad, fechas, capacidad, estados, relaciones, calidad y privacidad | Aplicación, contratos y base simulada | Revisión técnica, perfilado agregado y modelado AS-IS | Diagnóstico; no representa una empresa real |
| OE-2. Definir indicadores | ¿Qué evidencia permite establecer línea base y seguimiento? | Demanda, ocupación, cupos, ingresos, pagos, anticipación y ritmo | Agregaciones de salidas y eventos | Reglas de cálculo, análisis descriptivo y comparación temporal | Catálogo y líneas base; no demuestran mejora |
| OE-3. Diseñar ciclo OKR | ¿Cómo convertir la prioridad en resultados e iniciativas revisables? | Objetivo, KR, KPI, iniciativa, responsable, confianza y aprendizaje | Módulo, Schett y evidencia analítica | Diseño, alineación y ciclo trimestral | Ficha OKR y check-ins; no equivale a implantación |
| OE-4. Diseñar predicción | ¿Cuántos turistas pueden esperarse y qué probabilidad existe de alcanzar el mínimo? | Etiquetas, acumulado, capacidad, mínimo, calendario, paquete, destino y ritmo | Dataset salida × corte | Preparación temporal, regresión, clasificación y métricas | Resultados complementarios; no convierten predicción en certeza |
| OE-5. Integrar y evaluar | ¿El modelo conecta problema, evidencia, iniciativas y decisiones? | Trazabilidad, consistencia, escenarios, errores y estados | Artefactos, API y resultados simulados | Matriz de trazabilidad, pruebas y demostración funcional | Modelo integrado; no constituye validación causal |

*Nota.* Elaboración propia. Cada límite se conservará en la interpretación de resultados.

## 3.8 Procedimiento de investigación

El procedimiento sigue una secuencia que evita diseñar indicadores o tecnología antes de definir el problema. Cada fase genera entradas controladas para la siguiente y conserva evidencia de auditoría.

![Figura 3. Procedimiento metodológico de la investigación](figuras/figura-03-procedimiento-metodologico.svg)

*Nota.* Elaboración propia. Las flechas representan dependencia metodológica, no causalidad empresarial.

### 3.8.1 Fase 1: caracterización y diagnóstico

Se revisan modelos de datos, contratos, pruebas, interfaz y evidencia de MongoDB. Se identifica la unidad salida, sus relaciones y las condiciones de calidad. El proceso AS-IS se representa desde programación hasta reserva, turistas y pagos. Las brechas se contrastan con el árbol de problemas y el Ishikawa del Capítulo I.

La salida de esta fase es un diagnóstico verificable que distingue hechos técnicos, inferencias de proceso y supuestos organizacionales. No se realizan entrevistas ni se atribuyen conductas al personal.

### 3.8.2 Fase 2: preparación y análisis descriptivo

Se normalizan fechas y estados, se valida capacidad y se resuelven relaciones entre salida, reserva, turistas y pagos. Las reservas canceladas se excluyen de demanda e ingresos incluidos; el alias legado `paid` se reconoce según el contrato; los pagos se deduplican por identificador. Los cálculos se realizan en backend y devuelven agregados.

Después se calculan indicadores globales, por periodo y por salida. Se incorporan filtros por fechas, paquete, destino y salida. Los casos sin reservas, capacidad inválida, sobrecapacidad y sobrepago reciben estados explícitos. Los resultados se emplean para construir líneas base y seleccionar evidencia para los KR.

### 3.8.3 Fase 3: diseño del modelo OKR

El problema priorizado se transforma en un objetivo demostrativo. Para cada KR se define indicador, línea base, meta, periodo, fuente, responsable, frecuencia y guardrail. Las iniciativas se vinculan con KR y se priorizan mediante impacto, confianza y facilidad. Se establece un ciclo trimestral con check-ins semanales y retrospectiva.

El libro Q3 2026 se utiliza como instrumento de demostración. Sus valores no se interpretan como mediciones reales; sirven para comprobar que la cadena `objetivo → KR → evidencia → iniciativa → decisión` puede registrarse sin confundir actividad con resultado.

### 3.8.4 Fase 4: preparación predictiva

Se construye un conjunto por `salida × corte`. Para cada observación se congela la información disponible a 30, 14 o 7 días. La etiqueta final se añade únicamente desde el resultado posterior de la salida. Se excluyen campos que revelen el futuro, incluidas actualizaciones, pagos o estados posteriores al corte.

La división entre entrenamiento, validación y prueba respeta el orden temporal. En la ejecución técnica, las 400 salidas elegibles se distribuyeron en 70 % para entrenamiento, 15 % para validación y 15 % para prueba: 280, 60 y 60 salidas, respectivamente, en cada horizonte. La mayor proporción se reservó para el aprendizaje; la validación se utilizó para elegir la configuración sin consultar la prueba; y la prueba reciente quedó independiente para la evaluación final. Los tres cortes de una misma salida permanecieron en la misma partición. Esta proporción es una decisión técnica adecuada al tamaño del conjunto ficticio, no una regla universal.

Se define una línea base sencilla y candidatos de complejidad controlada. Si el número de salidas elegibles es insuficiente, se reduce la complejidad o se declara insuficiencia; no se generan métricas sin soporte.

### 3.8.5 Fase 5: evaluación e integración

La evaluación predictiva compara MAE por horizonte con la línea base y documenta sesgo y dispersión como apoyo. La evaluación del modelo integrado verifica trazabilidad, fórmulas, escenarios y estados de error. Se utilizarán escenarios de demanda baja, alta ocupación, salida sin reservas, capacidad inválida, sobrecapacidad e historia insuficiente.

La demostración funcional comprueba que roles autorizados pueden consultar resultados agregados y que el navegador no recibe colecciones completas. La evaluación no mide cambio empresarial; comprueba consistencia, reproducibilidad y viabilidad técnica.

## 3.9 Preparación y control de calidad de datos

La preparación se ejecutará mediante reglas versionadas. Cada transformación conservará conteos de entrada, salida y exclusión para permitir conciliación.

### 3.9.1 Normalización temporal

Las fechas de inicio y finalización se almacenan como valores normalizados y se validan para impedir fin anterior al inicio. Las fechas de creación, pago y actualización se comparan con el corte. El tiempo se manejará en una referencia uniforme para evitar diferencias por zona horaria.

### 3.9.2 Estados e inclusión

Se incluirán reservas `pending`, `confirmed`, `completed` y el alias legado `paid` cuando corresponda al contrato; `cancelled` se excluye. La preparación predictiva podrá restringir estados según su disponibilidad al corte, pero no reemplazará el estado histórico por el final. Toda recodificación quedará documentada.

### 3.9.3 Integridad referencial y duplicados

Cada reserva deberá vincular una salida y turistas válidos. Cada pago deberá estar relacionado con una reserva y se deduplicará por `_id`. Los códigos de reserva duplicados, relaciones rotas y pagos posteriores a la fecha de corte se reportarán como incidencias. No se eliminarán silenciosamente registros sin conservar conteo y motivo.

### 3.9.4 Capacidad y valores extremos

La capacidad debe ser un entero positivo. Con capacidad inválida, ocupación y cupos quedan `null`. Si turistas supera capacidad, la ocupación se conserva por encima de 100 %, los cupos disponibles se informan como cero y la salida se marca `overcapacity`. Los importes no deben producir valores negativos, `NaN` o infinitos.

### 3.9.5 Ficha de calidad

Cada ejecución registrará periodo, fecha de corte, procedencia, versión, conteos, completitud, fechas válidas, capacidades, estados, referencias y suficiencia histórica. Esta ficha acompañará los resultados para impedir que un indicador se interprete sin conocer las condiciones que lo produjeron.

## 3.10 Estrategia de análisis descriptivo

El análisis comenzará con conteos y sumas conciliables: salidas, reservas incluidas, turistas, capacidad, ingresos y pagos. Después calculará tamaños medios, ocupación, cupos, anticipación y ritmo. Las estadísticas se presentarán globalmente y por periodos o grupos solo cuando exista un número suficiente de casos.

Las tendencias respetarán la fecha de inicio de salida y la disponibilidad de eventos. La línea base del Q3 2026 utilizará exclusivamente información de enero de 2024 a junio de 2026. Las comparaciones distinguirán salidas completadas, futuras y sin datos suficientes. Los resultados posteriores al 13 de noviembre no se utilizarán como observaciones históricas.

Los gráficos previstos incluyen evolución temporal de turistas y reservas, distribución de ocupación, curvas de acumulación, anticipación y relación entre capacidad y demanda. Cada figura indicará unidad, periodo, filtros y origen simulado.

## 3.11 Estrategia de análisis predictivo

La estrategia responde dos preguntas complementarias. Para estimar turistas finales no cancelados se utiliza la demanda acumulada al corte y, cuando existe soporte, un ajuste por proporción histórica restante como líneas base; los candidatos son regresión regularizada y árboles controlados. Para estimar la probabilidad de alcanzar el mínimo final se utiliza regresión logística regularizada con etiqueta binaria. La cantidad final y la etiqueta se observan después de la salida, pero nunca ingresan como predictores.

La evaluación utiliza una partición cronológica de 70 % para entrenamiento, 15 % para validación y 15 % para prueba, equivalente a 280, 60 y 60 salidas por horizonte. El conjunto de validación selecciona configuraciones y umbrales; la prueba se reserva para la evaluación final. El MAE es la medida principal de la estimación de turistas. En la clasificación, Brier score y log-loss evalúan las probabilidades, ROC-AUC evalúa discriminación y precisión, sensibilidad y F1 describen el resultado del umbral. También se revisan estabilidad, explicabilidad, suficiencia y casos extremos.

La salida predictiva incluye turistas esperados, margen orientativo, ocupación esperada, probabilidad de alcanzar el mínimo, mínimo utilizado, horizonte, fecha de referencia, versión, métricas históricas y advertencias. Cuando no existe historia o mínimo suficiente, se devuelve un estado de insuficiencia y no se inventa una probabilidad.

## 3.12 Estrategia de diseño y evaluación del ciclo OKR

El ciclo se evalúa mediante trazabilidad y coherencia, no mediante impacto real. Cada KR deberá relacionarse con el problema, una fórmula, una fuente analítica y una decisión. Cada iniciativa deberá declarar qué KR intenta mover, responsable, plazo e hipótesis. Los check-ins registrarán avance, confianza, obstáculos y acción siguiente.

La demostración Q3 2026 se revisará con cuatro controles: coherencia entre objetivo y KR; diferencia entre resultados e iniciativas; disponibilidad de evidencia al momento del check-in; y aprendizaje explícito en la retrospectiva. Los porcentajes de avance son simulados y se utilizan para probar el instrumento.

## 3.13 Diagnóstico AS-IS

El diagnóstico describe el estado verificable antes de completar el modelo integrado. Se basa en repositorios, contratos, base ficticia y pruebas, no en observación empresarial.

### 3.13.1 Aplicación y flujo existente

La aplicación transaccional permite gestionar personal, paquetes, tipos de tour, destinos, reservas y turistas. El backend Express/Mongoose expone servicios y MongoDB conserva las relaciones. El frontend React consume los endpoints y diferencia roles. Las pantallas de reservas y turistas ya utilizan carga incremental, lo que evita entregar colecciones completas al navegador.

La salida está representada por `Date_Ranges`, con fechas normalizadas, capacidad, procedencia y timestamps después de la evolución técnica realizada. El flujo principal registra paquete y salida, luego reservas, turistas y pagos. Este flujo permite operar datos, pero no contiene por sí mismo objetivo OKR, KR, iniciativas, check-ins ni retrospectiva.

### 3.13.2 Estado de los datos simulados

La base local contiene 424 salidas en total: 418 creadas por el generador y 6 registros ficticios legados. El generador añadió 8 paquetes, 3.309 turistas, 1.454 reservas y 1.784 pagos simulados, preservando los registros anteriores. Las salidas simuladas cubren 36 meses y seis destinos, con capacidades válidas y sin sobrecapacidad en la verificación directa.

Estos conteos describen documentos, no indicadores finales. Por ejemplo, la comprobación técnica contabilizó 1.295 reservas incluidas y 2.898 turistas después de excluir cancelaciones y aplicar reglas analíticas. La diferencia respecto de los conteos brutos demuestra por qué cada cifra debe acompañarse de población y fórmula.

### 3.13.3 Capacidad analítica implementada

El backend ya dispone de resumen, listado paginado y detalle descriptivo por salida. Las agregaciones excluyen reservas canceladas, cuentan turistas mediante sus relaciones y deduplican pagos. Manejan salida sin reservas, capacidad inválida, sobrecapacidad, sobrepago, filtros, errores y ausencia de datos. El contrato declara origen simulado y no incluye PII.

La verificación técnica sobre el conjunto completo devolvió 424 salidas, 2.898 turistas, 1.295 reservas y ocupación agregada de 50,03 %. Estas cifras prueban que las fórmulas y contratos pueden ejecutarse; no constituyen línea base definitiva del Q3 ni resultado de una empresa. El cálculo por periodo y la distinción histórica o prospectiva se aplican según la fecha de corte definida.

### 3.13.4 Brechas frente al modelo requerido

La aplicación web ofrece indicadores, tendencias, ritmo de reservas, comparaciones temporales, detalle por salida y estimaciones predictivas en una sección independiente de Analítica. Estas funciones se encuentran implementadas y probadas técnicamente con datos ficticios. La aplicación web no administra OKR porque su función es aportar evidencia al modelo; la formulación, los check-ins y la retrospectiva se conservan en los instrumentos de planificación.

En el plano de planificación, la brecha que permanece es organizacional: todavía no se ha aplicado con una operadora real una secuencia compartida que conecte indicadores, KR, iniciativas y decisiones durante un ciclo completo. La aplicación web registra, agrega y anticipa; el modelo propuesto organiza el uso de esa evidencia dentro de la planificación y el aprendizaje.

**Tabla 10. Diagnóstico AS-IS y necesidad TO-BE**

| Dimensión | AS-IS verificable | Necesidad TO-BE | Estado |
|---|---|---|---|
| Unidad de salida | `Date_Ranges` evolucionado con fechas y capacidad | Consolidar semántica analítica | Implementado y probado técnicamente |
| Datos históricos | Simulación reproducible 2024–2026 | Mantener fecha de corte y trazabilidad | Implementado y probado técnicamente |
| Descriptiva | Indicadores, filtros, tendencias, ritmo y comparaciones | Validar utilidad con usuarios reales | Implementada y probada técnicamente |
| Predicción | Dataset temporal, líneas base, modelos y evaluación | Validar con datos empresariales | Implementada y probada técnicamente |
| Aplicación web analítica | Resumen, filtros, tendencias, priorización y detalle | Evaluar usabilidad organizacional | Implementada y probada técnicamente |
| Planificación OKR | Instrumentos documentales simulados | Integrar evidencia, decisiones y aprendizaje | Diseñado, no implantado |
| Validación | Pruebas técnicas y escenarios ficticios | Aplicación de un ciclo real | Sin validación empresarial |

*Nota.* Elaboración propia según la evidencia técnica y documental del proyecto.

## 3.14 Validez, confiabilidad y limitaciones metodológicas

La validez interna del diseño se apoyará en definiciones estables, trazabilidad y separación temporal. La confiabilidad técnica se reforzará mediante generador determinista, fórmulas versionadas, pruebas automatizadas, conteos conciliados y auditorías. La validez conceptual se revisará mediante correspondencia entre problema, objetivos, variables, productos y conclusiones.

Las principales limitaciones son el carácter ficticio de los datos, ausencia de una organización real, posible diferencia entre la distribución simulada y la demanda turística efectiva, y número limitado de salidas para algunos segmentos. También existe riesgo de que el modelo predictivo no mejore la línea base. Ese resultado será aceptable si se documenta con honestidad.

La demostración no permite generalización estadística ni atribución causal. Su alcance es mostrar que el modelo puede definirse, calcularse y representarse de manera coherente. Una validación posterior requeriría datos reales autorizados, revisión de expertos y seguimiento de ciclos en una operadora.

## 3.15 Síntesis del capítulo

El capítulo estableció una metodología aplicada, descriptiva, propositiva y no experimental sobre un caso simulado. Definió unidades, población, periodo, fuentes, variables, ética, preparación, análisis descriptivo, predicción, diseño OKR y evaluación. La matriz metodológica relacionó cada objetivo con preguntas, métodos, productos y límites.

El diagnóstico confirmó que existen una aplicación web funcional, datos reproducibles y analítica descriptiva y predictiva implementada y probada técnicamente con datos ficticios. La brecha vigente no es la ausencia del módulo, sino la falta de aplicación y validación del modelo completo en una operadora real. Esta separación permite que el Capítulo IV presente el modelo TO-BE sin confundir prueba técnica con validación empresarial.
