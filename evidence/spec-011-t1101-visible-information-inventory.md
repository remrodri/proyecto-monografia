# Inventario de información visible — SPEC 011 / T-1101

## Estado y alcance

Inventario de solo lectura realizado el 2026-11-23 sobre el módulo de Analítica del frontend y sobre las advertencias que el backend entrega a esa interfaz. No se modificó la aplicación.

Archivos principales revisados:

- `tourOperatorReactMui/src/pages/AnalyticsPage.tsx`.
- `tourOperatorReactMui/src/features/analytics/components/AnalyticsFoundation.tsx`.
- `tourOperatorReactMui/src/features/analytics/components/AnalyticsDepartureDetail.tsx`.
- `tourOperatorReactMui/src/features/analytics/context/AnalyticsContext.tsx`.
- `tourOperatorReactMui/src/features/analytics/types/AnalyticsTypes.ts`.
- `tourOperatorExpress/src/modules/analytics/service/AnalyticsService.ts`.
- `tourOperatorExpress/src/modules/analytics/prediction/PredictiveAnalyticsService.ts`.

## Criterio de clasificación

Cada elemento se clasifica como:

- **Conservar:** ya resulta comprensible o requiere cambios mínimos.
- **Aclarar:** la idea es válida, pero presupone conocimientos previos.
- **Traducir:** contiene códigos, fórmulas o vocabulario técnico que no debe llegar directamente al usuario.
- **Completar:** falta contexto, limitación o acción sugerida.
- **Verificar visualmente:** su comportamiento depende del tamaño de pantalla, teclado, toque o posición.

## 1. Acceso, carga y cabecera

| Elemento actual | Clasificación | Observación para SPEC 011 |
|---|---|---|
| “Validando acceso...” | Aclarar | Puede expresarse como “Estamos comprobando si puedes consultar Analítica”. |
| Aviso de permisos para administradores y operadores | Conservar | Es directo; conviene evitar que revele detalles innecesarios sobre roles a usuarios no autorizados. |
| “Cargando módulo de analítica...” | Aclarar | Sustituir por una frase orientada a la persona: “Estamos preparando la información”. |
| “No se pudo cargar Analítica” y error recibido | Traducir | El título sirve, pero el detalle no debe mostrar respuestas técnicas del servidor. |
| “Planificación analítica” | Conservar | Requiere una introducción breve sobre qué puede conocerse y qué no decide el módulo. |
| “Resumen descriptivo para apoyar decisiones...” | Completar | Añadir que utiliza reservas y salidas del periodo seleccionado. |
| “Actualizado [fecha y hora]” | Aclarar | Precisar que corresponde a la generación de la consulta, no necesariamente a la última actualización de cada registro. |

## 2. Filtros

| Elemento actual | Clasificación | Observación para SPEC 011 |
|---|---|---|
| “Filtros por fecha de salida” | Conservar | Debe explicar que los indicadores y la tabla cambian al aplicar filtros. |
| “Desde” / “Hasta” | Aclarar | Preferible “Salida desde” y “Salida hasta” para evitar confundir con fecha de reserva. |
| Paquete, destino y salida | Conservar | Añadir ayudas breves si la salida se identifica únicamente por fecha y paquete. |
| “Todos” / “Todas” | Conservar | Mantener concordancia y dejar claro que incluye todas las opciones disponibles. |
| Fechas activas en formato `YYYY-MM-DD` | Aclarar | Mostrar el formato legible utilizado en el resto de la interfaz. |
| “Sin filtros aplicados” | Conservar | Puede explicar que se están considerando todas las salidas disponibles. |
| “Limpiar” / “Aplicar filtros” | Conservar | Verificar estados deshabilitados y respuesta durante la carga. |
| Error por una sola fecha o rango invertido | Conservar | Los mensajes ya indican cómo corregir el problema. |
| Identificador como alternativa cuando falta nombre | Traducir | No exponer el identificador técnico como nombre de paquete, destino o salida. Mostrar “Nombre no disponible”. |

Decisión posterior aprobada: la construcción deberá reordenar los controles como periodo → destino → paquete → salida. Paquete y salida serán dependientes; cambiar una selección superior limpiará valores inferiores incompatibles. El catálogo actual incluye en cada salida referencias de paquete y destino, por lo que la relación puede derivarse dentro de la capa analítica sin descargar colecciones transaccionales completas. Esta decisión pertenece al estado TO-BE y no altera el diagnóstico anterior de la interfaz vigente.

## 3. Indicadores generales

| Indicador actual | Ayuda actual | Clasificación y necesidad |
|---|---|---|
| Turistas vigentes | “Suma de turistas en reservas no canceladas.” | Aclarar “cantidad de personas con una reserva vigente en las salidas seleccionadas”. |
| Reservas vigentes | “Cantidad de reservas incluidas; se excluyen las canceladas.” | Aclarar que una reserva puede incluir varias personas. |
| Tamaño medio de grupo | “Turistas vigentes divididos entre reservas vigentes.” | Traducir la fórmula a interpretación: promedio de personas incluidas en cada reserva. |
| Ocupación confirmada | Fórmula `turistas / cupos × 100` | Traducir. Explicar cuántos cupos ya están ocupados por reservas vigentes y qué significa 100 % o más. |
| Ingreso reservado | Suma del precio; no es utilidad | Aclarar que es el importe comprometido por reservas y no el efectivo cobrado. |
| Pagos registrados | Suma de pagos válidos | Aclarar que representa el dinero registrado como pagado para esas reservas. |
| Saldo pendiente | “Ingreso reservado menos pagos registrados...” | Traducir y explicar el caso de pagos mayores al ingreso. |
| Cupos disponibles | “Capacidad válida menos turistas vigentes, con mínimo cero.” | Traducir a “personas adicionales que todavía pueden reservar”; explicar por qué puede no calcularse. |

Observaciones transversales:

- El icono tiene `aria-label="Fórmula de ..."`, aunque la SPEC requiere explicaciones, no necesariamente fórmulas.
- La ayuda depende de un `Tooltip`; debe verificarse su apertura con teclado y toque, y su contención dentro de la pantalla.
- Los estados de advertencia se distinguen principalmente por color de fondo; deben acompañarse con texto.
- “No calculable” debe explicar qué dato falta y qué acción permite resolverlo.

## 4. Resumen y tabla de salidas

| Elemento actual | Clasificación | Observación para SPEC 011 |
|---|---|---|
| “Indicadores del periodo” | Conservar | Mostrar de forma visible el periodo y los filtros considerados. |
| “Sin resultados para los filtros” | Conservar | Ya ofrece la acción de ajustar o limpiar; retirar “No se inventaron valores”, que es una justificación técnica innecesaria en la aplicación. |
| “Primeras N salidas agregadas; los indicadores se calculan en el backend.” | Traducir | “backend” no aporta al usuario. Debe aclararse si la lista está limitada y si los indicadores abarcan todas las salidas filtradas. |
| Fecha, paquete/destino, turistas, capacidad, ocupación | Aclarar | Incorporar ayuda en encabezados o una introducción a la tabla. |
| Estado “Capacidad válida” | Aclarar | No es una conclusión útil por sí sola; explicar que la capacidad permite calcular ocupación y cupos. |
| Estado “Capacidad inválida” | Traducir | “Falta registrar una capacidad mayor que cero”. |
| Estado “Sobrecapacidad” | Aclarar | Explicar que hay más turistas confirmados que cupos registrados y que requiere revisión. |
| “Ver detalle” | Conservar | Aclarar visualmente cuál salida está abierta. |
| “Sin paquete”, “Sin destino” y fecha no disponible | Completar | Añadir orientación sobre el dato faltante y evitar que parezca un resultado normal. |

## 5. Detalle de una salida

| Elemento actual | Clasificación | Observación para SPEC 011 |
|---|---|---|
| “Volver a salidas” | Conservar | Acción clara. |
| Capacidad | Aclarar | Explicar que es el máximo de cupos registrado para esa salida. |
| Confirmados actuales | Aclarar | Especificar que son turistas con reservas vigentes, no reservas. |
| Cupos confirmados disponibles | Traducir | Nombre innecesariamente complejo; usar “Cupos disponibles”. |
| Ocupación confirmada | Aclarar | Explicar el porcentaje con un ejemplo cotidiano. |
| “No válida” / “No calculable” | Completar | Debe indicar la causa y la acción requerida. |

## 6. Tendencia y curva observada

| Elemento actual | Clasificación | Observación para SPEC 011 |
|---|---|---|
| “Curva observada” | Aclarar | Preferible “Cómo crecieron las reservas” o título equivalente, conservando precisión. |
| “Turistas acumulados según fecha de creación de la reserva” | Aclarar | Explicar que muestra cómo aumentó la cantidad confirmada a medida que se acercaba la salida. |
| Día / Semana / Mes | Conservar | Añadir “Agrupar por” para explicar la función. |
| `aria-label="Granularidad de tendencia"` | Traducir | “Agrupación de la gráfica” es más comprensible. |
| Curva acumulada | Completar | Necesita ejes o leyenda visibles y no solo descripción accesible. |
| Tabla de intervalos, turistas nuevos, acumulados y reservas acumuladas | Aclarar | Explicar diferencia entre nuevos y acumulados. |
| Ritmo: turistas/día | Aclarar | Explicar que es el promedio de turistas incorporados por día observado y que no es una predicción. |
| Reservas y días observados | Conservar | Vincularlos al periodo de la curva. |
| Sin actividad observada | Completar | Ofrecer causa posible y acción: revisar periodo o confirmar que no existen reservas vigentes. |

## 7. Predicción

| Elemento actual | Clasificación | Observación para SPEC 011 |
|---|---|---|
| “Predicción de demanda final” | Aclarar | Explicar que estima cuántos turistas podría tener la salida al comenzar. |
| “Estimación técnica; la decisión final corresponde al usuario.” | Conservar | Debe complementarse con la información usada y sus limitaciones. |
| Tooltip “banda ±MAE...” | Traducir | Sustituir por “margen orientativo basado en errores anteriores”; el detalle metodológico puede ir en “Más información”. |
| `aria-label="Horizonte predictivo"` | Traducir | “Cuántos días antes de la salida se realiza la estimación”. |
| 30 / 14 / 7 días | Completar | Explicar que el corte representa la información disponible exactamente esos días antes de salir. |
| Confirmados al corte | Aclarar | “Turistas que ya estaban confirmados en esa fecha”. |
| Esperados finales | Aclarar | “Cantidad total estimada al momento de iniciar la salida”; no es garantía. |
| Rango de referencia | Completar | Explicar cómo interpretarlo y que no representa una probabilidad. |
| Ocupación esperada | Aclarar | Identificarla como estimación y explicar valores superiores a 100 %. |
| Corte | Traducir | Usar “Fecha de referencia de la estimación”. |
| Predictor | Traducir/ocultar | El nombre interno no ayuda a la decisión. Llevarlo a información metodológica secundaria con una denominación legible. |
| Modelo y versión | Traducir/ocultar | Mantener para trazabilidad técnica en información avanzada, no en la lectura principal. |
| “MAE de prueba” | Traducir | Mostrar “Error medio observado en evaluaciones anteriores”, con explicación y unidad. |

## 8. Estados predictivos

| Estado actual | Clasificación | Texto o acción que falta |
|---|---|---|
| Predicción no disponible | Completar | Indicar qué información falta, cuando el contrato permita conocerla, y qué revisar. |
| Historia insuficiente | Traducir | Usar “Aún no hay suficiente información anterior”; explicar que se conserva la demanda confirmada. |
| Capacidad inválida | Traducir | “Registra una capacidad mayor que cero para calcular ocupación y estimación”. |
| Modelo vencido | Traducir | “La estimación necesita actualizarse”; no mostrar resultados como actuales. |
| Confirmados al corte | Aclarar | Cambiar “corte” por “fecha de referencia”. |

## 9. Advertencias recibidas del backend

Actualmente la interfaz concatena y muestra las advertencias como texto. Se requiere un catálogo centralizado que interprete el código y los parámetros.

| Código o mensaje actual | Traducción necesaria |
|---|---|
| `NO_DATA` | Sin información para la consulta; distinguir filtros sin coincidencias de datos insuficientes para predecir. |
| `NO_ACTIVITY` | No se registraron reservas dentro del periodo observado. |
| `INSUFFICIENT_HISTORY` | Aún no hay suficiente información para describir una tendencia o generar una estimación. |
| `PARTIAL_WINDOW` | La observación todavía está abierta y puede cambiar antes de la salida. |
| `PARTIAL_BUCKET` | El primer o último periodo contiene menos días que los demás; compararlo con cautela. |
| `INVALID_BOOKING_DATE` | Algunas reservas no pudieron incorporarse a la gráfica porque les falta una fecha válida. |
| `EVENTS_AFTER_AS_OF` | Existen registros posteriores a la fecha considerada y no forman parte del análisis mostrado. |
| `DEFAULT_WINDOW_TRUNCATED` | La gráfica muestra solo el periodo máximo permitido; explicar cuántos días abarca. |
| `INVALID_CAPACITY` | Falta una capacidad positiva; indicar la acción para corregirla. |
| `OVERCAPACITY` | Los turistas confirmados superan los cupos registrados; requiere revisar capacidad o reservas. |
| `OVERPAID` | Los pagos registrados superan el importe reservado; revisar importes o registros de pago. |
| `STALE_MODEL` | La estimación necesita actualizarse y no debe usarse como resultado vigente. |
| `EXPECTED_OVERCAPACITY` | La cantidad estimada supera la capacidad; el valor se conserva para apoyar la planificación. |
| Banda `±MAE` | Margen orientativo basado en errores anteriores, no intervalo probabilístico. |

Las advertencias sobre la procedencia ficticia se filtran en la interfaz conforme a SPEC 010, pero permanecen en contratos y documentación académica.

## 10. Errores y mensajes técnicos

- Los errores de `AnalyticsContext` pueden incluir mensajes procedentes del servidor. Deben normalizarse antes de mostrarse.
- Los textos “Identificador inválido”, `from`, `to`, `asOf` y “puntos diarios” pertenecen al contrato técnico y no deben mostrarse literalmente.
- No deben aparecer rutas, trazas, colecciones, identificadores internos ni detalles de autenticación.
- Cada error recuperable debe ofrecer una acción concreta: reintentar, ajustar fechas, limpiar filtros o completar el dato faltante.

## 11. Recomendaciones y cupo mínimo

La interfaz actual solo muestra una orientación general: comparar demanda confirmada, ritmo y estimación antes de ajustar promoción, cupos o recursos. No existe una recomendación específica por proximidad ni cupo mínimo.

La búsqueda en frontend y backend no encontró actualmente:

- campo de cupo mínimo;
- fecha límite interna para decidir;
- umbrales documentados de proximidad;
- reglas para clasificar seguimiento, acción comercial o decisión requerida.

Por tanto, T-1106 depende de definir y almacenar esos datos o reglas. SPEC 011 prohíbe inferir el cupo mínimo desde la capacidad máxima o inventar días fijos. Mientras la dependencia no se resuelva, puede mejorarse la orientación general, pero no activarse la recomendación específica aprobada.

## 12. Accesibilidad y verificación visual pendiente

Hallazgos verificables en código:

- existen descripciones accesibles para la curva y una tabla con valores exactos;
- los iconos informativos tienen nombre accesible;
- varios controles usan términos técnicos en sus nombres accesibles;
- los `Tooltip` no tienen una alternativa persistente visible;
- el gráfico fija un ancho mínimo y habilita desplazamiento horizontal;
- los colores de estado necesitan apoyo textual más explicativo.

La comprobación mediante navegador integrado no pudo ejecutarse porque la herramienta no logró iniciar su entorno local. No se declara verificación visual, de teclado ni de toque. Esta limitación no impide cerrar el inventario documental, pero debe resolverse en T-1107 antes de cerrar SPEC 011.

## 13. Resultado del inventario

Se identificaron once superficies de comunicación que requieren intervención:

1. acceso y carga;
2. introducción y actualización;
3. filtros;
4. ocho indicadores generales;
5. tabla y estados de capacidad;
6. detalle de salida;
7. curva y ritmo;
8. predicción y sus métricas;
9. estados predictivos;
10. advertencias y errores procedentes del backend;
11. orientación y recomendaciones.

El mayor riesgo no es el cálculo, sino la exposición directa de fórmulas, códigos y vocabulario metodológico sin una capa de presentación común. El siguiente paso es T-1103: implementar el diccionario centralizado y los formatos; T-1106 permanecerá condicionado a la definición del cupo mínimo, la fecha límite y los umbrales.

