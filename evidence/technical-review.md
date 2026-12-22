# Revisión técnica focalizada

## Estado y alcance

- Fecha: 2026-11-09.
- Modalidad: inspección de solo lectura.
- Componentes: backend, frontend y MongoDB restaurado en Docker.
- Exclusiones: autenticación, refactorización general, seguridad completa, diseño visual general y defectos ajenos al módulo analítico.

## Conclusión ejecutiva

La aplicación actual es una base viable para integrar el módulo analítico. Los identificadores de reserva conectan turistas, salida, paquete, vendedor y pagos, mientras que el paquete conecta tipo de tour y destino. No se detectó una razón técnica para detener la especificación del módulo.

Antes de calcular ocupación o construir un modelo predictivo defendible se requieren dos acciones imprescindibles:

1. Incorporar la capacidad planificada de cada salida turística o definir formalmente dónde se almacenará.
2. Preparar datos ficticios históricos, suficientes y temporalmente coherentes para análisis y entrenamiento.

## Modelo funcional observado

### Reserva

La colección `Bookings` registra:

- Turistas incluidos.
- Paquete turístico.
- rango de fechas o salida.
- vendedor.
- pagos.
- precio total.
- estado.
- asistencia.
- fecha de creación y actualización.

### Salida turística

No existe una entidad denominada `TourDeparture`. Actualmente la salida está representada por `Date_Ranges`, con:

- conjunto de fechas almacenadas como texto;
- estado de la salida;
- guías asignados;
- paquete turístico asociado.

Esta representación puede reutilizarse, pero debe formalizarse en la monografía y ampliarse para la planificación.

### Paquete y clasificación

`Tour_Packages` relaciona la salida con:

- tipo de tour;
- destino turístico;
- duración;
- precio;
- itinerario;
- estado y eliminación lógica.

## Estado cuantitativo de los datos

| Colección | Registros observados |
|---|---:|
| Reservas | 26 |
| Rangos de fechas/salidas | 6 |
| Paquetes | 6 |
| Destinos | 6 |
| Tipos de tour | 8 |
| Turistas | 26 |
| Pagos | 32 |
| Usuarios | 7 |

Las reservas observadas abarcan aproximadamente del 11 de noviembre de 2025 al 10 de febrero de 2026. Existen cinco salidas con reservas y una sin reservas. El volumen sirve para probar relaciones y pantallas, pero no para evaluar con seriedad la generalización de un modelo predictivo.

## Integridad observada

En la comprobación agregada:

- Ninguna reserva carecía de paquete, salida o fecha de creación.
- Ningún rango de fechas carecía de paquete o fechas.
- Ningún paquete carecía de rangos de fecha.
- Se observaron 25 reservas pendientes y una cancelada.
- Se observaron cuatro salidas pendientes y dos completadas.

Esto confirma integridad referencial básica en el conjunto actual, pero no demuestra calidad histórica ni validez estadística.

## Frontend y reportes actuales

El frontend ya contiene una ruta y un módulo de `reportes`. Sus indicadores se calculan en el navegador a partir de colecciones completas cargadas por contextos React. Actualmente obtiene, entre otros:

- cantidad de reservas;
- reservas mensuales;
- reservas por destino;
- paquetes por vendedor;
- tendencia acumulada de reservas;
- asignaciones de guías por destino.

Estos reportes son útiles como antecedente visual, pero no constituyen todavía el módulo de planificación definido para la monografía. No existe una API analítica especializada en el backend; las agregaciones actuales se hacen principalmente en el frontend.

## Hallazgos clasificados

### Bloqueantes antes de implementar las métricas que dependen de ellos

#### B-01 — Falta capacidad por salida

No se observó un campo de cupo o capacidad en `Date_Ranges`, `Tour_Packages` o `Bookings`. Sin capacidad no puede calcularse ocupación, disponibilidad, sobreventa ni aprovechamiento operativo.

**Tratamiento:** definir en la spec de datos la capacidad por salida y agregarla mediante un cambio versionado.

#### B-02 — Datos insuficientes para predicción

Veintiséis reservas distribuidas en pocos meses y cinco salidas con demanda observada no permiten entrenar ni validar un modelo predictivo defendible.

**Tratamiento:** diseñar y generar un conjunto ficticio histórico reproducible, conservando reglas de negocio y marcándolo expresamente como simulado.

### Interferencias que deben resolverse durante el módulo

#### I-01 — Fechas de salida almacenadas como cadenas

Los rangos usan valores como `DD-MM-YYYY` en un arreglo de texto. Esto dificulta ordenar, filtrar y agrupar temporalmente y aumenta el riesgo de interpretaciones inconsistentes.

**Tratamiento:** normalizar la capa analítica a fechas ISO o valores `Date`, con migración o transformación explícita.

#### I-02 — Ausencia de una API analítica

El backend expone operaciones transaccionales y el frontend descarga colecciones para calcular los reportes. Este enfoque no es adecuado para indicadores más complejos, conjuntos grandes o predicciones.

**Tratamiento:** diseñar endpoints analíticos separados y mantener el frontend como consumidor de resultados agregados.

#### I-03 — Diferencia en estados de reserva

El backend admite `pending`, `confirmed`, `cancelled` y `completed`; el tipo del frontend declara `pending`, `paid`, `cancelled` y `completed`.

**Tratamiento:** unificar el vocabulario antes de aplicar filtros de indicadores. No requiere refactorizar autenticación.

#### I-04 — Métricas actuales sin reglas analíticas explícitas

Los reportes actuales cuentan reservas sin documentar de forma uniforme si deben excluirse cancelaciones, distinguir viajeros de reservas o usar fecha de reserva frente a fecha de salida.

**Tratamiento:** cada indicador nuevo debe definir fórmula, unidad, dimensión temporal, filtros, estados incluidos y decisión que apoya.

#### I-05 — Concepto de salida implícito

`Date_Ranges` cumple el papel de salida, pero su nombre y estructura no expresan capacidad, fecha de cierre, demanda acumulada ni otras variables de planificación.

**Tratamiento:** decidir en la spec de datos si se amplía esta entidad o se introduce una entidad explícita de salida turística.

### Deuda técnica no bloqueante

- Nombres e interfaces con inconsistencias menores de estilo.
- Código comentado y adaptadores defensivos para `id`/`_id`.
- Reportes calculados en contextos React con acoplamiento a múltiples contextos.
- Tipos parcialmente opcionales y uso de `any` en varios puntos.
- Cobertura de pruebas concentrada en funcionalidades existentes, sin pruebas analíticas.

Estos elementos no deben corregirse antes de especificar el módulo, salvo que una tarea concreta dependa de ellos.

## Datos existentes que pueden reutilizarse

- Demanda observada: cantidad de turistas por reserva y salida.
- Ingresos registrados o estimados: `totalPrice` y pagos.
- Anticipación: fecha de creación de reserva frente a fecha de salida, después de normalizar fechas.
- Producto: paquete, destino, tipo, duración y precio.
- Temporalidad: fecha de reserva y fechas de salida.
- Operación: estado de salida, guías y asistencia.
- Comercial: vendedor y pagos.
- Cliente: nacionalidad y edad derivable, aplicando minimización y agregación para proteger datos personales.

## Datos nuevos o reglas que deben diseñarse

- Capacidad de la salida.
- Estado comercial de la salida y reglas de inclusión.
- Fecha y hora normalizadas de inicio y fin.
- Temporada, feriados o eventos relevantes si forman parte del modelo.
- Costos operativos, solo si se pretende analizar margen o rentabilidad.
- Regla para reservas canceladas, pendientes y confirmadas.
- Momento de corte para medir demanda acumulada antes de la salida.
- Variable objetivo y horizonte de predicción.

## Arquitectura preliminar recomendada

- Mantener los módulos transaccionales existentes.
- Crear un módulo analítico independiente en el backend.
- Exponer endpoints descriptivos y predictivos versionados.
- Centralizar fórmulas y filtros en backend para evitar métricas divergentes.
- Incorporar una vista o módulo de planificación en frontend, reutilizando navegación y componentes visuales cuando sea conveniente.
- Mantener el modelo predictivo desacoplado mediante un servicio o adaptador cuya tecnología se decidirá en su spec.

## Decisión de avance

**Aprobado para continuar a la definición del problema y del módulo.**

No es necesario corregir ahora toda la aplicación. Los cambios B-01, B-02 e I-01 a I-05 deberán convertirse en requisitos y tareas de las specs de datos, analítica descriptiva, analítica predictiva e integración.
