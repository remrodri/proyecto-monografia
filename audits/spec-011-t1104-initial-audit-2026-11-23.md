# Auditoría inicial — T-1104

## Alcance

Revisión de solo lectura de la pantalla descriptiva principal, indicadores, filtros dependientes, tabla, ayudas, estados y pruebas de T-1104.

## Resultado previo

- Los ocho indicadores consumen las explicaciones centralizadas.
- Las fórmulas visibles se reemplazaron por interpretaciones cotidianas.
- Las ayudas informativas admiten foco y toque prolongado.
- La jerarquía periodo → destino → paquete → salida limita opciones y limpia selecciones inferiores.
- Los identificadores internos ya no se usan como etiquetas alternativas.
- Advertencias y errores se presentan sin códigos o detalles técnicos.
- La prueba específica reproduce dos destinos y confirma que Incachaca solo ofrece su paquete y su salida.
- Regresión 52/52 y build aprobados.

## Hallazgo

### IMPORTANTE — Actualización de estado dentro de un efecto

La primera implementación limpiaba selecciones incompatibles mediante `setDraftFilters` ejecutado sincrónicamente dentro de un efecto. Aunque las pruebas aprobaban, el control de React lo rechazó por riesgo de renderizados encadenados.

**Corrección requerida:** trasladar la conciliación del periodo al evento que modifica las fechas y repetir lint, regresión y build.

## Dictamen

`AUDITADO CON UN HALLAZGO IMPORTANTE`.

