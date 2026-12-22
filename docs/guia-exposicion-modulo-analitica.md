# Guía de exposición del módulo de planificación analítica

## 1. Propósito de esta guía

Esta guía permite explicar, de manera ordenada y comprensible, el trabajo realizado en el módulo de planificación analítica de la aplicación web de una operadora de turismo. Está pensada para una exposición ante personas que no necesariamente conocen programación, estadística o analítica de datos.

El módulo no reemplaza la decisión de la persona responsable ni convierte la aplicación web en una plataforma de gestión de OKR. Su función es transformar los datos disponibles en evidencia útil para formular prioridades, dar seguimiento a resultados clave y revisar iniciativas relacionadas con la planificación de salidas turísticas.

## 2. Problema que se busca atender

Una operadora de turismo debe decidir con anticipación cómo actuar frente a cada salida programada. Para ello necesita conocer cuántas personas reservaron, cuánto espacio queda, si la demanda crece al ritmo esperado, si se alcanzará el mínimo económico y qué salidas requieren atención prioritaria.

Cuando estos datos se encuentran dispersos o se revisan tardíamente, pueden aparecer decisiones basadas en información incompleta. El problema central abordado es, por tanto, la dificultad para planificar las salidas turísticas con prioridades claras, seguimiento periódico y evidencia suficiente.

La propuesta organiza esa planificación mediante OKR y utiliza el módulo de analítica como herramienta de apoyo. La relación puede resumirse así:

```text
Problema de planificación
        ↓
Objetivos y resultados clave mediante OKR
        ↓
KPI, analítica descriptiva y estimaciones como evidencia
        ↓
Revisión de iniciativas y decisión de la persona responsable
```

## 3. Papel del módulo dentro del modelo OKR

OKR proporciona el marco para definir qué se quiere mejorar y cómo se medirá el avance. El módulo aporta la evidencia necesaria para hacer seguimiento. Por ejemplo, un resultado clave podría relacionarse con la ocupación de las salidas o con la reducción de salidas que llegan a su fecha límite sin alcanzar el mínimo necesario.

Los indicadores y estimaciones permiten:

- establecer una línea base;
- observar la evolución de los resultados;
- identificar desviaciones;
- priorizar salidas que requieren atención;
- evaluar si una iniciativa está produciendo el efecto esperado;
- ajustar iniciativas durante los controles periódicos del ciclo OKR.

La analítica no constituye el objetivo por sí sola. Es una herramienta para convertir datos en evidencia y apoyar el aprendizaje y la toma de decisiones dentro del ciclo OKR.

## 4. Alcance funcional

El módulo reúne en una sola vista información descriptiva, tendencias, estimaciones y evaluación económica por salida. Está disponible para los roles de administrador y operador de ventas. El rol de guía de turismo no accede a esta información, porque no corresponde a sus funciones.

El alcance implementado comprende:

- indicadores generales del periodo;
- filtros dependientes por periodo, destino, paquete turístico y salida;
- listado paginado y priorizado de salidas;
- detalle de reservas y ocupación por salida;
- evolución histórica de las reservas;
- estimación de turistas al inicio de la salida;
- planificación económica y cálculo del mínimo necesario;
- orientación gradual según viabilidad y urgencia;
- explicaciones en lenguaje claro;
- protección de datos personales y control de acceso.

## 5. Preparación de los datos

Para demostrar el funcionamiento sin utilizar información personal de clientes reales, se trabajó con datos ficticios. Estos reproducen de forma controlada entidades como destinos, paquetes, salidas, reservas, turistas y pagos.

La generación de datos se diseñó para ser:

- **determinista:** la misma configuración genera los mismos resultados;
- **reproducible:** se puede repetir la demostración y verificar sus resultados;
- **idempotente:** ejecutar nuevamente el proceso no duplica los registros;
- **coherente:** se preservan las relaciones entre salidas, reservas, turistas y pagos;
- **temporalmente controlada:** una estimación solo utiliza información que habría estado disponible en su fecha de referencia.

En la aplicación web los nombres se muestran como datos operativos normales para mantener una demostración realista. Sin embargo, en la documentación académica se declara expresamente que el conjunto de datos es ficticio y que no representa resultados de una empresa real.

## 6. Filtros para delimitar el análisis

La consulta comienza seleccionando el periodo de las salidas. Los campos **Salida desde** y **Salida hasta** utilizan calendarios y presentan las fechas en formato `dd/mm/aaaa`. La fecha final no puede ser anterior a la fecha inicial.

Después se aplica una selección dependiente:

1. **Destino:** muestra los destinos disponibles dentro del periodo.
2. **Paquete turístico:** solo muestra paquetes pertenecientes al destino elegido.
3. **Salida:** solo muestra fechas correspondientes al paquete seleccionado.

Si se cambia una selección superior, los valores inferiores incompatibles se limpian. Esto evita combinaciones imposibles y ayuda a que la persona usuaria comprenda qué conjunto está analizando.

## 7. Indicadores generales del periodo

La pantalla presenta primero cuatro indicadores operativos:

| Indicador | Qué responde | Cálculo general |
|---|---|---|
| Turistas confirmados | ¿Cuántas personas tienen una reserva vigente? | Suma de turistas en reservas no canceladas. |
| Reservas vigentes | ¿Cuántas reservas activas existen? | Conteo de reservas no canceladas. |
| Ocupación confirmada | ¿Qué proporción de la capacidad ya está ocupada? | Turistas confirmados ÷ capacidad válida × 100. |
| Cupos disponibles | ¿Cuántos espacios aún pueden venderse? | Capacidad menos turistas confirmados, con mínimo de cero. |

La información financiera secundaria se mantiene disponible sin competir con los indicadores principales:

- importe reservado;
- pagos registrados;
- saldo pendiente;
- promedio de personas por reserva.

Esta jerarquía responde primero a la situación operativa de las salidas y permite consultar después el detalle financiero.

## 8. Listado y priorización de salidas

El listado muestra fecha, paquete, destino, turistas, capacidad, ocupación y situación. Los resultados se entregan por páginas para evitar cargar toda la información al mismo tiempo.

La persona usuaria puede ordenar las salidas cronológicamente o elegir **Atención primero**. Este segundo orden coloca arriba las situaciones que requieren una revisión más urgente. Entre los estados visibles se encuentran:

- información económica incompleta;
- decisión requerida;
- revisión prioritaria;
- acción comercial recomendada;
- faltan determinados turistas;
- mínimo alcanzado;
- capacidad completa;
- salida histórica.

Los colores ayudan a reconocer los estados, pero el significado también se expresa con texto. De esa manera la interpretación no depende únicamente del color.

## 9. Resumen administrativo de una salida

Al abrir el detalle, la información más importante aparece primero. El resumen responde tres preguntas:

1. ¿Cómo está la salida?
2. ¿Qué falta o qué riesgo existe?
3. ¿Qué conviene evaluar ahora?

El resumen reúne la situación, los turistas confirmados, el mínimo final, los turistas faltantes, el resultado económico con signo, la fecha relevante y una acción sugerida para evaluar.

Las salidas históricas se identifican como tales y no reciben recomendaciones comerciales vigentes. Para ellas se explica que el análisis corresponde a la información disponible antes de la salida.

## 10. Analítica descriptiva y tendencias

La analítica descriptiva explica lo ocurrido hasta una fecha determinada. El gráfico **Cómo crecieron las reservas** muestra cómo aumentaron los turistas confirmados a medida que se acercó la salida.

La información puede agruparse por día, semana o mes y se complementa con una tabla que muestra:

- turistas nuevos durante cada intervalo;
- turistas acumulados;
- reservas acumuladas;
- días observados;
- promedio de turistas nuevos por día.

Cuando el primer o el último intervalo no abarca un periodo completo, la aplicación web lo explica en lenguaje cotidiano. De esta manera se evita comparar directamente un intervalo parcial con otros completos.

## 11. Analítica predictiva

La estimación busca responder una pregunta concreta: **¿cuántos turistas podrían estar confirmados al inicio de la salida?**

Se definieron tres momentos de revisión:

- 30 días antes;
- 14 días antes;
- 7 días antes.

Para construir y evaluar la estimación se utilizó una partición cronológica de los datos: 70 % para aprendizaje, 15 % para validación y 15 % para evaluación final. Se compararon métodos sencillos e interpretables, entre ellos una línea base basada en los confirmados hasta la fecha, demanda restante histórica, regresión regularizada y árbol de decisión.

El método recomendado se selecciona según su desempeño en datos anteriores, sin utilizar información futura en la fecha de referencia. Esta precaución evita la fuga temporal, es decir, que la estimación conozca anticipadamente datos que todavía no existían.

La aplicación web presenta:

- turistas confirmados en la fecha de referencia;
- total estimado al inicio de la salida;
- ocupación estimada;
- margen orientativo de la estimación;
- fecha de referencia;
- explicación de cómo interpretar el resultado.

El margen se obtiene a partir del error absoluto medio histórico, conocido técnicamente como MAE. No es un intervalo de probabilidad ni una garantía. Expresa cuánto se desvió normalmente el método al evaluarlo con datos anteriores y debe interpretarse junto con los confirmados, la capacidad y el contexto de la salida.

Cuando no existe información suficiente, la capacidad no es válida o el modelo necesita actualización, la aplicación web muestra un estado explicativo en lugar de producir una cifra engañosa.

## 12. Planificación económica

Cada salida puede incluir un plan económico compuesto por:

- costos fijos, como transporte, guía y costos administrativos;
- costo variable por turista, como alimentación y entradas;
- precio por turista;
- mínimo operativo opcional;
- fecha de inicio de seguimiento;
- fecha límite para revisar la salida.

Los cálculos principales son:

```text
Aporte por turista = precio por turista − costo variable por turista

Mínimo económico = redondeo hacia arriba de
                   (costos fijos ÷ aporte por turista)

Mínimo final = el mayor entre el mínimo económico
               y el mínimo operativo, si este fue definido
```

Por ejemplo, si los costos fijos son Bs 2.800, el precio es Bs 500 y el costo variable es Bs 150, cada turista aporta Bs 350 para cubrir los costos fijos. En ese caso se requieren ocho turistas para alcanzar el punto de equilibrio.

El módulo compara ese mínimo con:

- los turistas actualmente confirmados;
- los turistas estimados al inicio de la salida, cuando existe una estimación válida.

También calcula un resultado planificado simplificado. Este resultado sirve para revisar alternativas, pero no reemplaza un estado contable ni representa una utilidad definitiva.

## 13. Orientación gradual para la decisión

La orientación combina dos dimensiones que se mantienen separadas:

- **viabilidad:** si la demanda confirmada o estimada cubre el mínimo final;
- **urgencia:** cuánto tiempo queda antes de la fecha límite definida.

Según la evidencia disponible, la aplicación web puede orientar a:

- continuar el seguimiento;
- evaluar una acción comercial;
- priorizar una acción;
- revisar alternativas y tomar una decisión;
- completar primero la información económica faltante.

La orientación es gradual porque una salida que todavía no alcanza el mínimo no necesariamente requiere la misma respuesta si faltan treinta días que si su fecha límite ya llegó.

La aplicación web nunca mantiene, reprograma o cancela una salida automáticamente. La decisión final corresponde a la persona responsable, quien debe considerar también factores que no necesariamente están registrados, como disponibilidad de proveedores, condiciones climáticas o compromisos comerciales.

## 14. Lenguaje claro y experiencia de uso

El módulo fue revisado para que pueda ser comprendido por personas sin formación técnica. Entre las mejoras realizadas se encuentran:

- traducción de términos y mensajes técnicos;
- explicaciones breves junto a los indicadores;
- separación entre datos confirmados y estimados;
- advertencias que explican la causa y la acción posible;
- fechas en formato día, mes y año;
- jerarquía visual centrada en la decisión;
- contenido secundario en secciones desplegables;
- reducción de mensajes repetidos;
- estados expresados mediante texto y color;
- controles utilizables con teclado y etiquetas accesibles.

El detalle se organiza progresivamente en **Resumen para decidir**, **Demanda y estimación** y **Costos y punto de equilibrio**. Así, la persona usuaria encuentra primero la conclusión operativa y abre el detalle solo cuando lo necesita.

## 15. Seguridad, privacidad y rendimiento

La analítica utiliza resultados agregados y no expone nombres de turistas, correos, teléfonos ni información individual de pagos. También reutiliza la autenticación y el control de roles de la aplicación web.

Para mantener un funcionamiento estable:

- los listados se cargan por páginas mediante cursores;
- las consultas aplican límites y filtros validados;
- las relaciones utilizadas con frecuencia cuentan con índices;
- el navegador no recibe colecciones transaccionales completas;
- los cálculos se realizan en el backend y se entregan mediante contratos definidos.

Estas decisiones reducen la carga en el navegador y evitan exponer información que no es necesaria para la planificación.

## 16. Arquitectura simplificada

El funcionamiento puede explicarse en cuatro capas:

```text
Base de datos MongoDB
        ↓
Backend: filtra, agrega, calcula y protege la información
        ↓
API de analítica: entrega indicadores, salidas, tendencias,
estimaciones y evaluación económica
        ↓
Frontend: presenta filtros, indicadores, gráficos,
estados y orientación en lenguaje claro
```

MongoDB se ejecuta en Docker durante el desarrollo. El backend está construido con Express y TypeScript, y el frontend con React, Vite y Material UI.

## 17. Verificación realizada

El módulo fue sometido a pruebas técnicas sobre reglas, cálculos, contratos, roles, privacidad, paginación, filtros, estados y presentación. En el último cierre integral disponible:

- el backend aprobó 177 de 177 pruebas y su proceso de construcción;
- el frontend aprobó 84 de 84 pruebas y su proceso de construcción;
- la revisión dirigida de calidad no presentó errores nuevos;
- se comprobaron los principales flujos de la interfaz con la aplicación levantada.

Esto permite afirmar que el prototipo fue **implementado y probado técnicamente** dentro del alcance definido. No permite afirmar que haya sido validado empresarialmente, porque no se realizó un estudio con una operadora real ni se utilizaron datos reales de clientes.

## 18. Limitaciones que deben declararse

La presentación debe reconocer las siguientes limitaciones:

- los datos son ficticios y no representan el desempeño de una empresa real;
- las estimaciones dependen de la calidad y cantidad de datos históricos;
- el margen orientativo no constituye una probabilidad ni garantiza el resultado;
- el cálculo económico es una referencia de planificación, no un estado contable;
- las recomendaciones no incluyen todos los factores externos que pueden afectar una salida;
- no se realizó validación empresarial ni evaluación formal con usuarios externos;
- el volumen de prueba permite demostrar el diseño, pero un crecimiento considerable requeriría revisar nuevamente índices y rendimiento.

Estas limitaciones no invalidan la propuesta. Delimitan con honestidad qué se demostró técnicamente y qué requeriría una etapa posterior.

## 19. Guion sugerido para una demostración de 7 a 10 minutos

### Paso 1. Presentar el problema

Explicar que la operadora necesita revisar muchas salidas y que no todas requieren la misma atención. La dificultad consiste en decidir a tiempo con evidencia organizada.

### Paso 2. Relacionar el módulo con OKR

Indicar que OKR define los objetivos y resultados clave, mientras el módulo aporta KPI, tendencias y estimaciones para seguirlos y ajustar iniciativas.

### Paso 3. Mostrar los filtros

Seleccionar un periodo y demostrar la relación destino → paquete turístico → salida. Mencionar que la fecha final nunca puede ser anterior a la inicial.

### Paso 4. Explicar los indicadores

Describir turistas confirmados, reservas vigentes, ocupación y cupos disponibles. Abrir brevemente la información financiera secundaria.

### Paso 5. Priorizar las salidas

Elegir **Atención primero** y mostrar cómo las salidas que requieren revisión aparecen antes que aquellas que ya alcanzaron su mínimo.

### Paso 6. Abrir una salida

Leer primero el resumen administrativo: situación, mínimo, faltantes, resultado y acción sugerida. Esto demuestra que la conclusión aparece antes que los detalles.

### Paso 7. Mostrar tendencia y estimación

Explicar la curva de crecimiento, elegir un horizonte de 30, 14 o 7 días y diferenciar claramente confirmados de estimados. Aclarar que el margen es orientativo.

### Paso 8. Mostrar la evaluación económica

Explicar costos fijos, costo variable, aporte por turista, mínimo económico y mínimo final. Relacionar el resultado con la fecha límite.

### Paso 9. Cerrar con la decisión humana

Recordar que la aplicación web organiza evidencia y propone aspectos para evaluar, pero no decide automáticamente. La persona responsable revisa la información y ajusta sus iniciativas dentro del ciclo OKR.

## 20. Preguntas probables y respuestas sugeridas

### ¿El módulo administra los OKR?

No. El modelo de planificación utiliza OKR para definir objetivos, resultados clave e iniciativas. El módulo proporciona la evidencia analítica necesaria para darles seguimiento.

### ¿Por qué se utilizaron datos ficticios?

Porque permiten demostrar la solución sin comprometer datos personales ni afirmar resultados de una empresa real. Además, fueron generados de forma reproducible y coherente para realizar pruebas técnicas.

### ¿La predicción indica exactamente cuántos turistas llegarán?

No. Es una estimación basada en patrones anteriores. Se muestra junto con un margen orientativo y debe interpretarse con los datos confirmados y el contexto operativo.

### ¿Por qué existen estimaciones a 30, 14 y 7 días?

Porque representan momentos progresivos de revisión. A medida que la salida se acerca, existe más información confirmada y la operadora puede ajustar sus iniciativas con mayor precisión.

### ¿Qué significa ocupación?

Es el porcentaje de la capacidad de una salida que ya está cubierta por turistas confirmados. Una ocupación de 50 % significa que se confirmó la mitad de los cupos disponibles.

### ¿Qué diferencia existe entre capacidad y mínimo?

La capacidad es el máximo de turistas que puede admitir la salida. El mínimo es la cantidad necesaria para cumplir las condiciones económicas y, cuando corresponde, operativas.

### ¿La aplicación web puede cancelar una salida?

No. Solo presenta evidencia y acciones que conviene evaluar. Mantener, promover, reprogramar o cancelar sigue siendo una decisión humana.

### ¿Qué se comprobó realmente?

Se comprobó técnicamente el funcionamiento del prototipo, sus reglas, cálculos, accesos y presentación con datos ficticios. La validación empresarial con una operadora real queda como trabajo posterior.

### ¿Qué aporta esto frente a un tablero convencional?

No se limita a mostrar cifras. Relaciona los indicadores con cada salida, muestra su evolución, estima la demanda, calcula el mínimo económico, prioriza situaciones y traduce la evidencia en una orientación revisable dentro del ciclo OKR.

## 21. Glosario breve

| Término | Explicación sencilla |
|---|---|
| OKR | Método para definir objetivos, resultados medibles e iniciativas. |
| KPI | Indicador utilizado para observar el comportamiento de una actividad. |
| Resultado clave | Resultado medible que permite comprobar el avance de un objetivo. |
| Iniciativa | Acción o conjunto de acciones que se ejecutan para avanzar hacia un resultado clave. |
| Capacidad | Cantidad máxima de turistas admitida en una salida. |
| Ocupación | Porcentaje de la capacidad cubierto por turistas confirmados. |
| Aporte por turista | Parte del precio de cada turista que queda para cubrir costos fijos después de descontar su costo variable. |
| Punto de equilibrio | Cantidad de turistas necesaria para cubrir los costos incluidos en el plan. |
| Analítica descriptiva | Explicación de lo que ocurrió o está ocurriendo con los datos disponibles. |
| Analítica predictiva | Estimación de un resultado futuro a partir de información histórica. |
| MAE | Error promedio histórico del método, expresado en la misma unidad del resultado; en este caso, turistas. |
| Fecha de referencia | Momento hasta el cual se permite utilizar información para elaborar una estimación. |
| Cursor | Mecanismo interno que permite cargar una página de resultados sin descargar toda la colección. |

## 22. Resumen para explicar en un minuto

El módulo de planificación analítica fue creado para apoyar la planificación de salidas turísticas dentro de un modelo basado en OKR. Reúne indicadores de reservas, turistas, ocupación y cupos; permite filtrar y priorizar salidas; muestra cómo creció la demanda; estima cuántos turistas podrían confirmarse; calcula el mínimo económico y orienta qué conviene evaluar según la viabilidad y el tiempo disponible. Todo se presenta en lenguaje claro y sin exponer datos personales. La aplicación web no toma decisiones automáticamente: aporta evidencia para que la persona responsable revise resultados clave y ajuste iniciativas. El prototipo fue implementado y probado técnicamente con datos ficticios, pero no ha sido validado empresarialmente.

