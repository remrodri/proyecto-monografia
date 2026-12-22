# Auditoría inicial — resultados bibliométricos T-206

## Estado

`AUDITADO` — 2026-11-11. Revisión de solo lectura.

## Alcance y criterios

Se revisaron el plan de T-206, el script, el informe y las diez tablas generadas contra RA-202, RA-209, RE-204, la constitución y las puertas de evidencia, trazabilidad, coherencia y reproducibilidad.

## Evidencia verificada

- El flujo concilia 744 → 738 → 735.
- Las distribuciones de año, idioma, tipo, acceso abierto y cribado provisional suman 735 cada una.
- Las familias suman 741 porque seis registros pertenecen a dos familias; la diferencia está explicada.
- Los 735 registros tienen fecha de publicación y ninguno supera la fecha de corte 2026-11-10.
- Se confirmaron 4 registros con conflicto de duplicado pendiente.
- El manifiesto registra filas y SHA-256 de las cuatro entradas utilizadas.
- El informe distingue corpus recuperado, clasificación provisional y corpus final de síntesis.

## Hallazgos

### H-206-01 — IMPORTANTE — El script no detiene una regeneración si cambia la estructura esperada

Aunque las salidas actuales concilian, el script no valida explícitamente los totales 744/738/735, la correspondencia de 735 filas con el cribado ni la presencia de las columnas necesarias. Un archivo incompleto o incompatible podría generar un informe aparentemente válido y debilitar RE-204.

**Criterio afectado:** RE-204 y criterio de aceptación del plan sobre conciliación.

**Corrección requerida:** incorporar controles de entrada y conciliación que fallen con un mensaje claro antes de exportar resultados.

### H-206-02 — MENOR — El bloque de reproducción no usa una cerca Markdown válida

El informe generado muestra dos acentos graves en lugar de una cerca triple alrededor del comando PowerShell.

**Criterio afectado:** claridad de uso y presentación.

**Corrección requerida:** generar una cerca Markdown válida sin interferencia del here-string de PowerShell.

## Dictamen

El entregable es cuantitativamente consistente y no presenta hallazgos críticos, pero requiere corregir un hallazgo importante antes de la auditoría final. T-206 permanece abierta.
