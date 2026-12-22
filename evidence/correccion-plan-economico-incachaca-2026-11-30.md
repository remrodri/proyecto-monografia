# Evidencia — plan económico de Incachaca Full Day

**Fecha de intervención:** 30 de noviembre de 2026  
**Salida:** Incachaca Full Day  
**Inicio:** 30 de noviembre de 2026  
**Identificador:** `6b00f6c7efe5a1307d80d956`

## Situación inicial

La salida tenía fecha, paquete y capacidad válidos, pero no contenía un plan económico. Por ello, la priorización analítica mostraba `Información económica incompleta`.

## Información incorporada

El plan se obtuvo mediante el generador económico determinista ya utilizado por la aplicación, considerando precio Bs 80, capacidad 20 y duración de un día.

| Concepto | Valor |
|---|---:|
| Transporte | Bs 350 |
| Guía | Bs 120 |
| Administración | Bs 60 |
| Alojamiento fijo | Bs 0 |
| Otros costos fijos | Bs 70 |
| Alimentación por turista | Bs 10 |
| Entradas por turista | Bs 10 |
| Alojamiento por turista | Bs 0 |
| Seguro por turista | Bs 10 |
| Otros variables por turista | Bs 0 |
| Precio por turista | Bs 80 |
| Inicio del seguimiento | 28 de octubre de 2026 |
| Fecha límite de decisión | 27 de noviembre de 2026 |

## Evaluación derivada

```text
Costos fijos = 350 + 120 + 60 + 0 + 70 = Bs 600
Costo variable por turista = 10 + 10 + 0 + 10 + 0 = Bs 30
Aporte por turista = 80 − 30 = Bs 50
Mínimo económico = techo(600 / 50) = 12 turistas
```

La capacidad de 20 turistas permite alcanzar el mínimo económico de 12, por lo que el plan es coherente.

## Verificación

La actualización encontró y modificó exactamente un registro. La lectura posterior confirmó que el bloque económico quedó almacenado en la salida indicada. No se modificaron otras salidas.

## Aclaración temporal

El listado se genera con la fecha actual, pero su clasificación económica utiliza la fecha de corte fija `13 de noviembre de 2026, 23:59:59.999 UTC`. Esta separación conserva la reproducibilidad del escenario. Por ello, las salidas posteriores al 13 de noviembre se tratan como prospectivas dentro de la demostración, aunque al consultar la aplicación el 30 de noviembre algunas fechas ya hayan transcurrido.
