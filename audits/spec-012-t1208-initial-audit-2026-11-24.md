# Auditoría inicial — SPEC 012 / T-1208

Fecha: 2026-11-24  
Alcance: escenarios y verificación integral de viabilidad económica y recomendaciones.  
Modo: solo lectura posterior a la primera ejecución de escenarios.

## Resultados revisados

- Backend de dominio y servicio: 3 suites, 18/18 pruebas aprobadas.
- Frontend analítico: 6 archivos, 37/37 pruebas aprobadas.
- Escenarios cubiertos: datos ausentes, margen no positivo, capacidad insuficiente, déficit, viabilidad esperada, mínimo alcanzado, seguimiento, acción comercial, acción prioritaria y fecha límite.
- La primera ejecución backend dentro del entorno restringido falló antes de probar la lógica porque MongoDB Memory Server no inició; la repetición autorizada en el entorno adecuado aprobó 18/18. No se modificaron tiempos ni código para ocultar el fallo de infraestructura.
- Por acuerdo con el autor, las builds completas se reservan para el cierre final.
- La comprobación visual ya fue realizada por el autor y no se repetirá.

## Hallazgos

### H-1208-01 — Importante — Falta prueba integral de la frontera HTTP económica

Las fórmulas, recomendaciones, servicio y cliente frontend están probados, pero no existe una prueba del endpoint `GET /api/v1/analytics/departures/:id/economics` que recorra la aplicación Express y confirme conjuntamente:

- autenticación requerida;
- rechazo del rol guía;
- aceptación de administrador u operador;
- validación de identificador y horizonte;
- metadatos `1.5.0` / `t1206-v1`;
- ausencia de PII y decisión automática.

Corrección requerida: añadir una prueba HTTP específica sin modificar el contrato ni la implementación.

## Dictamen inicial

`CORRECCIÓN REQUERIDA`. No se encontraron defectos funcionales en los escenarios ejecutados. T-1208 no puede cerrarse hasta cubrir la frontera HTTP y repetir sus pruebas afectadas.
