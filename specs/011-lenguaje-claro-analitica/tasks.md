# Tareas — SPEC 011

- [x] **T-1101. Inventariar toda la información visible del módulo.** Relación: RT-1101, RT-1103, RT-1105, RT-1108, RT-1110.
  - Inventario frontend/backend auditado; once superficies identificadas. Verificación visual, teclado y toque reservada para T-1107.
- [x] **T-1102. Definir y auditar el contrato de lenguaje claro.** Relación: RT-1102, RT-1110; RA-1101 a RA-1104.
  - Contrato documentado; hallazgo inicial de trazabilidad corregido; auditoría final de planificación aprobada.
- [x] **T-1103. Implementar el diccionario centralizado y los formatos comunes.** Relación: RT-1102, RT-1105, RT-1110, RT-1111.
  - Catálogo y formatos implementados; 8/8 pruebas específicas, 51/51 de regresión, build final y lint dirigido aprobados.
  - Auditoría inicial corrigió la advertencia MAE sin código; auditoría final aprobada.
- [x] **T-1104. Mejorar indicadores, filtros, tablas, gráficos y ayudas contextuales.** Relación: RT-1103, RT-1108, RT-1109, RT-1110, RT-1113, RT-1114 y RT-1115.
  - Implementar la jerarquía periodo → destino → paquete → salida conforme a RT-1113, RT-1114 y RT-1115.
  - Probar opciones dependientes, estados deshabilitados, vacíos y limpieza de valores inferiores incompatibles.
  - Implementación aprobada: 5/5 pruebas de pantalla, regresión 52/52, build y lint dirigido; auditoría final sin hallazgos críticos ni importantes.
- [x] **T-1105. Explicar tendencias, predicciones, advertencias y limitaciones.** Relación: RT-1104, RT-1105; RA-1101.
  - Detalle, curva, ritmo, estimación, margen y estados adaptados; 9/9 pruebas específicas, regresión 52/52, build y lint aprobados.
  - Auditoría inicial corrigió la severidad uniforme de los avisos; auditoría final aprobada.
- [x] **T-1106. Implementar recomendaciones graduales para la planificación.** Relación: RT-1106, RT-1107; RA-1102.
  - Confirmar previamente cupo mínimo, fecha límite y umbrales; no inventar datos o reglas ausentes.
  - Dependencia confirmada en T-1101: esos campos y reglas no existen actualmente en frontend ni backend.
  - Alcance económico y recomendación trasladados a SPEC 012 para no mezclar una evolución de datos y negocio con la mejora de lenguaje de SPEC 011.
  - Cumplida mediante SPEC 012 T-1202 a T-1207: cupo mínimo calculado, fecha límite, umbrales documentados, orientación gradual y decisión humana; frontend y backend probados técnicamente.
- [x] **T-1107. Verificar accesibilidad, adaptación, privacidad y compatibilidad.** Relación: RT-1109, RT-1111, RT-1112.
  - Controles etiquetados y operables, mensajes acompañados por texto, privacidad y roles verificados previamente y regresión compatible aprobada. El autor confirmó la presentación en la aplicación levantada y solicitó no repetir la navegación; esta confirmación no constituye validación formal con usuarios externos.
- [x] **T-1108. Ejecutar pruebas, builds y escenarios de comprensión.** Relación: todos los requisitos.
  - Build frontend aprobado y regresión 74/74 el 2026-11-24. Las pruebas cubren formatos y traducciones, filtros dependientes, estados descriptivos/predictivos/económicos, carga, error, reintento, estimaciones, advertencias y ausencia de códigos técnicos visibles.
- [x] **T-1109. Realizar auditoría inicial, correcciones y auditoría final.** Relación: todos los requisitos.
  - Auditoría inicial detectó estados documentales desactualizados; fueron reconciliados con la evidencia. Auditoría final aprobada sin hallazgos críticos ni importantes abiertos.

## Condición de cierre

SPEC 011 quedó cerrada técnicamente el 2026-11-24: el lenguaje visible fue adaptado, los cálculos y contratos permanecen compatibles, las pruebas y el build aprueban y la auditoría final no deja hallazgos críticos ni importantes. La validación empresarial o con participantes externos permanece fuera de este cierre.

