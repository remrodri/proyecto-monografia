# SPEC 008 — Prototipo funcional del módulo analítico

## Estado

`AUDITORÍA FINAL INTEGRAL APROBADA — T-801–T-821 COMPLETADAS` — 2026-11-23. El prototipo está implementado y probado técnicamente sobre datos simulados. No existe validación empresarial ni despliegue productivo.

## Propósito

Implementar incrementalmente el módulo de analítica descriptiva y predictiva especificado en la SPEC 004, integrado con el backend y frontend existentes y sin alterar los flujos transaccionales que ya funcionan. El prototipo aportará evidencia técnica de viabilidad; el compromiso académico principal continúa siendo el diseño.

## Relación con las specs vigentes

- SPEC 004 define datos, indicadores, arquitectura, predicción, interfaces y validación que aquí se implementan.
- SPEC 006 y sus entregables permanecen como línea base académica aprobada.
- SPEC 007 se conserva únicamente como antecedente histórico. SPEC 009 gobierna el manuscrito y el modelo de planificación vigentes; reutiliza la evidencia técnica de esta spec sin convertir el módulo analítico en un sistema de gestión de OKR.
- `docs/change-status.md` seguirá siendo la fuente de verdad de los estados.

## Línea base confirmada

- Backend: `C:/Users/remrodri/Github/tourOperatorExpress`, Node.js, Express, TypeScript, Mongoose y Jest.
- Frontend: `C:/Users/remrodri/Github/tourOperatorReactMui`, React, Vite y TypeScript.
- MongoDB funciona en Docker con datos ficticios restaurados.
- `Date_Ranges` representa las salidas; las reservas referencian `dateRangeId`.
- Los reportes actuales se calculan principalmente en el frontend.
- Autenticación, usuario y rol funcionan y no serán refactorizados en esta etapa.
- La aplicación completa levanta; la deuda no relacionada se posterga.

## Alcance funcional

### A. Estabilización focalizada y datos

- Verificar build, pruebas y contratos de reservas, paquetes, pagos y rangos de fecha.
- Corregir solo defectos que bloqueen el módulo, alteren sus datos o rompan integración.
- Evolucionar `Date_Ranges` de forma compatible para incorporar fechas normalizadas, capacidad positiva, estado y timestamps.
- Mantener temporalmente `dateRangeId` y rutas consumidas por el frontend mediante adaptadores.
- Documentar equivalencias de estados de reserva antes de agregar métricas.

### A.1. Estabilización de carga transaccional (T-807A)

- Reservas y Turistas se consultan por bloques mediante cursor; el navegador no descarga las colecciones completas en esas pantallas.
- `GET /api/v1/bookings/feed`: `limit` por defecto 25 (1–100), `cursor`, `status`, `bookingCode`, `tourPackageId` y `dateRangeId`. `GET /api/v1/tourists/feed`: `limit` por defecto 50 (1–100), `cursor` y `search` sobre nombre, CI, pasaporte o correo.
- Respuesta uniforme: `{ items: [], pagination: { nextCursor: string | null, hasMore: boolean } }`. Orden estable `createdAt DESC, _id DESC`; cursor opaco e inválido devuelve `400`; se consulta `limit + 1` y se aplican filtros en MongoDB.
- Endpoints acotados de compatibilidad: detalle de reserva, turistas por lote, conteo de turistas y resumen agregado para Reportes y DateManager. No crean el módulo `/analytics` ni contratos de T-808.
- El frontend usa scroll infinito, filtros y búsquedas en servidor, y carga bajo demanda los turistas requeridos por cada reserva.
- Los endpoints y flujos legacy se conservan; autenticación, roles y datos existentes no se modifican.

### B. Datos simulados reproducibles

- Crear un generador idempotente y configurable con semilla, periodo y marca de procedencia.
- Preservar integridad entre salidas, paquetes, reservas, turistas y pagos.

### C. Backend analítico

- Centralizar indicadores, filtros y reglas en `/api/v1/analytics`.
- Ofrecer resumen, series, salidas, detalle, predicciones y métricas del modelo.
- Calcular los diez indicadores mínimos definidos en SPEC 004.

### D. Componente predictivo

- Objetivo: turistas finales no cancelados por salida.
- Grano: salida y fecha de corte; horizontes iniciales de 30, 14 y 7 días.
- Comparar línea base con modelos de complejidad controlada usando separación cronológica.
- Publicar contexto, versión, métricas y advertencias; no publicar resultados engañosos si la historia es insuficiente.

### E. Frontend de planificación

- Incorporar resumen, filtros, tendencias y detalle de salida.
- Consumir agregados del backend y mostrar periodo, reglas y contexto predictivo.
- Manejar carga, vacío, error, historia insuficiente, capacidad inválida y modelo vencido.
- Conservar autenticación, reservas, turistas y pagos actuales.

## Requisitos técnicos

- **RT-801 — Compatibilidad:** no romper rutas o contratos vigentes; todo cambio incompatible exige adaptador y regresión.
- **RT-802 — Salida:** identidad estable, paquete, inicio, fin, capacidad positiva, estado y timestamps, compatible con `Date_Ranges` y `dateRangeId`.
- **RT-803 — Normalización:** fechas temporales y equivalencia canónica de estados documentada.
- **RT-804 — Simulación:** semilla, configuración, periodo, procedencia e idempotencia verificables.
- **RT-805 — Backend:** indicadores calculados en la capa analítica, no desde colecciones completas en el navegador.
- **RT-806 — API:** contratos versionados para resumen, series, salidas, detalle, predicciones y métricas.
- **RT-807 — Indicadores:** implementar los diez mínimos de SPEC 004 con reglas explícitas de inclusión.
- **RT-808 — Privacidad:** ninguna respuesta incluirá PII, credenciales o comprobantes; solo identificadores técnicos y agregados.
- **RT-809 — Temporalidad:** cortes 30/14/7, sin fuga y con partición cronológica.
- **RT-810 — Evaluación:** comparación con línea base; MAE primaria y RMSE/WAPE cuando correspondan.
- **RT-811 — Contexto:** salida, corte, horizonte, demanda al corte, estimación, ocupación esperada, versión y advertencias.
- **RT-812 — Estados:** distinguir `no-data`, `insufficient-history`, `invalid-capacity`, `stale-model` y error técnico.
- **RT-813 — UI:** resumen, tendencias y detalle accionable sin alterar flujos transaccionales.
- **RT-814 — Acceso:** reutilizar autenticación y roles existentes sin rediseñarlos.
- **RT-815 — Calidad:** pruebas unitarias/integración y build por bloque; cubrir fórmulas, filtros, estados y compatibilidad.
- **RT-816 — Trazabilidad:** relacionar requisito, archivo, prueba, commit y estado CAM.
- **RT-817 — Extensibilidad:** exponer contratos reutilizables por la capa documental de planificación —históricamente SPEC 007 y, en el gobierno vigente, SPEC 009— sin implementar prematuramente entidades o flujos OKR en el módulo analítico.

## Requisitos académicos

- **RA-801:** identificar siempre los datos ficticios como simulados.
- **RA-802:** mantener el título y alcance principal orientados al diseño; llamar prototipo funcional a lo implementado.
- **RA-803:** no declarar implementado, probado o validado sin evidencia verificable.
- **RA-804:** registrar configuración, métricas y límites sin atribuir resultados a una empresa real.
- **RA-805:** incorporar resultados al manuscrito solo mediante una spec documental posterior.

## Contrato común de respuesta

Las respuestas exitosas incluirán `data`, `meta` y, cuando corresponda, `warnings`. `meta` declarará periodo, filtros, fecha de cálculo y versión. Los estados controlados usarán código estable, mensaje comprensible y detalles no sensibles.

## Exclusiones

- Refactorización integral de autenticación o autorización.
- Política o flujo nuevo de cancelación.
- Corrección general de deuda no vinculada al módulo.
- Decisiones o capacidad modificadas automáticamente.
- Deep learning obligatorio, impacto empresarial real o despliegue productivo.
- Entidades o flujos de gestión OKR dentro del módulo analítico; el modelo vigente se documenta en SPEC 009 y consume la analítica como evidencia.

## Riesgos y mitigaciones

| Riesgo | Mitigación |
|---|---|
| Fechas/estados históricos inconsistentes | Perfilado, adaptadores y reporte de inválidos. |
| Ruptura por evolución de `Date_Ranges` | Compatibilidad transitoria y pruebas de contrato. |
| Historia insuficiente | Simulación reproducible y `insufficient-history`. |
| Fuga de información | Dataset por corte y auditoría temporal. |
| Cambios ajenos | Revisar Git y preservar trabajo existente. |
| Árbol Git ambiguo | Aclararlo antes del primer commit sin reescribir historial. |

## Criterios de aceptación

1. Cada requisito tiene tarea y evidencia.
2. Se conserva íntegro el contrato analítico de SPEC 004.
3. Compatibilidad, privacidad, errores, simulación y predicción son verificables.
4. Se distinguen diseño, implementación, prueba y validación.
5. El alcance OKR pendiente no se presenta como implementado.
6. El plan define cortes verticales, dependencias, pruebas y detenciones.
7. La auditoría final no deja hallazgos críticos ni importantes antes de editar backend o frontend.
