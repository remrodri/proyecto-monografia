# Tareas — SPEC 008

## Contrato

- [x] **T-801. Auditar y aprobar spec, plan y tareas.** Relación: todos los requisitos.

## Línea base

- [x] **T-802. Aclarar Git y preservar trabajo existente.** Relación: RT-801, RT-816.
- [x] **T-803. Documentar builds, pruebas y fallos preexistentes.** Relación: RT-801, RT-815, RT-816.
- [x] **T-804. Mapear contratos AS-IS y cerrar solo bloqueadores.** Relación: RT-801 a RT-803, RT-814.

## Datos

- [x] **T-805. Evolucionar `Date_Ranges` de forma compatible.** Relación: RT-801 a RT-803.
- [x] **T-806. Implementar migración idempotente con dry-run y respaldo.** Relación: RT-802, RT-803, RT-815, RT-816.
- [x] **T-807. Implementar datos simulados reproducibles.** Relación: RT-804; RA-801, RA-804.

## Estabilización de carga transaccional

- [x] **T-807A. Implementar carga incremental por cursor en Reservas y Turistas.** Relación: RT-801, RT-805, RT-813, RT-815; RA-803.
  - Endpoints: `GET /api/v1/bookings/feed` (límite 25, máx. 100) y `GET /api/v1/tourists/feed` (límite 50, máx. 100), con cursor opaco, orden estable `createdAt DESC, _id DESC`, filtros en MongoDB y respuesta uniforme `{ items, pagination: { nextCursor, hasMore } }`.
  - Endpoints de compatibilidad acotados: detalle de reserva, turistas por lote, conteo de turistas y resumen agregado para Reportes/DateManager. No sustituyen al módulo `/analytics` de T-808.
  - Frontend: Reservas y Turistas cargan solo el primer bloque, aplican scroll infinito con `IntersectionObserver`, filtros y búsquedas en servidor, y no solicitan colecciones completas al iniciar sesión ni en pantallas no relacionadas.
  - Se conservan los endpoints y flujos legacy; no se modifica autenticación.
  - Corrección de concurrencia 2026-11-18: cargas iniciales e incrementales usan una generación común; las respuestas obsoletas de `loadMoreBookings` y `loadMoreTourists` no modifican datos, cursor, `hasMore`, error ni estados de carga. Una búsqueda nueva de Turistas no se descarta por una solicitud activa. Pruebas fuera de orden añadidas; auditoría final independiente aprobada sin hallazgos críticos ni importantes.

## Analítica descriptiva

- [x] **T-808. Crear módulo y contratos comunes de analytics.** Relación: RT-805, RT-806, RT-808, RT-812, RT-814.
  - Backend: módulo independiente `src/modules/analytics` con router, controlador, servicio, repositorio, DTO, tipos y guard por rol; `GET /api/v1/analytics` responde con el sobre común `data`, `meta` y `warnings`, declara periodo, filtros, fecha de generación y versión, y no calcula indicadores ni predicciones.
  - Contrato: filtros `from`, `to`, `tourPackageId`, `destinationId` y `dateRangeId` validados y normalizados; referencias inexistentes devuelven `404`; combinaciones contradictorias devuelven `400`; acceso solo para `administrador` y `operador de ventas`; sin PII ni descargas de colecciones completas.
  - Frontend: pantalla base `/analytics`, entrada `Analítica` visible solo para roles autorizados, guard de acceso directo, cliente tipado, fondo propio y estado común; no incluye métricas ni cálculos de T-809 o posteriores.
  - Evidencia: backend 57/57 pruebas y build aprobado; frontend 22/22 pruebas y build aprobado; verificación en navegador para administrador, operador y guía; auditoría final independiente aprobada sin hallazgos críticos ni importantes.
- [x] **T-809. Implementar resumen y detalle por salida.** Relación: RT-805, RT-806, RT-807, RT-808, RT-812, RT-814, RT-815.
  - Backend: `GET /api/v1/analytics/summary`, `GET /api/v1/analytics/departures` y `GET /api/v1/analytics/departures/:id` con sobre común `data`, `meta` y `warnings`; filtros comunes de T-808, guard para `administrador` y `operador de ventas`, y agregaciones en MongoDB sin descargar colecciones completas.
  - Indicadores: turistas vigentes, reservas vigentes, tamaño medio de grupo, ingreso reservado, pagos registrados, saldo pendiente, capacidad, cupos disponibles y ocupación confirmada; exclusión de reservas `cancelled`, tolerancia de `paid` como alias legado, turistas mediante `touristsIds` y pagos deduplicados por `_id`.
  - Calidad: capacidad inválida sin ocupación inventada, sobrecapacidad con ocupación > 100 y cupos 0, salidas sin reservas con ceros coherentes, resumen sin datos con `no-data`, advertencias de dominio y ausencia de `NaN` o `Infinity`.
  - Lista: paginación acotada por cursor opaco con orden estable `startDate ASC, _id ASC`, límite 1–100 y cursor inválido `400`; detalle inexistente `404`; sin PII.
  - Evidencia: pruebas automáticas de fórmulas, filtros, roles, paginación, calidad y consistencia resumen–lista–detalle; caso de control con datos ficticios; build y suites backend/frontend de regresión; auditoría final aprobada.
  - Cierre 2026-11-19: backend 79/79 pruebas y 22/22 de T-809; frontend de regresión 22/22; verificación directa en `tourOperatorAPIDB` con 424 salidas y caso `b74b1d3525c393ceca26e99a`; evidencia en `evidence/spec-008-t809-descriptive-evidence.md`; auditoría inicial con un hallazgo importante y dos menores, corregidos o aceptados; auditoría final `APROBADO` sin hallazgos críticos ni importantes abiertos. No se inició T-810 ni se modificó el frontend.
- [x] **T-810. Implementar tendencias y ritmo por salida.** Relación: RT-806, RT-807, RT-808, RT-812, RT-814, RT-815.
  - Backend: `GET /api/v1/analytics/trends` con contrato `1.2.0`/`t810-v1`, `dateRangeId` obligatorio, filtros comunes y granularidad `day`, `week` o `month`; sobre `data`, `meta` y `warnings`.
  - Serie: ventana UTC acotada por `booking.createdAt`, `asOf` 2026-11-13, buckets cero-rellenados, acumulados de reservas, turistas e ingreso reservado, y ritmo con denominador `observedDays`.
  - Datos: reservas `pending`, `confirmed`, `paid` (alias legado) y `completed`; exclusión de `cancelled`; turistas por `touristsIds`; sin pagos ni PII.
  - Calidad: máximo 400 puntos, rechazo de `to` posterior a `asOf`, buckets parciales, eventos inválidos o posteriores al corte y estados `available`, `insufficient-history` y `no-activity`.
  - Evidencia: 12/12 pruebas específicas, 91/91 pruebas backend y 22/22 de regresión frontend; builds aprobados; verificación directa en `tourOperatorAPIDB` con `b74b1d3525c393ceca26e99a` (2 reservas, 5 turistas, 3500, 41 puntos) y `e962d231b2127f7265cabc2f` (8 reservas, 15 turistas, 14250, 63 puntos); evidencia en `evidence/spec-008-t810-trends-evidence.md`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-21: anticipación de reserva y comparaciones entre salidas, paquetes, destinos o tipos no forman parte de este corte y quedan registradas como pendientes; no se inició T-811 ni se modificó el frontend.
- [x] **T-811. Verificar privacidad y rendimiento.** Relación: RT-805, RT-808.
  - Superficies: `/api/v1/analytics`, `/summary`, `/departures`, `/departures/:id` y `/trends`; sin token `401`, `guia de turismo` `403`, `administrador` y `operador de ventas` `200`.
  - Privacidad: escaneo recursivo de claves y valores sin PII, correos ni teléfonos; errores sin trazas ni nombres de colecciones; el frontend solo consume `/analytics`.
  - Límites: `limit` 1-100, cursor y parámetros inválidos `400`; tendencias con máximo 400 puntos, ventana acotada y rechazo de `to` posterior a `asOf`.
  - Rendimiento: `summary` y `departures` sin filtros usan `COLLSCAN` raíz acotado a 425 salidas; los `$lookup` usan índices y no hay escaneos de colección. Se acepta como deuda de escalabilidad y no se añadió índice.
  - Evidencia: 5/5 pruebas específicas, 96/96 backend, 22/22 frontend, builds aprobados y dos verificaciones directas `PASS` estables; `evidence/spec-008-t811-privacy-performance-evidence.md` y `evidence/spec-008-t811-direct-verification.json`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-21: T-811 queda `PROBADA` técnicamente, no `VALIDADA` empresarialmente; no se inició T-812, no se modificó el frontend y no hubo commit ni push.

## Predicción

- [x] **T-812. Construir dataset temporal sin fuga.** Relación: RT-809; RA-801, RA-804.
  - Contrato: dataset `t812-v1` con una fila por `departureId × cutoffDate` para 30, 14 y 7 días; `asOf` 2026-11-13; solo `dataOrigin=simulated`; descartes por origen no simulado, fechas, capacidad, paquete, resultado no disponible y corte inválido.
  - Predictores y etiqueta: reservas no canceladas con `createdAt` estrictamente anterior al corte; etiqueta final con todas las reservas no canceladas; sin pagos, estado final, reservas posteriores al corte en features ni eventos externos. La ocupación histórica usa solo reservas conocidas antes del corte.
  - Partición: 70/15/15 por fecha de inicio de salida, sin separar salidas de la misma fecha ni los tres horizontes de una salida.
  - Reproducibilidad: claves `departureId:horizon`, `recordHash` y `datasetHash` SHA-256; dos generaciones con el mismo `--generated-at` producen archivos idénticos; el CLI no escribe en MongoDB.
  - Evidencia: 11/11 pruebas específicas, 107/107 backend, 22/22 frontend, builds aprobados; 1200 filas, 400 salidas incluidas, 7 no simuladas y 18 sin resultado; `datasetHash` `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`; caso manual `00a2a24fc03d993c853754d6`; `evidence/spec-008-t812-dataset-evidence.md` y `evidence/spec-008-t812-dataset-summary.json`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-23: T-812 queda `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente; no se inició T-813, no se modificó el frontend ni SPEC 009, y no hubo commit ni push.
- [x] **T-813. Implementar y evaluar línea base/modelos.** Relación: RT-809, RT-810.
  - Implementación: evaluación `t813-v1` sobre `t812-v1` con dos líneas base, regresión ridge y árbol de regresión; configuración elegida con `train → validation`, reentrenamiento con `train + validation` y medición final en `test`.
  - Métricas: MAE primaria, RMSE y WAPE secundarias por horizonte; 280/60/60 registros de entrenamiento/validación/prueba en cada corte de 30, 14 y 7 días.
  - Resultado: árbol de profundidad 4 recomendado a 30 días (MAE 2.1167); acumulado al corte recomendado a 14 días (MAE 1.3833) y 7 días (MAE 0.6500) porque los candidatos no lo superaron establemente.
  - Evidencia: `runHash` `84328dfb399b39e8f9a1abef5c97aafa625fca4af977d838c19a675d6280aa5d`; 9/9 pruebas específicas, 116/116 backend, 22/22 frontend y builds aprobados; dos artefactos finales idénticos; evidencia y auditorías inicial/final aprobadas.
  - Cierre 2026-11-23: `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente; T-814 no iniciada, frontend y SPEC 009 sin cambios, sin commit ni push.
- [x] **T-814. Exponer predicción, contexto, métricas y estados.** Relación: RT-806, RT-811, RT-812.
  - Contrato: `1.3.0`/`t814-v1`; `GET /api/v1/analytics/departures/:id/prediction?horizonDays=30|14|7` y `GET /api/v1/analytics/predictions/metrics`, sin alterar T-808 a T-810.
  - Predicción: árbol de regresión a 30 días y acumulado al corte a 14 y 7 días; contexto de corte, demanda confirmada, capacidad, ocupación esperada, banda `±MAE`, métricas, versiones, hashes y procedencias separadas.
  - Estados: `available`, `no-data`, `insufficient-history`, `invalid-capacity` y `stale-model`; la sobrecapacidad esperada se conserva sin truncamiento y genera advertencia.
  - Integridad y privacidad: artefacto T-813 validado en runtime por versión, hashes, horizontes y estructura; SHA-256 idéntico a la evidencia; sin PII ni detalles internos del modelo; roles y errores controlados.
  - Evidencia: 12/12 pruebas específicas, 128/128 backend y 22/22 frontend; builds aprobados; verificación directa con 10 turistas confirmados/estimados y ocupación esperada 62.5 %; evidencia en `evidence/spec-008-t814-prediction-api-evidence.md`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-23: `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente; queda deuda aceptada de escalabilidad por reconstrucción bajo demanda; no se inició T-815, no se modificó frontend ni SPEC 009 y no hubo commit ni push.

## Frontend

- [x] **T-815. Crear cliente tipado y estado analítico.** Relación: RT-806, RT-812, RT-813, RT-817.
  - Tipos: contratos públicos sin `any` para base, resumen, listado paginado, detalle, tendencias, predicción y métricas; filtros, cursor, estados, advertencias y metadatos preservados.
  - Cliente: siete superficies `/analytics` tipadas, parámetros vacíos compactados y solicitudes idénticas concurrentes deduplicadas; no descarga colecciones completas ni recalcula indicadores.
  - Estado: `data`, `loading` y `error` independientes por recurso; generaciones por recurso impiden que respuestas obsoletas reemplacen la solicitud más reciente; los errores conservan el último dato válido.
  - Evidencia: 9/9 pruebas específicas, 27/27 frontend, build aprobado y ESLint dirigido sin errores; evidencia en `evidence/spec-008-t815-frontend-client-state-evidence.md`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-23: `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente; no se inició T-816/T-817, no se modificó backend ni SPEC 009 y no hubo commit ni push.
- [x] **T-816. Implementar resumen y filtros.** Relación: RT-807, RT-813.
  - Vista: encabezado con datos simulados, filtros por periodo/paquete/destino/salida, ocho KPI descriptivos con unidades y fórmulas, tabla agregada, advertencias y fecha de actualización.
  - Estados: carga estable, vacío sin valores inventados, capacidad inválida no calculable y error recuperable con reintento; diseño responsivo y etiquetas que no dependen solo del color.
  - Catálogo: opciones completas mediante paginación de `/analytics/departures` en bloques de 100 y límite seguro; solo agregados, sin colecciones transaccionales ni PII.
  - Evidencia: 5/5 pruebas específicas, 14/14 del bloque analítico y 32/32 frontend; build y lint dirigido aprobados; `evidence/spec-008-t816-summary-filters-evidence.md`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-23: `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente; la verificación visual automatizada no estuvo disponible; T-817 no iniciada, backend y SPEC 009 sin cambios, sin commit ni push.
- [x] **T-817. Implementar tendencias y detalle predictivo.** Relación: RT-811 a RT-813.
  - Navegación: cada salida del resumen ofrece una acción accesible para abrir y cerrar su detalle sin abandonar el módulo analítico.
  - Tendencia: curva acumulada en SVG con descripción accesible, tabla de valores exactos y granularidad diaria, semanal o mensual.
  - Predicción: horizontes de 30, 14 y 7 días, demanda confirmada y estimada, banda de referencia MAE no probabilística, ocupación esperada, corte, predictor, versión y métricas del modelo.
  - Estados: `available`, `no-data`, `insufficient-history`, `invalid-capacity` y `stale-model`, además de carga, error recuperable, advertencias y procedencia simulada; la decisión permanece en el usuario.
  - Evidencia: 9/9 pruebas del detalle, acción accesible cubierta en el resumen, 13/13 del bloque específico y 41/41 frontend; build y lint dirigido aprobados; `evidence/spec-008-t817-trends-prediction-evidence.md`; auditorías inicial y final aprobadas.
  - Cierre 2026-11-23: `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente; T-818 no iniciada, backend y SPEC 009 sin cambios, sin commit ni push.

## Integración y evidencia

- [x] **T-818. Ejecutar regresión de flujos existentes.** Relación: RT-801, RT-814, RT-815.
  - Cobertura: autenticación y privacidad del login, roles analíticos, reservas, turistas, salidas, pagos agregados, resúmenes de Reportes/DateManager y módulo analítico.
  - Corrección: se retiraron tres registros que exponían credenciales, usuario completo y JWT; una prueba impide su reintroducción sin cambiar autenticación ni contratos.
  - Evidencia: backend 17/17 suites y 129/129 pruebas; frontend 10/10 archivos y 41/41 pruebas; ambos builds aprobados y `git diff --check` limpio.
  - Límites: verificación visual integrada no disponible, pruebas antiguas comentadas/excluidas de algunos servicios frontend y advertencia de tamaño del paquete registradas como deuda no bloqueante.
  - Cierre 2026-11-23: auditoría final aprobada sin hallazgos críticos ni importantes; `PROBADA` técnicamente, no `VALIDADA` empresarialmente; T-819 no iniciada, SPEC 009 sin cambios, sin commit ni push.
- [x] **T-819. Ejecutar escenarios de validación técnica.** Relación: RT-807 a RT-815; RA-801 a RA-804.
  - Escenarios: baja demanda, alta ocupación, sin reservas, capacidad inválida, historia insuficiente y modelo vencido; seis resultados reproducibles `PASS` sobre datos simulados.
  - Valores de control: sobreocupación de 150 % preservada con cero cupos; salida sin reservas con indicadores cero/capacidad 20; estados predictivos sin estimaciones inventadas.
  - Evidencia: JSON reproducible, backend específico 45/45, frontend de estados 9/9, backend total 129/129, frontend total 41/41 y ambos builds aprobados.
  - Auditorías: inicial sin hallazgos y sin correcciones; final aprobada sin hallazgos críticos ni importantes.
  - Cierre 2026-11-23: `PROBADA` técnicamente, no `VALIDADA` empresarialmente; T-820 no iniciada, código funcional y SPEC 009 sin cambios, sin commit ni push.
- [x] **T-820. Conciliar estados CAM y matriz requisito–archivo–prueba–commit.** Relación: RT-816; RA-802 a RA-805.
  - Matriz: 17 RT, 5 RA y 13 CAM relacionados con archivos, pruebas, tareas, commits y estado verificable.
  - Git: 9 commits backend y 5 frontend publicados, verificados por contenido; no se asignó un hash ficticio a la documentación sin worktree local observable.
  - Conciliación: SPEC/plan actualizados; CAM-001–CAM-013 reflejan implementación y prueba técnica; AS-IS identificado como línea base histórica; descriptiva, tendencias y predicción alineadas con T-809–T-817.
  - Límites: ningún CAM se declara validado empresarialmente; anticipación/comparaciones adicionales, despliegue y deudas no bloqueantes permanecen explícitos.
  - Cierre 2026-11-23: auditoría final aprobada sin hallazgos críticos ni importantes; T-821 no iniciada, sin cambios funcionales, commit ni push.
- [x] **T-821. Ejecutar auditoría final integral.** Relación: todos los requisitos.
  - Repetición integral: backend build y 17/17 suites, 129/129 pruebas; frontend build y 10/10 archivos, 41/41 pruebas.
  - Correcciones: gobierno documental conciliado con SPEC 009, plan descriptivo limitado al corte realmente implementado y `.env` frontend retirado del seguimiento con `.env.example`, conservando la copia local.
  - Cierre 2026-11-23: auditoría final `APROBADA` sin hallazgos críticos ni importantes abiertos; deudas residuales y ausencia de validación empresarial explícitas; sin commit ni push.

## Cobertura requisito–tarea

| Requisito | Tareas principales |
|---|---|
| RT-801 | T-802, T-804, T-818 |
| RT-802–RT-803 | T-805, T-806 |
| RT-804 | T-807 |
| RT-801, RT-805, RT-813, RT-815 | T-807A |
| RT-805–RT-808 | T-808 a T-811 |
| RT-809–RT-812 | T-812 a T-814 |
| RT-813–RT-814 | T-815 a T-818 |
| RT-815 | T-803, T-806, T-809 a T-819 |
| RT-816 | T-802, T-803, T-820 |
| RT-817 | T-815, T-820 |
| RA-801 | T-807, T-812, T-819 |
| RA-802 | T-820, T-821 |
| RA-803 | T-819 a T-821 |
| RA-804 | T-807, T-812 a T-814, T-819 |
| RA-805 | T-820, T-821 |

## Evidencia mínima por tarea

| Tarea | Condición de terminado y evidencia |
|---|---|
| T-801 | Auditorías inicial y final guardadas; cero hallazgos críticos o importantes abiertos. |
| T-802 | Rama, HEAD, remoto y estado verificables en ambos repositorios; cambios previos clasificados y capacidad de crear commits sin reescribir historial. |
| T-803 | Comandos, versiones, salidas y códigos de retorno de builds/pruebas; fallos preexistentes separados de los introducidos. |
| T-804 | Matriz AS-IS → TO-BE con modelos, DTO, rutas, consumidores, archivos exactos y lista cerrada de bloqueadores. |
| T-805 | Modelo/DTO/adaptador compatibles y pruebas que conservan consumidores de `dateRangeId`. |
| T-806 | Respaldo identificado, dry-run, conteos antes/después, inválidos reportados y segunda ejecución sin cambios adicionales. |
| T-807 | Configuración y semilla versionadas, marca `simulated`, invariantes documentadas y dos ejecuciones equivalentes. |
| T-807A | Pruebas de cursor, orden, límites, filtros, búsqueda, lote y resúmenes; builds de backend/frontend; verificación en navegador de scroll, filtros, retorno desde detalle y carga bajo demanda; sin solicitudes de colecciones completas en Reservas/Turistas. |
| T-808 | Router, controlador, servicio, repositorio/tipos y esquema uniforme de respuesta/error con pruebas de integración. |
| T-809 | Casos calculados manualmente y pruebas automáticas para turistas, reservas, ingresos, pagos, capacidad, cupos y ocupación. |
| T-810 | Endpoints y pruebas para filtros, periodos, ritmo y tendencias por salida; anticipación y comparaciones quedan pendientes y no se declaran implementadas. |
| T-811 | Prueba negativa de PII y evidencia de que el frontend consume agregados, no colecciones completas para recalcular. |
| T-812 | Dataset versionado por `departure_id`/`cutoff_date` y prueba que falla si se usa información posterior al corte. |
| T-813 | Línea base y candidatos evaluados cronológicamente con MAE por horizonte y configuración reproducible. |
| T-814 | Contratos y pruebas de predicción, métricas, versión, advertencias y estados de insuficiencia/vencimiento. |
| T-815 | Tipos y cliente sin `any` en el contrato público, con pruebas de respuesta exitosa y errores controlados. |
| T-816 | Vista integrada verificada con datos, vacío y filtros; build del frontend exitoso. |
| T-817 | Tendencias/detalle verificados con predicción válida, insuficiente y vencida; etiquetas y navegación por teclado básicas. |
| T-818 | Lista de recorridos y resultados de autenticación, rol, reservas, turistas, pagos y paquetes dentro del alcance probado. |
| T-819 | Evidencia reproducible para baja demanda, alta ocupación, sin reservas, capacidad inválida, historia insuficiente y modelo vencido. |
| T-820 | Matriz requisito–archivo–prueba–commit y estados CAM actualizados solo donde la evidencia lo permita. |
| T-821 | Auditoría integral final aprobada y pendientes residuales explícitos. |

