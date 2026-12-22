# Anexo A Diagnóstico técnico de la situación actual

Este anexo reúne la evidencia técnica que respalda la caracterización del problema y el diagnóstico AS-IS. Su contenido permite distinguir las condiciones observadas de los cambios que pertenecen a la solución propuesta.

## Propósito

Respaldar la caracterización del problema mediante evidencia de la revisión funcional y técnica del sistema utilizado como caso de estudio.

## Alcance de la revisión

- Inspección de solo lectura del frontend, backend y base de datos.
- Revisión de reservas, paquetes, destinos, tipos de tour, turistas y rangos de fecha.
- Identificación de relaciones, reportes existentes y datos disponibles para analítica.
- Exclusión de una auditoría integral de autenticación, seguridad, rendimiento y deuda técnica general.

## Evidencia observada

**Tabla A1**  
*Evidencia técnica de la situación actual*

| Elemento | Situación actual AS-IS | Implicación analítica |
|---|---|---|
| Reservas | Relacionan turistas, paquete, rango de fechas, vendedor, pagos, estado y precio | Permiten derivar demanda e ingresos bajo reglas explícitas |
| Salidas | Se representan implícitamente mediante rangos de fecha | Deben formalizarse como unidad analítica |
| Capacidad | No existe un atributo de capacidad por salida | No puede calcularse ocupación sin ampliar el modelo |
| Fechas | Las fechas de salida se almacenan como texto | Deben normalizarse para ordenar, agrupar y modelar |
| Reportes | Las agregaciones principales se calculan en el frontend | Se requiere una capa analítica con fórmulas centralizadas |
| Predicción | No existe componente predictivo | Debe diseñarse el flujo de preparación, entrenamiento y consumo |
| Datos históricos | El conjunto actual es pequeño y simulado | Se requiere generación reproducible de un histórico coherente |

*Nota.* Elaboración propia a partir de la revisión técnica focalizada.

## Datos observados en la revisión

La base restaurada contenía 26 reservas, seis rangos de fecha, seis paquetes, seis destinos, ocho tipos de tour, 26 turistas, 32 pagos y siete usuarios. Estos registros permiten comprobar relaciones y diseñar escenarios, pero no constituyen una muestra suficiente para evaluar la generalización de un modelo predictivo.

## Limitaciones

- Los datos son simulados y no representan el comportamiento real de una empresa o mercado.
- La revisión técnica demuestra la estructura y las brechas del sistema, no impactos económicos u organizacionales.
- Las decisiones TO-BE se validarán mediante las estrategias definidas para el diseño.

## Trazabilidad

La evidencia detallada de la revisión se conserva en `evidence/technical-review.md`. Este anexo presenta únicamente la síntesis incorporable a la monografía.
