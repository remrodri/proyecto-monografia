# Auditoría inicial — SPEC 012 / T-1207

Fecha: 2026-11-24  
Alcance: integración frontend de la viabilidad económica y orientación de planificación por salida.  
Modo: revisión de solo lectura posterior al Build inicial.

## Evidencia revisada

- Contrato backend `1.5.0` / `t1206-v1`.
- Tipos, servicio, contexto y detalle analítico del frontend.
- Pruebas específicas: 24/24 aprobadas.
- Compilación TypeScript iniciada sin errores antes del empaquetado.

## Hallazgos

### H-1207-01 — Importante — La orientación temporal puede interpretarse como actual

La recomendación se calcula con una fecha de referencia reproducible (`asOf`), pero la presentación inicial no muestra esa fecha. Además, expresa el tiempo disponible solo como porcentaje del periodo de seguimiento. El usuario podría interpretar la urgencia como calculada al día actual y el porcentaje no comunica con claridad cuántos días quedan.

Corrección requerida:

- mostrar explícitamente la fecha de referencia del análisis;
- expresar los días restantes hasta la fecha límite;
- conservar el porcentaje solo como contexto secundario;
- añadir prueba de presentación.

## Dictamen inicial

`CORRECCIÓN REQUERIDA`. No se hallaron problemas críticos. El hallazgo importante debe cerrarse antes de aprobar T-1207.
