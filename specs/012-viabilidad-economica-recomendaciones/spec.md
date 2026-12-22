# SPEC 012 — Viabilidad económica y recomendaciones de planificación

## Estado

`IMPLEMENTADA Y PROBADA TÉCNICAMENTE` — 2026-11-24. T-1201 a T-1209 cerradas; datos ficticios y validación empresarial pendiente.

## Propósito

Complementar la demanda confirmada y estimada con un análisis sencillo de punto de equilibrio por salida turística. La aplicación deberá explicar cuántos turistas se necesitan para cubrir los costos planificados, cuánto falta para alcanzar ese mínimo y qué situación conviene evaluar, sin actuar como sistema contable ni tomar decisiones automáticamente.

## Modelo económico por salida

Cada salida conservará una instantánea propia de planificación, aunque el paquete proporcione valores sugeridos:

- costos fijos: transporte, guía, administración, hospedaje fijo y otros;
- precio de venta por turista;
- costos variables por turista: alimentación, entradas, hospedaje, seguro y otros;
- mínimo operativo opcional definido por la persona responsable;
- fecha límite de decisión;
- procedencia, versión y fecha de actualización del plan.

Los importes serán valores planificados, no registros contables reales.

## Fórmulas

```text
costos fijos totales = suma de costos fijos
costo variable por turista = suma de costos variables unitarios
margen de contribución por turista = precio por turista - costo variable por turista
cupo mínimo económico = techo(costos fijos totales / margen de contribución)
cupo mínimo final = máximo(cupo mínimo económico, mínimo operativo configurado)
resultado con N turistas = N × margen de contribución - costos fijos totales
```

El cálculo solo será válido cuando el precio sea mayor que el costo variable por turista y la capacidad sea positiva.

## Requisitos técnicos

- **RT-1201 — Instantánea económica:** almacenar el plan económico en cada salida sin depender de cambios posteriores del paquete.
- **RT-1202 — Costos desglosados:** admitir los componentes fijos y variables definidos, con importes no negativos y moneda BOB en este corte.
- **RT-1203 — Precio unitario:** registrar el precio planificado por turista como valor positivo.
- **RT-1204 — Punto de equilibrio:** calcular el margen de contribución y el cupo mínimo económico con redondeo hacia arriba.
- **RT-1205 — Mínimo operativo:** permitir un mínimo operativo opcional, entero y positivo; el mínimo final será el mayor entre el económico y el operativo.
- **RT-1206 — Capacidad:** advertir `capacity-insufficient` cuando el mínimo final supere la capacidad máxima; no truncar ni ocultar el resultado.
- **RT-1207 — Margen inviable:** advertir `non-positive-contribution` cuando el precio sea igual o menor al costo variable; no publicar un mínimo engañoso.
- **RT-1208 — Fecha de decisión:** registrar una fecha límite anterior al inicio de la salida; podrá sugerirse, pero siempre será confirmada o editada por una persona.
- **RT-1209 — Resultados actuales y estimados:** calcular el resultado económico con turistas confirmados y, cuando exista una predicción vigente, con turistas estimados.
- **RT-1210 — Recomendación gradual:** clasificar mínimo alcanzado, seguimiento, acción comercial, acción prioritaria y decisión requerida mediante reglas configurables y documentadas.
- **RT-1211 — Decisión humana:** no mantener, reprogramar, cancelar, cambiar precios ni lanzar promociones automáticamente.
- **RT-1212 — Compatibilidad:** evolucionar `Date_Ranges` de forma compatible; registros sin plan económico seguirán funcionando con estado `economic-data-missing`.
- **RT-1213 — Datos ficticios:** generar planes económicos ficticios, deterministas, coherentes e idempotentes para la demostración, preservando relaciones y evidencia analítica previa.
- **RT-1214 — Privacidad y seguridad:** no exponer datos personales, trazas ni detalles internos; validar importes y fechas en backend.
- **RT-1215 — Presentación comprensible:** explicar costos, contribución, punto de equilibrio, faltantes y resultado sin exigir conocimientos contables.
- **RT-1216 — Inicio del seguimiento:** registrar `planningStartedAt` y validar `planningStartedAt < decisionDeadline < startDate`; para datos existentes solo derivarlo de `createdAt` cuando sea válido y coherente.
- **RT-1217 — Clasificación independiente:** calcular por separado viabilidad económica y urgencia temporal para evitar recomendaciones contradictorias.

## Requisitos académicos

- **RA-1201:** justificar el punto de equilibrio como apoyo a la planificación, no como contabilidad completa ni garantía de rentabilidad.
- **RA-1202:** declarar que costos, precios, fechas y resultados de demostración son ficticios y no validados empresarialmente.
- **RA-1203:** diferenciar demanda confirmada, demanda estimada, viabilidad económica calculada y decisión humana.
- **RA-1204:** relacionar la recomendación con los KPI e iniciativas del modelo OKR sin convertir la aplicación en un gestor de OKR.

## Estados de presentación

- **Información económica incompleta:** faltan precio o costos requeridos.
- **Margen no viable:** el precio no supera el costo variable por turista.
- **Capacidad insuficiente:** el mínimo final supera la capacidad máxima.
- **Por debajo del punto de equilibrio:** los confirmados no alcanzan el mínimo final.
- **Viabilidad esperada:** los confirmados aún no alcanzan el mínimo, pero una estimación vigente sí lo alcanza.
- **Punto de equilibrio alcanzado:** los confirmados alcanzan o superan el mínimo final.
- **Decisión requerida:** se llegó a la fecha límite sin alcanzar el mínimo final.

Las reglas completas, campos obligatorios, límites temporales, precedencia y umbrales se congelan en `docs/economic-planning-rules.md`.

## Ejemplo de control

```text
transporte = 2000
guía = 500
administración = 300
costos fijos totales = 2800
precio por turista = 500
costo variable por turista = 150
margen de contribución = 350
cupo mínimo económico = techo(2800 / 350) = 8
```

Con 6 turistas, el resultado planificado es `6 × 350 - 2800 = -700`. Con una estimación de 9 turistas, el resultado estimado es `9 × 350 - 2800 = 350`.

## Exclusiones

- Contabilidad, facturación, impuestos o conciliación financiera completa.
- Sustituir el análisis de costos de una empresa real.
- Modificar automáticamente precios, reservas, pagos o estado de una salida.
- Presentar valores ficticios como costos reales o validación empresarial.
- Inferir el mínimo económico como porcentaje de la capacidad.

## Criterios de aceptación

1. Las fórmulas reproducen el ejemplo de control y redondean el mínimo hacia arriba.
2. Precio igual o menor al costo variable no produce un mínimo numérico engañoso.
3. Un mínimo superior a la capacidad se conserva y genera una advertencia clara.
4. Los registros sin plan económico continúan funcionando.
5. El resultado confirmado y el estimado están claramente diferenciados.
6. La fecha límite y los umbrales no se inventan silenciosamente y pueden configurarse.
7. Las recomendaciones explican situación, evidencia y acción a evaluar sin decisión automática.
8. Los datos ficticios son deterministas, coherentes e idempotentes.
9. Builds, pruebas específicas y regresión aprueban.
10. La auditoría final no deja hallazgos críticos ni importantes.

