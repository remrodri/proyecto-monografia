# Matriz de trazabilidad SPEC 008 — T-820

Fecha de conciliación: 2026-11-23  
Alcance: requisitos RT-801–RT-817, RA-801–RA-805 y cambios CAM-001–CAM-013.  
Estado global demostrado: prototipo funcional `IMPLEMENTADO` y `PROBADO` técnicamente sobre datos simulados; no `VALIDADO` empresarialmente.

## Convenciones

- `B:` backend `tourOperatorExpress`; `F:` frontend `tourOperatorReactMui`; `D:` documentación `proyecto-monografia`.
- Los hashes corresponden a commits publicados y verificados con `git show`; el nombre del commit no sustituye la inspección de sus archivos.
- `Doc.` indica requisito académico o evidencia sin cambio funcional propio. La carpeta documental no expone un worktree Git verificable localmente, por lo que no se inventa un hash documental.

## Requisito → archivo → prueba → commit → estado

| Requisito | Implementación/evidencia principal | Prueba o verificación | Commit publicado | Estado conciliado |
|---|---|---|---|---|
| RT-801 Compatibilidad | B: módulos `booking`, `tourist`, `dateRange`; F: contextos existentes | `bookingFeedContract`, `touristFeedContract`, `dateRangeContract`, T-818 | B `1d15ee9`, `52f7857`; F `dd6162f` | IMPLEMENTADO/PROBADO |
| RT-802 Salida | B: `DateRangeModel`, DTO/VO y normalización | `dateRangeContract`, `dateRangeMigration`, `dateRangeNormalization` | B `1d15ee9`; F `dd6162f` | IMPLEMENTADO/PROBADO |
| RT-803 Normalización | B: `dateRangeNormalization`; F: `normalizeBookingStatus` | normalización de fechas y alias `paid`→`confirmed` | B `1d15ee9`; F `dd6162f` | IMPLEMENTADO/PROBADO |
| RT-804 Simulación | B: `src/database/simulation/` | suites `simulationPlan/Apply/Backup`, evidencia T-807 | B `1d15ee9` | IMPLEMENTADO/PROBADO |
| RT-805 Backend analítico | B: `src/modules/analytics/` | suites descriptiva, tendencias, privacidad, predicción | B `a13cac6` a `05a805e` | IMPLEMENTADO/PROBADO |
| RT-806 API versionada | B: router/controlador/DTO/tipos analíticos; D: contrato API | `analyticsRouter`, `analyticsDescriptive`, `analyticsTrends`, `analyticsPredictionApi` | B `a13cac6`, `7bdf157`, `2ea647a`, `05a805e` | IMPLEMENTADO/PROBADO |
| RT-807 Indicadores | B: agregaciones/servicio; F: `AnalyticsFoundation` | T-809 cálculos manuales, `analyticsDescriptive`, `AnalyticsFoundation` | B `7bdf157`; F `b56c646` | IMPLEMENTADO/PROBADO |
| RT-808 Privacidad | B: respuestas agregadas/guardas; F: cliente analítico | `analyticsPrivacyPerformance`, T-811/T-818 | B `3544aa9`, `52f7857`; F `2c94667` | IMPLEMENTADO/PROBADO |
| RT-809 Temporalidad | B: dataset `departureId×cutoff` 30/14/7 | `analyticsPredictiveDataset`, hash T-812 | B `6a00eb8` | IMPLEMENTADO/PROBADO |
| RT-810 Evaluación | B: `PredictiveModelEvaluator` y artefacto | `analyticsPredictiveModel`, métricas T-813 | B `b46f3ad` | IMPLEMENTADO/PROBADO |
| RT-811 Contexto predictivo | B: `PredictiveAnalyticsService`; F: detalle | `analyticsPredictionApi`, `AnalyticsDepartureDetail` | B `05a805e`; F `21bd78c` | IMPLEMENTADO/PROBADO |
| RT-812 Estados | B: tipos/servicio predictivo; F: detalle | T-819 y pruebas de `no-data`, insuficiencia, capacidad y vencimiento | B `05a805e`; F `21bd78c` | IMPLEMENTADO/PROBADO |
| RT-813 UI | F: `AnalyticsFoundation`, `AnalyticsDepartureDetail` | pruebas de resumen/filtros/detalle; T-818 | F `b56c646`, `21bd78c` | IMPLEMENTADO/PROBADO |
| RT-814 Acceso | B: `analyticsRoleGuard`; F: `analyticsAccess`/ruta/menú | 401/403/200 y `analyticsAccess` | B `a13cac6`; F `2c94667` | IMPLEMENTADO/PROBADO |
| RT-815 Calidad | B/F: suites y builds | T-818: 129/129 B, 41/41 F; T-819: 45/45 y 9/9 específicos | B/F hasta `52f7857`/`21bd78c` | PROBADO |
| RT-816 Trazabilidad | D: evidencias/auditorías T-802–T-820 y esta matriz | inspección de rutas, pruebas y `git show` | Doc.; código B `52f7857`, F `21bd78c` | IMPLEMENTADO/PROBADO documentalmente |
| RT-817 Extensibilidad | contratos agregados/versionados sin entidades OKR | tipos/cliente T-815 y revisión de alcance | B `05a805e`; F `8871ccb` | IMPLEMENTADO/PROBADO |
| RA-801 Simulación explícita | B/F: `dataOrigin`, etiquetas UI; D: evidencias | T-807, T-812 y T-819 | B `1d15ee9`, `6a00eb8`; F `b56c646` | CUMPLIDO |
| RA-802 Diseño como alcance | D: constitución, SPEC 008/009 y estados CAM | auditorías documentales; lenguaje de prototipo | Doc. | CUMPLIDO; no validación empresarial |
| RA-803 Evidencia antes de estado | D: `audits/`, `evidence/`, `tasks.md` | auditorías finales T-805–T-819 | Doc.; commits técnicos trazados | CUMPLIDO |
| RA-804 Configuración y límites | D/B: semilla, `asOf`, hashes, métricas, ventanas y deudas | T-807, T-811–T-814, T-819 | B `1d15ee9`, `3544aa9`–`05a805e` | CUMPLIDO |
| RA-805 Incorporación documental controlada | D: SPEC 009 controla manuscrito nuevo; SPEC 008 preservada como evidencia | gobierno documental T-905–T-918 | Doc. | CUMPLIDO; actualización futura requiere spec documental |

## CAM → evidencia → estado

| CAM | Cambio | Tareas/archivos probatorios | Commit(s) técnico(s) | Estado conciliado |
|---|---|---|---|---|
| CAM-001 | Formalizar salida turística | T-805/T-809; `DateRangeModel`, contratos de salida | B `1d15ee9`, `7bdf157` | IMPLEMENTADO/PROBADO |
| CAM-002 | Capacidad por salida | T-805/T-806; modelo, migración y UI | B `1d15ee9`; F `dd6162f` | IMPLEMENTADO/PROBADO |
| CAM-003 | Fechas normalizadas | T-805/T-806; normalización/migración | B `1d15ee9`; F `dd6162f` | IMPLEMENTADO/PROBADO |
| CAM-004 | Estados/reglas de reserva | T-805/T-809; alias `paid`, exclusión `cancelled` | B `1d15ee9`, `7bdf157`; F `dd6162f` | IMPLEMENTADO/PROBADO |
| CAM-005 | Datos para planificación | capacidad, fechas, estado, origen, timestamps y cortes | B `1d15ee9`, `6a00eb8` | IMPLEMENTADO/PROBADO |
| CAM-006 | Histórico ficticio reproducible | T-807, simulación determinista/idempotente | B `1d15ee9` | IMPLEMENTADO/PROBADO |
| CAM-007 | Capa analítica backend | T-808–T-814; módulo completo | B `a13cac6`–`05a805e` | IMPLEMENTADO/PROBADO |
| CAM-008 | Indicadores de planificación | T-809/T-816; fórmulas backend y presentación | B `7bdf157`; F `b56c646` | IMPLEMENTADO/PROBADO |
| CAM-009 | Descriptiva, filtros y tendencias | T-809/T-810/T-816/T-817 | B `7bdf157`, `2ea647a`; F `b56c646`, `21bd78c` | IMPLEMENTADO/PROBADO |
| CAM-010 | Proceso/componente predictivo | T-812–T-814/T-817 | B `6a00eb8`, `b46f3ad`, `05a805e`; F `21bd78c` | IMPLEMENTADO/PROBADO |
| CAM-011 | Módulo analítico frontend | T-808/T-815–T-818 | F `2c94667`, `8871ccb`, `b56c646`, `21bd78c`; B `52f7857` para corrección T-818 | IMPLEMENTADO/PROBADO |
| CAM-012 | Estados vacíos/errores/insuficiencia | T-814/T-816/T-817/T-819 | B `05a805e`; F `b56c646`, `21bd78c` | IMPLEMENTADO/PROBADO |
| CAM-013 | Pruebas y validación técnica | T-818/T-819; regresión y seis escenarios | B `52f7857`; evidencia documental T-819 | IMPLEMENTADO/PROBADO técnicamente |

## Secuencia de commits técnicos verificada

| Bloque | Backend | Frontend |
|---|---|---|
| Estabilización/simulación T-805–T-807A | `1d15ee9` | `dd6162f` |
| Base analítica T-808 | `a13cac6` | `2c94667` |
| Descriptiva T-809 | `7bdf157` | sin cambio funcional adicional |
| Tendencias T-810 | `2ea647a` | sin cambio |
| Privacidad/rendimiento T-811 | `3544aa9` | sin cambio |
| Dataset T-812 | `6a00eb8` | sin cambio |
| Modelo T-813 | `b46f3ad` | sin cambio |
| Predicción API T-814 | `05a805e` | sin cambio |
| Cliente/estado T-815 | sin cambio | `8871ccb` |
| Resumen/filtros T-816 | sin cambio | `b56c646` |
| Tendencias/detalle T-817 | sin cambio | `21bd78c` |
| Regresión/privacidad login T-818 | `52f7857` | sin cambio |
| Escenarios T-819 | sin cambio funcional | sin cambio funcional |

## Pendientes deliberados

- No existe validación empresarial ni despliegue productivo.
- El manuscrito solo podrá incorporar la nueva evidencia técnica mediante la spec documental vigente correspondiente.
- T-821 debe realizar la auditoría integral final de SPEC 008.
- Deudas no bloqueantes preservadas: tamaño del paquete frontend, pruebas antiguas comentadas/excluidas, resumen por lote de DateManager y `COLLSCAN` raíz acotado en consultas analíticas sin filtro.
