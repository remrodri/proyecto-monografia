# Auditoría inicial — T-1103

## Alcance

Revisión de solo lectura del diccionario centralizado de presentación, sus formatos y sus pruebas contra RT-1102, RT-1104, RT-1105, RT-1110 y RT-1111.

## Evidencia revisada

- Catálogo de ocho indicadores.
- Traducción de estados predictivos y nombres de predictores.
- Traducción de códigos de advertencia y fallback seguro.
- Formatos compartidos de número, moneda, fecha y porcentaje.
- Siete pruebas específicas iniciales, build aprobado y regresión de 50/50 pruebas.

## Hallazgo

### IMPORTANTE — La advertencia MAE sin código perdía su significado

El backend entrega “La banda usa ±MAE...” sin un prefijo técnico. `presentAnalyticsWarning` enviaba ese mensaje al fallback genérico, aunque SPEC 011 exige explicar expresamente que es un margen orientativo y no una probabilidad.

**Corrección requerida:** reconocer el mensaje sin prefijo, devolver `predictionRangeHelp` y cubrir el caso con una prueba.

## Dictamen

`AUDITADO CON UN HALLAZGO IMPORTANTE`. Debe corregirse antes de la auditoría final.

