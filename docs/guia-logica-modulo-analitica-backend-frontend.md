# Guía de la lógica implementada en el módulo de Analítica

## 1. Propósito del documento

Esta guía explica cómo funciona el módulo de Analítica de la aplicación web, desde la solicitud realizada en la interfaz hasta la respuesta producida por el backend. Su finalidad es servir como material de estudio y exposición para comprender la responsabilidad de cada capa, las reglas aplicadas y la forma en que la información apoya la planificación de salidas turísticas.

La aplicación web no gestiona el ciclo OKR ni toma decisiones por la operadora. El módulo aporta evidencia para revisar resultados clave, evaluar iniciativas y orientar una decisión humana. Los datos de demostración son ficticios y la comprobación realizada es técnica; no constituyen validación empresarial.

## 2. Idea central de la solución

La lógica se separó en dos responsabilidades principales:

- **Backend:** consulta MongoDB, valida los parámetros, aplica reglas, calcula indicadores, genera tendencias, produce estimaciones y evalúa la viabilidad económica.
- **Frontend:** solicita la información, conserva el estado de la consulta y presenta los resultados mediante filtros, indicadores, tablas, gráficos, explicaciones y ayudas accesibles.

Esta separación evita que el navegador descargue colecciones completas o replique fórmulas de negocio. El frontend muestra los resultados entregados por el backend y solo realiza transformaciones de presentación, como fechas, moneda, porcentajes y mensajes comprensibles.

```text
Persona usuaria
      ↓
Filtros y selección de una salida
      ↓
Frontend React y Material UI
      ↓ solicitud autenticada
API Express del módulo de Analítica
      ↓
Validación, servicios y reglas de dominio
      ↓
Agregaciones MongoDB y modelo predictivo
      ↓ respuesta: data + meta + warnings
Frontend presenta evidencia y orientación
      ↓
La persona responsable toma la decisión
```

## 3. Flujo completo de una consulta

### 3.1 Ingreso al módulo

La ruta de Analítica está disponible para los roles **administrador** y **operador de ventas**. El frontend restringe la navegación visible y el backend vuelve a comprobar autenticación y rol en cada endpoint. El rol de guía de turismo no tiene acceso a esta superficie.

Esta doble comprobación es importante: ocultar un botón en la interfaz mejora la experiencia, pero la autorización efectiva debe protegerse también en el servidor.

### 3.2 Carga inicial

Al abrir el módulo, el frontend solicita:

1. el resumen de indicadores del periodo;
2. la primera página de salidas;
3. el catálogo necesario para construir los filtros dependientes.

El navegador no recibe todas las reservas ni todos los turistas para calcular resultados. Recibe resúmenes y páginas acotadas generadas por el backend.

### 3.3 Aplicación de filtros

La jerarquía visible es:

```text
Periodo → Destino → Paquete turístico → Salida
```

La fecha final no puede ser anterior a la fecha inicial. Al cambiar una selección superior, se limpian las selecciones inferiores incompatibles. Por ejemplo, cambiar el destino elimina el paquete y la salida elegidos anteriormente.

El frontend convierte las fechas visibles en formato `dd/mm/aaaa` al formato esperado por la API. El backend vuelve a validar fechas, identificadores, límites, cursores y combinaciones permitidas antes de consultar la base de datos.

### 3.4 Selección de una salida

Cuando se abre el detalle, el frontend solicita de forma coordinada:

- información descriptiva de la salida;
- tendencia de reservas;
- estimación de turistas para el horizonte elegido;
- métricas de referencia del modelo;
- análisis económico y orientación temporal.

La interfaz reúne esas respuestas en una sola lectura administrativa, pero cada recurso conserva su estado de carga, error y advertencias.

## 4. Lógica del backend

### 4.1 Organización por capas

El backend sigue una separación de responsabilidades:

| Capa | Responsabilidad |
|---|---|
| Rutas | Declaran las direcciones HTTP y aplican autenticación y control de rol. |
| DTO y validación | Comprueban filtros, fechas, identificadores, horizontes, granularidad, límites y cursores. |
| Controlador | Recibe la solicitud validada, invoca el servicio correspondiente y construye la respuesta HTTP. |
| Servicio | Coordina reglas analíticas, normaliza resultados y produce advertencias. |
| Repositorio | Ejecuta agregaciones y consultas acotadas en MongoDB. |
| Dominio económico | Calcula punto de equilibrio, resultados y urgencia sin depender de la interfaz. |
| Componente predictivo | Construye datos temporales, aplica el modelo seleccionado y publica estimación y margen orientativo. |

### 4.2 Endpoints principales

| Endpoint | Función |
|---|---|
| `GET /api/v1/analytics` | Expone la base y metadatos generales del módulo. |
| `GET /api/v1/analytics/summary` | Devuelve los indicadores agregados del periodo filtrado. |
| `GET /api/v1/analytics/departures` | Devuelve salidas paginadas, filtradas y ordenadas. |
| `GET /api/v1/analytics/departures/:id` | Devuelve el detalle descriptivo de una salida. |
| `GET /api/v1/analytics/trends` | Construye la evolución diaria, semanal o mensual de reservas y turistas. |
| `GET /api/v1/analytics/predictions/metrics` | Expone métricas de referencia del componente predictivo. |
| `GET /api/v1/analytics/departures/:id/prediction` | Estima turistas finales para un horizonte de 30, 14 o 7 días. |
| `GET /api/v1/analytics/departures/:id/economics` | Combina demanda, predicción y plan económico para orientar la revisión. |

Todas las respuestas analíticas siguen un sobre común:

```json
{
  "data": {},
  "meta": {},
  "warnings": []
}
```

- `data` contiene el resultado solicitado.
- `meta` explica contrato, corte, procedencia u otros datos de interpretación.
- `warnings` comunica periodos incompletos, información insuficiente o limitaciones sin convertirlas necesariamente en errores HTTP.

### 4.3 Reglas de inclusión y agregación

La unidad principal es la **salida turística programada**, representada por un rango de fechas con paquete, capacidad, fechas normalizadas y plan económico opcional.

Las agregaciones aplican reglas comunes:

- excluyen reservas canceladas;
- aceptan el estado legado `paid` cuando corresponde;
- cuentan turistas mediante las relaciones de cada reserva;
- evitan duplicar pagos por identificador;
- calculan ocupación solo cuando existe capacidad válida;
- mantienen los resultados agregados sin exponer información personal.

Los cuatro indicadores principales son:

```text
turistas confirmados
reservas vigentes
ocupación confirmada
cupos disponibles
```

Los importes reservados, pagos, saldo y personas por reserva se presentan como información financiera secundaria.

### 4.4 Paginación y priorización

La lista de salidas usa paginación por cursor. El cursor representa el punto desde el que debe continuar la consulta y evita cargar toda la colección o depender de desplazamientos crecientes.

El usuario puede ordenar por fecha o por atención. El orden de atención clasifica las salidas mediante reglas reproducibles, entre ellas:

- información temporal o económica incompleta;
- decisión requerida;
- revisión prioritaria;
- acción comercial recomendada;
- turistas faltantes para el mínimo;
- mínimo alcanzado;
- capacidad completa;
- salida histórica.

Una salida histórica se interpreta de forma retrospectiva y no recibe una recomendación comercial vigente.

### 4.5 Tendencia de reservas

La tendencia utiliza la fecha de creación de cada reserva y un corte temporal controlado. El backend agrupa la actividad por día, semana o mes y calcula:

- turistas nuevos del intervalo;
- turistas acumulados;
- reservas acumuladas;
- ritmo promedio de turistas por día observado.

Los periodos parciales se conservan, pero se acompañan con una advertencia porque no son directamente comparables con intervalos completos.

### 4.6 Lógica predictiva

El componente predictivo trabaja con cortes de **30, 14 y 7 días antes de la salida**. Para cada salida y horizonte utiliza únicamente información disponible hasta la fecha de corte. Esta regla evita incorporar datos futuros en la estimación.

La salida predictiva distingue:

- turistas confirmados en la fecha de referencia;
- turistas finales estimados;
- ocupación estimada;
- margen orientativo inferior y superior;
- estado del modelo y advertencias.

El margen orientativo se construye con el error absoluto medio observado durante la evaluación técnica. No representa una probabilidad ni garantiza que el resultado final quede dentro del rango.

El backend puede responder estados como estimación disponible, historial insuficiente o modelo desactualizado. Cuando la predicción no está disponible, el análisis económico no inventa un resultado estimado.

### 4.7 Viabilidad económica

Cada salida puede conservar una instantánea económica con costos, precio, mínimo operativo y fechas de seguimiento. Las fórmulas implementadas son:

```text
costos fijos totales = suma de costos fijos
costo variable por turista = suma de costos variables unitarios
aporte de cada turista = precio por turista - costo variable por turista
mínimo económico = techo(costos fijos totales / aporte de cada turista)
mínimo final = máximo(mínimo económico, mínimo operativo)
resultado con N turistas = N × aporte de cada turista - costos fijos totales
```

El sistema diferencia los siguientes estados:

- información económica incompleta;
- aporte unitario no positivo;
- capacidad insuficiente para alcanzar el mínimo;
- demanda por debajo del punto de equilibrio;
- viabilidad esperada según una estimación disponible;
- punto de equilibrio alcanzado con turistas confirmados.

El resultado es una referencia simplificada de planificación. No reemplaza contabilidad, facturación, impuestos ni un análisis financiero empresarial completo.

### 4.8 Orientación temporal

La viabilidad económica y la urgencia temporal se calculan por separado. La urgencia compara el tiempo restante con el periodo comprendido entre el inicio del seguimiento y la fecha límite.

Los estados posibles son:

```text
seguimiento recomendado
acción comercial recomendada
acción prioritaria recomendada
decisión requerida
punto de equilibrio alcanzado
revisión de datos requerida
```

La respuesta incluye siempre `automaticDecision: false`. El backend puede sugerir acciones para evaluar, pero no cambia precios, lanza promociones, reprograma ni cancela una salida.

### 4.9 Privacidad y manejo de errores

Las respuestas analíticas utilizan datos agregados y no incluyen nombres de turistas, documentos, correos o teléfonos. Los errores visibles no exponen trazas ni nombres internos de colecciones.

La API diferencia:

- errores de autenticación;
- acceso no autorizado por rol;
- parámetros inválidos;
- recurso inexistente;
- estados analíticos válidos con advertencias.

## 5. Lógica del frontend

### 5.1 Cliente de servicios

El cliente del frontend utiliza una instancia autenticada de Axios y funciones tipadas para cada endpoint. Antes de enviar una solicitud elimina parámetros vacíos y conserva el formato del contrato.

Las solicitudes idénticas que estén en curso se deduplican. Si dos componentes piden simultáneamente el mismo recurso con los mismos parámetros, ambos reutilizan la misma promesa en vez de duplicar la consulta al backend.

### 5.2 Contexto analítico

El contexto de Analítica centraliza:

- resumen;
- catálogo de filtros;
- páginas de salidas;
- detalle seleccionado;
- tendencia;
- predicción y sus métricas;
- análisis económico;
- estados de carga y errores.

Cada operación controla la vigencia de su respuesta. Si una solicitud antigua termina después de una nueva consulta, no debe reemplazar el estado más reciente. Esta protección evita mostrar resultados obsoletos al cambiar rápidamente filtros, granularidad, horizonte o salida.

### 5.3 Pantalla principal

La pantalla principal presenta la información en este orden:

1. filtros de periodo, destino, paquete y salida;
2. cuatro indicadores principales;
3. información financiera secundaria plegable;
4. tabla paginada de salidas;
5. advertencias comprensibles.

La tabla puede priorizar las salidas que necesitan atención. Cada estado combina texto y color, por lo que su significado no depende únicamente del color.

### 5.4 Detalle de una salida

El detalle sigue una jerarquía de lectura administrativa:

1. **Resumen para decidir:** situación, confirmados, mínimo, faltantes, resultado, fecha relevante y acción para evaluar.
2. **Métricas principales:** capacidad, confirmados, cupos y ocupación.
3. **Demanda y estimación:** tendencia de reservas, tabla exacta, horizonte predictivo y margen orientativo.
4. **Costos y punto de equilibrio:** costos, aporte unitario, mínimos, faltantes y resultados.
5. **Advertencias:** periodos parciales, limitaciones del modelo u otras condiciones relevantes.

Las secciones de demanda y costos se muestran de forma progresiva para reducir la extensión inicial sin eliminar evidencia.

### 5.5 Gráfico y tabla de tendencia

El gráfico representa turistas acumulados y permite elegir agrupación diaria, semanal o mensual. La misma información se conserva en una tabla con valores exactos para facilitar lectura, comprobación y accesibilidad.

Cada punto del gráfico contiene una descripción textual con fecha y cantidad. La interfaz también muestra el ritmo promedio, las reservas acumuladas y los días observados.

### 5.6 Presentación de la estimación

La persona puede seleccionar un horizonte de 30, 14 o 7 días. La interfaz muestra confirmados en el corte, total estimado, ocupación esperada y margen orientativo.

La información técnica del método, versión y error histórico queda disponible como detalle secundario. Los estados no disponibles explican la causa y, cuando corresponde, una acción para revisar.

### 5.7 Presentación económica y recomendación

El frontend no reproduce las fórmulas económicas. Presenta los valores calculados por el backend mediante lenguaje cotidiano:

- costos fijos planificados;
- costo variable por turista;
- aporte de cada turista para cubrir costos fijos;
- mínimo económico, operativo y final;
- turistas confirmados y faltantes;
- resultado confirmado y estimado;
- orientación y acción para evaluar.

Los resultados muestran signo y texto explicativo. La aclaración sobre decisión humana se conserva una sola vez para evitar repeticiones.

### 5.8 Estados de experiencia

Cada recurso puede encontrarse en carga, disponible, vacío, insuficiente o error. La interfaz:

- muestra progreso durante la consulta;
- evita presentar datos de otra salida;
- ofrece reintento cuando falla una solicitud;
- traduce códigos técnicos a mensajes comprensibles;
- deduplica advertencias repetidas;
- conserva ayudas operables con mouse, teclado y toque.

## 6. Ejemplo integrado

Supóngase una salida con capacidad para 16 turistas, 10 confirmados y un plan con:

```text
costos fijos = Bs 880
precio por turista = Bs 170
costo variable por turista = Bs 60
aporte por turista = Bs 110
mínimo económico = techo(880 / 110) = 8 turistas
```

El backend determina:

```text
ocupación confirmada = 10 / 16 × 100 = 62,5 %
cupos disponibles = 16 - 10 = 6
resultado confirmado = 10 × 110 - 880 = + Bs 220
faltantes para el mínimo = 0
estado = punto de equilibrio alcanzado
```

El frontend presenta primero que el mínimo fue alcanzado, muestra la evidencia resumida y deja el desglose de demanda y costos en secciones consultables. La persona responsable decide si continúa el seguimiento o evalúa otra acción.

## 7. Relación con OKR

El módulo se utiliza principalmente durante los check-ins del ciclo OKR:

```text
Objetivo y KR definidos
        ↓
Iniciativas en ejecución
        ↓
El módulo aporta indicadores y estimaciones
        ↓
Se revisa el avance del KR
        ↓
Se mantiene, corrige o sustituye una iniciativa
```

Los indicadores no se convierten automáticamente en KR. La organización define sus resultados clave, metas y responsables. El módulo aporta la evidencia necesaria para realizar el seguimiento.

## 8. Decisiones de diseño relevantes

- Los cálculos viven en el backend y el frontend se concentra en presentación.
- Las colecciones completas no se envían al navegador.
- Las listas utilizan paginación y límites.
- La predicción respeta el tiempo disponible en cada corte.
- La viabilidad y la urgencia son dimensiones independientes.
- Las salidas históricas no reciben recomendaciones actuales.
- Las advertencias informan limitaciones sin ocultar resultados útiles.
- La interfaz utiliza lenguaje comprensible y revelado progresivo.
- La decisión final siempre corresponde a una persona responsable.

## 9. Límites que deben declararse

- Los datos utilizados para la demostración son ficticios.
- Las pruebas confirman comportamiento técnico, no impacto empresarial.
- La estimación predictiva es orientativa y no garantiza demanda futura.
- El margen predictivo no representa probabilidad.
- El cálculo económico es una referencia de planificación, no contabilidad completa.
- Los umbrales de urgencia son configurables y requieren validación en un contexto empresarial real.
- El módulo informa y orienta, pero no ejecuta decisiones automáticamente.

## 10. Guion breve para explicarlo

> El módulo separa claramente las responsabilidades. El backend consulta la base de datos, valida filtros y calcula indicadores, tendencias, estimaciones y viabilidad económica. El frontend no repite esas fórmulas: solicita resultados tipados y los presenta en una secuencia comprensible. Primero muestra cómo está la salida, después la evidencia de demanda y finalmente los costos y el punto de equilibrio. La analítica se usa como evidencia durante los check-ins de OKR. La aplicación puede recomendar qué conviene revisar, pero la decisión continúa en manos de la persona responsable.

## 11. Preguntas frecuentes

### ¿El frontend calcula los KPI?

No. Los KPI y las reglas de negocio se calculan en el backend. El frontend únicamente aplica formato y presentación.

### ¿La estimación decide si se realiza la salida?

No. La estimación es una referencia que se analiza junto con confirmados, capacidad, costos y contexto operativo.

### ¿Por qué existen varios endpoints?

Porque resumen, listado, detalle, tendencia, predicción y economía tienen ritmos y parámetros diferentes. Separarlos permite solicitar solo la información necesaria.

### ¿Por qué se usa un cursor en la lista?

Para traer páginas acotadas y evitar enviar toda la colección al navegador.

### ¿Qué sucede si no existe un plan económico?

La salida sigue siendo consultable. El backend devuelve un estado de información económica incompleta y la interfaz explica qué datos faltan.

### ¿Qué significa que una predicción está desactualizada?

Significa que el artefacto predictivo no corresponde al corte esperado. La interfaz no debe tratarla como una estimación vigente.

### ¿La aplicación administra OKR?

No. OKR organiza el modelo de planificación. La aplicación web aporta evidencia analítica para revisar los KR y ajustar iniciativas.

## 12. Síntesis para recordar

```text
Backend = valida, consulta, agrega, calcula y protege reglas
Frontend = solicita, coordina, explica y presenta
Analítica = evidencia para revisar los KR
Persona responsable = interpreta y decide
```
