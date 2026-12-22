# SPEC 010 — Realismo visual de datos ficticios

## Estado

`IMPLEMENTADA, PROBADA Y CON AUDITORÍA FINAL APROBADA` — 2026-11-23. La mejora utiliza exclusivamente datos ficticios; no constituye validación empresarial.

## Propósito

Mejorar la demostración del prototipo sustituyendo las marcas visibles de simulación por identidades ficticias plausibles y corrigiendo la presentación de edad, sin ocultar la procedencia en la monografía ni retirar la trazabilidad interna de los datos.

## Decisión de presentación

- La aplicación operativa no mostrará etiquetas, nombres, documentos, nacionalidades ni mensajes que identifiquen visualmente cada registro como simulado.
- La monografía, las evidencias, los metadatos internos y los artefactos técnicos conservarán la declaración explícita de datos ficticios/simulados.
- Los datos visibles serán inventados y no se copiarán de listas de pasajeros, documentos ni personas reales.

## Requisitos técnicos

- **RT-1001 — Identidades plausibles:** generar determinísticamente nombres, apellidos, documentos, teléfonos, correos, nacionalidades y fechas de nacimiento ficticios con formatos utilizables por los formularios.
- **RT-1002 — Edad correcta:** aceptar la fecha ISO `YYYY-MM-DD`, calcular la edad sin depender de un formato incompatible y mostrar `—` ante datos inválidos.
- **RT-1003 — Trazabilidad interna:** preservar `_id`, relaciones, `dataOrigin`, `simulationId`, semilla, versión y claves de simulación.
- **RT-1004 — Compatibilidad analítica:** no alterar reservas, pagos, salidas, ocupación, ingresos ni artefactos predictivos existentes.
- **RT-1005 — Aplicación limpia:** retirar de la interfaz etiquetas y mensajes visibles de simulación; los contratos backend pueden conservar metadatos de procedencia.
- **RT-1006 — Actualización segura:** proporcionar dry-run, respaldo lógico de los campos afectados, aplicación idempotente y verificación posterior.

## Requisitos académicos

- **RA-1001:** la documentación académica seguirá indicando que todos los datos de demostración son ficticios.
- **RA-1002:** la apariencia realista no se presentará como evidencia de una empresa ni de personas reales.
- **RA-1003:** los resultados técnicos se registrarán como implementación y prueba, no como validación empresarial.

## Exclusiones

- Incorporar datos personales reales o copiar una lista de pasajeros.
- Cambiar cantidades de reservas, turistas por reserva, pagos o indicadores.
- Rediseñar autenticación, roles o formularios completos.
- Crear clientes recurrentes mediante reasignación de reservas en este corte, porque alteraría la cardinalidad y la evidencia analítica cerrada en SPEC 008.

## Criterios de aceptación

1. Ningún turista simulado nuevo usa `Turista Simulado`, `Registro`, `SIM-CI`, `SIM-PP`, nacionalidad `Simulada` ni correo `.invalid` como dato visible.
2. Los turistas existentes con `dataOrigin=simulated` pueden actualizarse de manera determinista e idempotente sin cambiar sus identificadores ni relaciones.
3. Las edades válidas se muestran correctamente y una fecha inválida nunca aparece como edad `0`.
4. La aplicación no muestra chips o mensajes de “datos simulados”; la procedencia permanece en contratos y documentación.
5. Builds y pruebas completas de backend/frontend aprueban.
6. La auditoría final no deja hallazgos críticos ni importantes.
