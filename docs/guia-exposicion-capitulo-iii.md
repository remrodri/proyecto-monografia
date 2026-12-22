# Guía de exposición del Capítulo III

El material presenta el marco metodológico de forma ordenada y utiliza expresiones pensadas para una defensa oral ante personas técnicas y no técnicas.

## 1. Propósito de la guía

Esta guía organiza la explicación oral del Capítulo III de la monografía **Diseño de un modelo de planificación de salidas turísticas basado en OKR apoyado por analítica descriptiva y predictiva para una operadora de turismo**.

El capítulo responde una pregunta concreta: **¿cómo se obtuvo, preparó, analizó y evaluó la evidencia utilizada para diseñar y demostrar el modelo?**

Al terminar la exposición, el público debe comprender:

1. qué tipo de investigación se realizó;
2. por qué el caso y los datos son simulados;
3. cuál es la unidad de análisis y cómo se seleccionan los casos;
4. cómo se controla el tiempo para evitar información futura;
5. qué variables, categorías y reglas de calidad se utilizan;
6. cómo se ejecutan las cinco fases del procedimiento;
7. cómo se evalúan la analítica, la predicción y el ciclo OKR;
8. qué se comprobó técnicamente y qué continúa sin validación empresarial.

## 2. Idea central del capítulo

La idea principal puede expresarse así:

> La metodología transforma el problema y los fundamentos teóricos en un procedimiento verificable. Separa el diagnóstico actual de la propuesta, utiliza datos ficticios reproducibles, respeta el orden temporal, relaciona cada objetivo con evidencia y distingue claramente entre diseñado, implementado, probado y validado.

La metodología no intenta demostrar que una empresa mejoró. Busca comprobar que el modelo es coherente, reproducible y técnicamente realizable.

## 3. Apertura sugerida

La explicación puede comenzar conectando los capítulos anteriores:

> El Capítulo I definió el problema y los objetivos. El Capítulo II estableció los fundamentos de OKR, analítica y predicción. El Capítulo III convierte esos elementos en un procedimiento: define qué se observa, de dónde provienen los datos, cómo se calculan los indicadores, cómo se evita utilizar información futura y cómo se evalúa la coherencia del modelo.

Después se aclara el alcance:

> No se estudió una empresa real ni se trabajó con participantes humanos. Se utilizó un caso instrumental simulado, documentación, aplicación web propia y datos ficticios reproducibles. Por ello se puede hablar de viabilidad técnica y coherencia metodológica, pero no de impacto empresarial.

## 4. Estructura general de la metodología

```text
Enfoque de investigación
        ↓
Diseño del caso y delimitación temporal
        ↓
Fuentes, ética y reproducibilidad
        ↓
Variables y matriz metodológica
        ↓
Procedimiento de cinco fases
        ↓
Control de calidad y estrategias de análisis
        ↓
Diagnóstico AS-IS y necesidad TO-BE
        ↓
Validez, confiabilidad y limitaciones
```

## 5. Enfoque y tipo de investigación

La clasificación del estudio combina su finalidad, el alcance de sus resultados, la forma de intervenir sobre los datos y las fuentes utilizadas.

### 5.1 Investigación aplicada

Es aplicada porque utiliza conocimientos de planificación, OKR y analítica para responder a un problema concreto: la planificación de salidas turísticas.

No se limita a describir conceptos; produce un modelo utilizable y una demostración técnica.

### 5.2 Investigación descriptiva

Es descriptiva porque caracteriza:

- el proceso actual;
- la estructura de los datos;
- las relaciones entre salidas, reservas, turistas y pagos;
- el comportamiento agregado de las salidas;
- las condiciones de calidad y disponibilidad temporal.

### 5.3 Investigación propositiva

Es propositiva porque diseña una solución que integra:

- objetivo;
- resultados clave;
- KPI;
- estimaciones;
- iniciativas;
- responsables;
- check-ins;
- retrospectiva.

### 5.4 Diseño no experimental

Es no experimental porque no se manipularon condiciones de una empresa, no se asignaron tratamientos y no se compararon grupos de personas.

Se analizó un caso simulado y se evaluaron artefactos de diseño, datos y software.

### 5.5 Enfoque cuantitativo, documental y técnico

El componente cuantitativo comprende:

- perfilado de datos;
- indicadores descriptivos;
- tendencias;
- preparación del conjunto predictivo;
- comparación de estimaciones mediante métricas.

El componente documental y técnico comprende:

- normativa;
- literatura académica;
- material del módulo;
- estructura de la aplicación web;
- reglas de cálculo;
- pruebas y evidencias del proyecto.

No se presenta como estudio cualitativo de personas porque no se realizaron entrevistas, grupos focales ni observación participante.

### 5.6 Estados de evidencia

Conviene explicar esta diferencia:

| Estado | Significado |
|---|---|
| Diseñado | Componentes, reglas y criterios están definidos. |
| Implementado | Existe código, dato o artefacto verificable. |
| Probado técnicamente | Una comprobación reproducible respalda su funcionamiento. |
| Validado empresarialmente | Fue aplicado y evaluado en una organización real. |

El proyecto alcanza diseño, implementación y pruebas técnicas en distintos componentes. No alcanza validación empresarial.

## 6. Diseño del estudio de caso

El diseño precisa el contexto de demostración, las unidades observadas y el criterio empleado para incluir casos en el análisis.

### 6.1 Caso instrumental simulado

Se utiliza un caso instrumental porque la operadora simulada permite estudiar cómo los registros transaccionales pueden convertirse en evidencia de planificación.

No busca representar estadísticamente a todas las operadoras de Bolivia ni describir una organización existente.

### 6.2 Unidad principal de análisis

La unidad principal es la **salida turística programada**. Cada salida relaciona:

- paquete;
- destino;
- fecha de inicio y finalización;
- capacidad;
- reservas;
- turistas;
- pagos.

Esta unidad permite comparar demanda, capacidad, cupos y resultado económico en un evento concreto.

### 6.3 Unidad predictiva secundaria

Para la predicción se utiliza:

```text
salida × fecha de corte
```

Cada salida puede generar fotografías a:

- 30 días antes;
- 14 días antes;
- 7 días antes.

La etiqueta es la cantidad final de turistas no cancelados. Los predictores solo contienen datos conocidos hasta cada corte.

### 6.4 Población y selección

No existe una muestra de personas. La población analítica está formada por salidas ficticias y sus eventos relacionados.

La selección es censal dentro del conjunto elegible: se aprovechan todas las salidas que cumplen las reglas correspondientes.

Para análisis descriptivo se incluyen las salidas compatibles con los filtros y controles de calidad. Para predicción se requieren, además:

- resultado final observable antes de la fecha de corte;
- fechas válidas;
- relaciones coherentes;
- información suficiente para reconstruir cada fotografía temporal.

Las exclusiones se registran con una causa; no se eliminan casos silenciosamente.

## 7. Delimitación temporal

La dimensión temporal es esencial porque separa lo que existía en la base de datos de aquello que podía conocerse legítimamente en cada momento de decisión.

### 7.1 Periodos utilizados

- Simulación completa: 1 de enero de 2024 a 31 de diciembre de 2026.
- Fecha máxima de información histórica: 13 de noviembre de 2026.
- Línea base del ciclo OKR: enero de 2024 a junio de 2026.
- Ciclo demostrativo completo: tercer trimestre de 2026.
- Seguimiento parcial posterior: 1 de octubre a 13 de noviembre de 2026.
- Fechas posteriores: escenarios prospectivos.

### 7.2 Diferencia entre existencia y observabilidad

Una salida posterior al 13 de noviembre puede existir en la base para una demostración futura, pero su resultado final no puede tratarse como historia observada.

Esta diferencia evita utilizar el futuro como evidencia del pasado.

### 7.3 Regla de fecha de corte

La regla de fecha de corte significa utilizar únicamente la información que ya estaba disponible hasta esa fecha.

Ejemplo:

> Una estimación realizada treinta días antes de la salida solo puede utilizar las reservas, pagos y estados registrados hasta ese momento. Los eventos posteriores quedan excluidos.

Esta regla es esencial para evitar fuga de información.

## 8. Fuentes de información

Cada fuente cumple una función específica y solo respalda afirmaciones compatibles con su naturaleza y alcance.

### 8.1 Tipos de fuentes

El estudio utiliza fuentes con funciones diferentes:

- bibliografía y normativa para fundamentar conceptos;
- presentaciones del diplomado para estructurar KPI, OKR e iniciativas;
- aplicación web y documentación técnica para comprobar reglas y flujos;
- MongoDB local para obtener datos ficticios;
- pruebas y evidencias para verificar implementación;
- libro demostrativo del ciclo OKR para representar objetivos, KR, iniciativas y revisiones.

### 8.2 Cómo explicar la Tabla 6

La Tabla 6 demuestra que cada fuente autoriza un tipo de afirmación distinto.

Ejemplos:

- una fuente académica puede sustentar un concepto;
- una prueba puede demostrar que una fórmula funciona;
- una base ficticia puede producir un escenario reproducible;
- ninguna de esas evidencias demuestra por sí sola impacto empresarial.

Frase de cierre:

> La fuente determina qué se puede afirmar y también qué no se puede concluir.

## 9. Procedencia, reproducibilidad y ética

El uso de datos ficticios exige documentar su origen, asegurar que puedan reproducirse y evitar cualquier interpretación que los presente como evidencia empresarial real.

### 9.1 Datos ficticios reproducibles

Los datos cubren 2024–2026 y utilizan una fecha de corte definida. Su generación conserva parámetros estables de procedencia y versión.

La repetición del mismo procedimiento produce resultados equivalentes y no crea duplicados. Esto respalda reproducibilidad técnica, no realismo empresarial.

### 9.2 Idempotencia

Idempotencia significa que repetir el proceso no vuelve a insertar o modificar innecesariamente los mismos registros.

Esta propiedad permite ejecutar verificaciones sin alterar progresivamente el conjunto de demostración.

### 9.3 Privacidad y minimización

La analítica no utiliza nombres, documentos, teléfonos ni correos en sus resultados. Se presentan datos agregados y no se muestran comprobantes o pagos individuales.

Aunque los datos sean ficticios, se adopta minimización como regla de diseño para evitar que la solución dependa de exponer información personal.

### 9.4 Límites éticos

- No se atribuyen decisiones o problemas a trabajadores reales.
- No se afirma que los patrones representan turistas reales.
- No se presentan pruebas técnicas como impacto empresarial.
- Los supuestos estratégicos se identifican como supuestos de diseño.
- La insuficiencia de datos se acepta como resultado válido.

## 10. Variables y categorías de análisis

El estudio combina magnitudes cuantitativas de la operación con categorías de planificación que permiten estructurar objetivos, resultados clave e iniciativas.

### 10.1 Variables cuantitativas principales

| Variable | Explicación sencilla |
|---|---|
| Turistas vigentes | Personas asociadas a reservas no canceladas. |
| Reservas vigentes | Reservas incluidas según sus estados. |
| Capacidad | Cupos válidos de una salida. |
| Ocupación | Turistas vigentes respecto de la capacidad. |
| Anticipación | Días entre la reserva y el inicio de la salida. |
| Ritmo | Cambio de turistas o reservas durante una ventana. |
| Importe reservado | Valor asociado a reservas incluidas. |
| Pagos registrados | Pagos válidos y sin duplicación. |
| Turistas finales | Turistas no cancelados al cierre. |
| Error absoluto | Diferencia entre resultado observado y estimado. |

### 10.2 Categorías OKR

| Categoría | Evidencia mínima |
|---|---|
| Objetivo | Prioridad cualitativa relacionada con el problema. |
| KR | Indicador, línea base, meta y plazo. |
| KPI | Fórmula, fuente, frecuencia y decisión relacionada. |
| Iniciativa | Hipótesis, KR, responsable y plazo. |
| Check-in | Avance, confianza, obstáculo y siguiente acción. |
| Retrospectiva | Resultado, explicación y aprendizaje. |

### 10.3 Cómo explicar las Tablas 7 y 8

La Tabla 7 convierte conceptos analíticos en variables observables, unidades, momentos y reglas de calidad. La Tabla 8 hace lo mismo con los elementos de planificación.

Juntas muestran que tanto la analítica como OKR se evalúan mediante evidencia definida, no mediante interpretaciones improvisadas.

## 11. Matriz metodológica

La matriz asegura que los objetivos, las fuentes, las técnicas y los productos mantengan una relación explícita y verificable.

### 11.1 Función de la matriz

La matriz metodológica conecta:

```text
Objetivo específico
→ pregunta operativa
→ variables o categorías
→ fuente
→ método
→ producto verificable
→ límite de interpretación
```

### 11.2 Relación con los objetivos

- **OE-1:** produce el diagnóstico del proceso y de la información.
- **OE-2:** produce indicadores y líneas base.
- **OE-3:** produce la estructura y el ciclo OKR.
- **OE-4:** produce el conjunto temporal y la evaluación predictiva.
- **OE-5:** produce el modelo integrado y su evaluación de coherencia.

### 11.3 Cómo explicar la Tabla 9

No es necesario leerla completa. Conviene mostrar una fila como ejemplo:

> Para el objetivo predictivo se pregunta cuántos turistas finales pueden esperarse en cada corte; se utilizan variables temporales y de demanda; se construye un conjunto salida por corte; se comparan una línea base y modelos mediante MAE; y el límite es que una estimación no se convierte en certeza.

La matriz demuestra trazabilidad entre el problema y los productos de la investigación.

## 12. Procedimiento de cinco fases

El procedimiento organiza el trabajo en una secuencia dependiente que parte del diagnóstico y concluye con la evaluación integrada de la propuesta.

### 12.1 Cómo explicar la Figura 3

La Figura 3 debe leerse de izquierda a derecha o siguiendo sus flechas. Cada fase depende de la anterior:

```text
1. Caracterizar y diagnosticar
2. Preparar y describir los datos
3. Diseñar el modelo OKR
4. Preparar y evaluar la predicción
5. Integrar y evaluar la propuesta
```

Las flechas muestran dependencia metodológica, no causalidad empresarial.

### 12.2 Fase 1 — Caracterización y diagnóstico

Se revisan:

- estructura de datos;
- reglas de cálculo;
- interfaz;
- relaciones entre entidades;
- controles de calidad;
- proceso actual desde la programación hasta reservas, turistas y pagos.

El producto es un diagnóstico que separa:

- hechos técnicos verificables;
- inferencias de proceso;
- supuestos organizacionales.

### 12.3 Fase 2 — Preparación y análisis descriptivo

Se realizan las siguientes actividades:

- normalizar fechas y estados;
- validar capacidad;
- comprobar relaciones;
- excluir reservas canceladas;
- evitar pagos duplicados;
- calcular indicadores globales, por periodo y por salida;
- aplicar filtros;
- representar estados sin datos o con información inválida.

El producto son líneas base e indicadores que pueden aportar evidencia a los KR.

### 12.4 Fase 3 — Diseño del modelo OKR

El problema se convierte en un objetivo demostrativo. Para cada KR se definen:

- indicador;
- línea base;
- meta;
- periodo;
- fuente;
- responsable;
- frecuencia de revisión;
- guardrail o condición de control.

Las iniciativas se relacionan con los KR y se priorizan considerando impacto, confianza y facilidad. Se establece un ciclo trimestral, check-ins semanales y retrospectiva.

Los valores del libro demostrativo son ficticios y permiten probar el instrumento, no afirmar una implantación real.

### 12.5 Fase 4 — Preparación predictiva

Se construye una fila por `salida × corte`. Para cada observación:

- se congela la información disponible;
- se excluyen campos posteriores;
- se conserva la etiqueta final únicamente para evaluar después;
- se divide el conjunto respetando el tiempo;
- se compara una línea base con candidatos de complejidad controlada.

Si no existe información suficiente, se reduce la complejidad o se declara insuficiencia.

### 12.6 Fase 5 — Evaluación e integración

Se evalúan:

- MAE por horizonte;
- comparación con línea base;
- estabilidad y comportamiento en casos extremos;
- trazabilidad entre problema, KR, evidencia e iniciativas;
- fórmulas y estados de error;
- acceso por roles;
- presentación agregada sin colecciones completas en el navegador.

La evaluación demuestra consistencia y viabilidad técnica, no cambio empresarial.

## 13. Preparación y control de calidad

Antes de calcular indicadores o estimaciones, se aplican controles para evitar que errores de fechas, estados, relaciones o capacidades distorsionen los resultados.

### 13.1 Normalización temporal

- La fecha final no puede ser anterior a la inicial.
- Las fechas se manejan con una referencia uniforme.
- Cada evento se compara con su fecha de corte.

### 13.2 Estados incluidos

Se consideran los estados compatibles con el contrato analítico y se excluye `cancelled`. El estado histórico no se reemplaza por información final que todavía no existía en el corte.

### 13.3 Integridad y duplicados

- Cada reserva debe relacionarse con una salida y turistas válidos.
- Cada pago debe relacionarse con una reserva.
- Los pagos se deduplican por identificador.
- Las relaciones rotas y fechas posteriores al corte se reportan.
- Ningún registro se elimina silenciosamente sin motivo y conteo.

### 13.4 Capacidad y extremos

La capacidad debe ser un entero positivo. Si no es válida:

- ocupación queda no disponible;
- cupos quedan no disponibles;
- se muestra un estado de calidad.

Si la demanda supera la capacidad, no se oculta el resultado. Se muestra sobreocupación y se informa cero cupos disponibles.

### 13.5 Ficha de calidad

Cada ejecución registra:

- periodo;
- fecha de corte;
- procedencia;
- versión;
- conteos de entrada y salida;
- exclusiones;
- completitud;
- fechas y capacidades válidas;
- suficiencia histórica.

Esto permite interpretar un indicador junto con las condiciones que lo produjeron.

## 14. Estrategia descriptiva

El análisis sigue esta secuencia:

1. conciliar salidas, reservas, turistas, capacidad, importes y pagos;
2. calcular ocupación, cupos, anticipación y ritmo;
3. segmentar por periodos o grupos cuando existen suficientes casos;
4. distinguir salidas históricas, futuras y sin información suficiente;
5. mostrar unidad, periodo, filtros y origen ficticio en cada resultado.

La línea base del ciclo Q3 2026 utiliza solamente información de enero de 2024 a junio de 2026.

## 15. Estrategia predictiva

La predicción se plantea como una referencia de planificación sometida a comparación, control temporal y comunicación explícita de su incertidumbre.

### 15.1 Objetivo

Estimar la cantidad final de turistas no cancelados por salida.

### 15.2 Comparación

Se compara una línea base sencilla con modelos interpretables adecuados al volumen disponible.

Un modelo más complejo solo se considera útil si:

- mejora consistentemente la línea base;
- no utiliza información futura;
- conserva estabilidad;
- puede explicarse;
- funciona de forma razonable en casos extremos.

### 15.3 Salida de la estimación

Debe incluir:

- valor esperado;
- horizonte;
- fecha de cálculo;
- versión;
- periodo de evaluación;
- MAE histórico;
- advertencias;
- estado de suficiencia.

La precisión no es el único criterio y nunca se interpreta como garantía.

## 16. Estrategia de evaluación del ciclo OKR

El ciclo se evalúa mediante trazabilidad y coherencia, no mediante impacto empresarial.

Se revisa que:

- cada KR responda al problema;
- cada KR tenga fórmula, fuente, línea base, meta y plazo;
- cada iniciativa indique qué KR busca mover;
- los check-ins utilicen información disponible en ese momento;
- la retrospectiva registre aprendizaje;
- actividad y resultado no se confundan.

Los porcentajes del ciclo demostrativo son ficticios y sirven para probar el instrumento.

## 17. Diagnóstico AS-IS y necesidad TO-BE

La comparación distingue las capacidades actualmente demostrables de la aplicación web y las capacidades de planificación que aporta el modelo propuesto.

### 17.1 AS-IS verificable

La aplicación web permite gestionar:

- personal;
- paquetes;
- tipos de tour;
- destinos;
- salidas;
- reservas;
- turistas;
- pagos.

También diferencia roles y utiliza carga progresiva en listas extensas.

La aplicación web dispone de una capacidad analítica funcional con:

- resumen;
- filtros;
- listado paginado;
- tendencias;
- ritmo de reservas;
- detalle por salida;
- estimaciones a 30, 14 y 7 días;
- evaluación económica y orientación para revisar decisiones.

Estas funciones fueron probadas técnicamente con datos ficticios.

### 17.2 Brecha que todavía aborda el modelo

La aplicación web aporta evidencia, pero no administra por sí sola:

- formulación del objetivo;
- resultados clave;
- iniciativas;
- responsables;
- check-ins;
- retrospectiva.

El modelo propuesto organiza cómo utilizar la evidencia dentro de ese ciclo.

La principal brecha externa pendiente es validar la propuesta con una operadora de turismo y datos empresariales autorizados.

### 17.3 Cómo explicar la Tabla 10

La tabla compara el estado actual con la necesidad propuesta. Su mensaje principal es:

> Existen datos, aplicación web y analítica técnicamente funcionales; el modelo TO-BE integra esa evidencia con OKR y aprendizaje. La validación empresarial queda fuera del alcance realizado.

### 17.4 Nota de coherencia para la exposición

La síntesis textual del Capítulo III conserva una descripción anterior que menciona tendencias y preparación predictiva como pendientes. Sin embargo, el diagnóstico actualizado del mismo capítulo y las evidencias técnicas posteriores confirman que la aplicación web ya incorpora resumen, tendencias, estimaciones y detalle analítico.

Durante la exposición debe utilizarse el estado actualizado:

> Analítica implementada y probada técnicamente con datos ficticios; integración conceptual con el ciclo OKR diseñada; validación empresarial pendiente.

Esta precisión no autoriza afirmar implantación organizacional ni impacto real.

## 18. Validez, confiabilidad y limitaciones

La interpretación final requiere revisar qué aspectos están respaldados por el procedimiento, cuáles pueden reproducirse y qué afirmaciones quedan fuera del alcance del estudio.

### 18.1 Validez interna

Se apoya en:

- definiciones estables;
- trazabilidad;
- separación temporal;
- reglas de inclusión y exclusión;
- coherencia entre variables y objetivos.

### 18.2 Confiabilidad técnica

Se refuerza mediante:

- generación determinista;
- fórmulas versionadas;
- pruebas automatizadas;
- conteos conciliados;
- auditorías;
- resultados reproducibles.

### 18.3 Validez conceptual

Se revisa mediante la correspondencia:

```text
Problema → pregunta → objetivos → variables
→ métodos → productos → conclusiones
```

### 18.4 Limitaciones

- datos ficticios;
- ausencia de organización real;
- posible diferencia entre simulación y demanda efectiva;
- cantidad limitada de casos en ciertos segmentos;
- posibilidad de que un modelo complejo no mejore la línea base;
- ausencia de generalización estadística;
- ausencia de atribución causal;
- falta de validación con usuarios empresariales.

Un resultado predictivo que no supere la línea base sigue siendo válido si se documenta con honestidad.

## 19. Cierre sugerido

> El Capítulo III definió una metodología aplicada, descriptiva, propositiva y no experimental sobre un caso simulado. Estableció la salida como unidad principal y la combinación salida por corte como unidad predictiva. Delimitó periodos, fuentes, variables, ética y reglas de calidad; relacionó cada objetivo con evidencia mediante la matriz metodológica; y organizó el procedimiento en cinco fases, desde el diagnóstico hasta la integración. La aplicación web y la analítica fueron probadas técnicamente con datos ficticios, mientras la validación empresarial permanece pendiente. Con esta metodología, el Capítulo IV puede presentar la propuesta y sus resultados sin confundir diseño, implementación, prueba técnica e impacto real.

## 20. Guion para una exposición de 12 a 15 minutos

La siguiente distribución ayuda a mantener una exposición equilibrada sin concentrar demasiado tiempo en definiciones aisladas.

### Minuto 1 — Función del capítulo

Explicar que convierte el problema y la teoría en un procedimiento verificable.

### Minutos 2 y 3 — Enfoque de investigación

Describir el carácter aplicado, descriptivo, propositivo y no experimental. Aclarar que no existen participantes humanos.

### Minutos 4 y 5 — Caso, unidad y tiempo

Explicar salida turística, salida por corte, selección censal y regla de fecha de corte.

### Minuto 6 — Fuentes, ética y reproducibilidad

Explicar qué fuente respalda cada afirmación, por qué los datos son ficticios y cómo se protege la privacidad.

### Minutos 7 y 8 — Variables y matriz

Presentar variables principales, categorías OKR y la trazabilidad de los cinco objetivos.

### Minutos 9 y 10 — Procedimiento

Explicar las cinco fases mediante la Figura 3.

### Minuto 11 — Calidad de datos

Resumir fechas, estados, integridad, duplicados, capacidad y ficha de calidad.

### Minutos 12 y 13 — Estrategias de análisis

Explicar línea base, indicadores, partición temporal, modelos candidatos, MAE y suficiencia.

### Minuto 14 — AS-IS y TO-BE

Indicar qué está implementado en la aplicación web y qué aporta el modelo OKR.

### Minuto 15 — Validez y límites

Cerrar diferenciando prueba técnica con datos ficticios y validación empresarial.

## 21. Versión breve para explicar en dos minutos

> El Capítulo III define cómo se obtuvo y evaluó la evidencia de la investigación. El estudio es aplicado, descriptivo, propositivo y no experimental. Utiliza un caso simulado, sin participantes humanos ni datos de una empresa real. La unidad principal es cada salida turística y, para predicción, cada combinación de salida con un corte de 30, 14 o 7 días.
>
> La metodología utiliza todos los casos ficticios elegibles y respeta una fecha máxima de información. Mediante la regla de fecha de corte, cada cálculo solo utiliza datos conocidos en su fecha de referencia. Se controlan fechas, estados, relaciones, duplicados, capacidad y suficiencia. La matriz metodológica conecta cada objetivo con preguntas, variables, fuentes, métodos, productos y límites.
>
> El procedimiento tiene cinco fases: diagnóstico, análisis descriptivo, diseño OKR, preparación predictiva e integración. La predicción compara una línea base con modelos de complejidad controlada y se evalúa mediante MAE. La aplicación web proporciona indicadores, tendencias y estimaciones probadas técnicamente con datos ficticios; el modelo organiza su utilización mediante resultados clave, iniciativas, check-ins y retrospectiva. La validación con una operadora real continúa fuera del alcance realizado.

## 22. Preguntas probables y respuestas

Estas respuestas condensan las decisiones metodológicas que con mayor probabilidad requerirán aclaración durante la defensa.

### ¿Por qué la investigación es aplicada?

Porque utiliza conocimientos de OKR y analítica para diseñar una solución orientada al problema concreto de planificación de salidas.

### ¿Por qué es propositiva?

Porque no se limita a describir la situación; construye un modelo con resultados clave, indicadores, predicción, iniciativas y revisión.

### ¿Por qué es no experimental?

Porque no manipula condiciones de una empresa, no asigna tratamientos y no compara grupos de personas. Evalúa un caso simulado y artefactos técnicos.

### ¿Existe una muestra de turistas?

No. No se estudian personas como participantes. La población analítica está formada por salidas ficticias y sus eventos relacionados.

### ¿Por qué la selección es censal?

Porque se utilizan todos los casos ficticios que cumplen las reglas de elegibilidad, preservando además el orden temporal.

### ¿Cuál es la diferencia entre unidad de análisis y unidad predictiva?

La unidad principal es la salida programada. La unidad predictiva es una fotografía de esa salida en una fecha de corte determinada.

### ¿Qué significa fecha de corte?

Significa reconstruir el estado utilizando únicamente la información disponible hasta una fecha determinada. Impide que una predicción use reservas, pagos o estados posteriores.

### ¿Cómo se garantiza la reproducibilidad?

Mediante configuración estable, fecha de corte, procedencia, reglas versionadas, ejecución idempotente, conteos, pruebas y auditorías.

### ¿Por qué los datos ficticios no validan el modelo empresarialmente?

Porque una simulación puede comprobar reglas y funcionamiento, pero no reproduce necesariamente el comportamiento de clientes, trabajadores y restricciones de una empresa real.

### ¿Cómo se evita seleccionar solamente los mejores casos?

Se utilizan todos los casos elegibles y se registran las exclusiones por causa. La selección no depende del resultado obtenido.

### ¿Qué ocurre con una capacidad inválida?

No se calcula ocupación ni cupos engañosos. Se devuelve un estado de calidad y se registra la incidencia.

### ¿Qué ocurre si turistas supera la capacidad?

El valor no se recorta. Se conserva la ocupación superior a 100 %, se muestran cero cupos disponibles y se marca la condición para revisión.

### ¿Qué pasa si el modelo predictivo no mejora la línea base?

Se documenta ese resultado. No se fuerza una conclusión favorable ni se adopta mayor complejidad sin evidencia.

### ¿Qué evalúa realmente el ciclo OKR?

Su coherencia y trazabilidad: relación entre problema, objetivo, KR, evidencia, iniciativas, check-ins y aprendizaje. No evalúa impacto real en una empresa.

### ¿Qué falta validar?

La aplicación del modelo en una operadora real con datos autorizados, revisión de personas expertas y seguimiento de ciclos reales.

## 23. Errores que deben evitarse

- Decir que se estudió una empresa real.
- Afirmar que existieron entrevistas o participantes humanos.
- Hablar de una muestra de turistas como sujetos de investigación.
- Confundir todos los registros con casos elegibles.
- Tratar fechas posteriores al corte como historia observada.
- Usar el resultado final como predictor en un corte anterior.
- Eliminar registros sin documentar la causa.
- Calcular ocupación con capacidad inválida.
- Ocultar sobreocupación o sobrepago.
- Confundir conteos brutos de documentos con indicadores analíticos.
- Presentar datos ficticios como comportamiento empresarial.
- Afirmar que una prueba técnica equivale a validación real.
- Decir que la aplicación web administra por sí sola el ciclo OKR.
- Presentar el MAE como garantía de precisión futura.
- Afirmar causalidad o mejora empresarial.
- Repetir que tendencias y predicción siguen pendientes; ya están implementadas y probadas técnicamente.

## 24. Frases de transición

- **Del enfoque al caso:** “Definido el tipo de investigación, corresponde precisar sobre qué unidad y evidencia se aplicará”.
- **Del caso al tiempo:** “La salida es la unidad principal, pero sus datos solo pueden interpretarse respetando cuándo estuvieron disponibles”.
- **Del tiempo a las fuentes:** “Establecida la fecha de corte, se clasifica cada fuente según el tipo de afirmación que puede respaldar”.
- **De las fuentes a las variables:** “Las fuentes deben traducirse en variables y categorías observables”.
- **De las variables a la matriz:** “La matriz conecta esas variables con cada objetivo y producto de investigación”.
- **De la matriz al procedimiento:** “Con la trazabilidad definida, el trabajo se organiza en cinco fases dependientes”.
- **Del procedimiento a la calidad:** “Antes de interpretar resultados, se comprueba que fechas, estados, relaciones y capacidades sean válidos”.
- **De la calidad al análisis:** “Sobre los datos controlados se aplican las estrategias descriptiva y predictiva”.
- **Del análisis al diagnóstico:** “Finalmente se compara la capacidad actual con la propuesta integrada”.
- **Del diagnóstico a las limitaciones:** “El alcance técnico debe interpretarse junto con sus límites de validez”.

## 25. Tarjeta mental del capítulo

```text
Aplicada, descriptiva, propositiva y no experimental.
Caso simulado, sin participantes humanos.
Unidad principal: salida turística.
Unidad predictiva: salida por corte.
Selección censal de casos elegibles.
Fecha máxima histórica: 13 de noviembre de 2026.
Fecha de corte: usar solo la información disponible hasta cada fecha.
Datos ficticios, reproducibles e idempotentes.
Cinco fases: diagnosticar, describir, diseñar OKR,
predecir e integrar.
Calidad antes de cálculo.
Línea base antes de mayor complejidad.
MAE mide error promedio en turistas.
La aplicación web aporta evidencia.
El modelo OKR organiza su utilización.
Probado técnicamente no significa validado empresarialmente.
```

