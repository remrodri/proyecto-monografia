# T-804 — Matriz de contratos AS-IS → TO-BE

## Alcance y método

Revisión estática de modelos, DTO, VO, repositorios, servicios, rutas y consumidores de backend/frontend; perfilado estructural no personal del dump BSON. La instancia Docker no estaba activa, por lo que la migración deberá repetir conteos sobre la base viva antes de escribir.

## Contratos AS-IS

| Área | AS-IS verificable | Consumidores/rutas | Riesgo analítico |
|---|---|---|---|
| Salida | `Date_Ranges`: `dates: string[]`, `state`, `guides`, `tourPackageId`, timestamps. Estados `pending/completed/cancelled`. | `GET/POST /api/v1/date-range`, `PUT /api/v1/date-range/:id`; paquetes incluyen rangos resueltos. | Fechas no ordenables como tiempo, sin capacidad y longitud variable. |
| Paquete | Referencia `dateRanges[]`, destino, tipo, duración, precio y estado. | `GET /api/v1/tour-package` hace una consulta por cada rango. | Sirve para dimensiones; el patrón N+1 es deuda, no bloqueador inicial. |
| Reserva | `touristsIds[]`, `dateRangeId`, `paymentIds[]`, `status`, `totalPrice`, `tourPackageId`, timestamps. Estados de esquema: `pending/confirmed/cancelled/completed`. | `/api/v1/bookings`; frontend descarga todas las reservas. | Una reserva no equivale a un turista; canceladas deben excluirse según indicador. |
| Tipo frontend de reserva | Declara `pending/paid/cancelled/completed`. | `BookingContext`, formularios y reportes. | `paid` no coincide con `confirmed`; puede ocultar estados reales. |
| Pago | `amount`, `paymentDate: string`, `bookingId: string`, método, referencias y timestamps. | `GET/POST /api/v1/payments`; frontend descarga todos. | Fechas heterogéneas y relaciones tipadas como texto; riesgo de sumar pagos de canceladas o duplicar. |
| Turista | PII y `bookingIds`; reserva conserva `touristsIds`. | Turistas y reservas. | Analytics debe usar solo conteos/IDs técnicos y nunca exponer PII. |
| Reportes | React deriva reservas por mes/destino/vendedor y acumulados usando colecciones completas. No excluye sistemáticamente canceladas. | `DashboardContext.tsx`. | Fórmulas dispersas, sin metadatos, filtros comunes ni trazabilidad backend. |
| Respuesta API | `{statusCode,message,data}`. | Tipo genérico `ApiResponse<T>` y servicios frontend. | Analytics necesita `meta/warnings` sin romper respuestas heredadas. |
| Acceso | Existe `authMiddleware`, pero las rutas revisadas de rangos, paquetes, reservas y pagos no lo aplican. | Axios usa cliente público para varios GET. | Analytics no debe depender de una refactorización global; protegerá su router específicamente. |
| Pruebas | Jest bloqueado por `nanoid` ESM; Vitest encuentra cinco archivos sin suites. | Comandos `npm test`. | Impide una regresión automatizada confiable del nuevo módulo. |

## Perfil del dump ficticio

| Colección | Conteo | Observación no personal |
|---|---:|---|
| `Date_Ranges` | 6 | Fechas `DD-MM-YYYY`; rangos de uno o dos días; 4 `pending`, 2 `completed`; sin capacidad. |
| `Bookings` | 26 | 25 `pending`, 1 `cancelled`; reservas de uno o dos turistas. |
| `Payments` | 32 | `paymentDate` mezcla `DD-MM-YYYY` y `DD/MM/YYYY`; `amount` es numérico. |
| `Tour_Packages` | 6 | Conservan referencias a rangos y dimensiones de destino/tipo. |

Los datos son ficticios y no demuestran desempeño empresarial. Los conteos sirven únicamente para diseñar migración y simulación.

## Contrato TO-BE compatible

| Área | TO-BE | Estrategia de compatibilidad |
|---|---|---|
| Salida | Añadir `startDate: Date`, `endDate: Date`, `capacity: number > 0`, `dataOrigin: legacy|simulated|manual`; conservar identidad, paquete, estado y timestamps. | Mantener `dates` como campo legado durante SPEC 008; los VO devolverán campos nuevos y `dates` hasta retirar consumidores en otra spec. |
| Creación/edición | Nuevas salidas exigirán fechas válidas, fin ≥ inicio y capacidad positiva. | DTO aceptará el contrato legado solo durante migración/adaptación; nuevas escrituras usarán el contrato normalizado. |
| Migración | Derivar inicio/fin de `dates`; capacidad vendrá de configuración explícita para datos ficticios, nunca de inferencia silenciosa. | Dry-run, respaldo, reporte de inválidos, marca `simulated`/`legacy` y ejecución idempotente. |
| Reserva | Canon canónico `pending/confirmed/cancelled/completed`. `paid` se tratará únicamente como alias legado de `confirmed`. | Normalizador analítico; corregir el tipo frontend sin alterar registros históricos automáticamente. |
| Turistas | Demanda = suma de `touristsIds.length` de reservas incluidas. | Nunca usar cantidad de reservas como cantidad de turistas. |
| Ingreso reservado | Suma de `totalPrice` de reservas no canceladas, con regla visible. | Separado de pagos registrados. |
| Pagos registrados | Suma de pagos vinculados a reservas incluidas; normalizar fecha de pago y evitar duplicados por `_id`. | `createdAt` queda como respaldo operativo, no sustitución silenciosa de una fecha inválida. |
| API analytics | Respuesta compatible ampliada: `{statusCode,message,data,meta,warnings?}`. | No modificar `ApiResponseBuilder` heredado; crear contrato específico o extensión opcional para analytics. |
| Frontend | Nuevo feature de planificación consume agregados tipados. | El dashboard heredado permanece hasta validar el reemplazo; no se usa como fuente de verdad analítica. |
| Seguridad | Router analytics con `authMiddleware` y guard específico para `administrador` y `operador de ventas`. | El guard resolverá el ObjectId de rol del JWT contra `Roles`; no se modificarán login, token ni rutas heredadas. |

## Contrato de identidad y acceso verificado

- El login firma en el JWT: `id`, datos de usuario, `firstLogin`, `role`, `ci` e `imagePath`; `role` es el ObjectId, no el nombre.
- `authMiddleware` valida Bearer JWT y coloca el payload en `req.user`, pero no autoriza por rol.
- El dump ficticio contiene `administrador`, `operador de ventas` y `guia de turismo`.
- El frontend resuelve el ObjectId mediante `RoleContext`; administrador y operador entran al layout principal, que muestra Reportes, mientras guía usa el layout de guía.
- Decisión TO-BE: analytics será accesible para administrador y operador de ventas. El guía no tendrá acceso al módulo de planificación en SPEC 008.
- La autorización backend no usará ObjectId hardcodeados: el guard específico resolverá el rol por su nombre canónico o por configuración verificable.
- Aunque el JWT actual contiene datos personales, analytics no los propagará en respuestas ni registros. Cambiar el contenido del token queda fuera de alcance.

## Reglas de inclusión propuestas para implementar

1. Demanda vigente: `pending`, `confirmed`/`paid` legado y `completed`; excluir `cancelled`.
2. Demanda final para entrenamiento: turistas no cancelados al cierre de la salida; `completed` es el estado preferido, pero los datos simulados deberán garantizar cierres coherentes.
3. Reservas vigentes: cantidad de reservas incluidas, separada de turistas.
4. Ingreso reservado y pagos registrados se mostrarán como métricas distintas.
5. Toda serie usa fechas normalizadas y zona horaria/configuración declarada.
6. Las respuestas analíticas no incluyen datos personales ni rutas de comprobantes.

## Consumidores que condicionan T-805

### Backend

- `src/modules/dateRange/`: modelo, interfaz, DTO, VO, repositorio, servicio y controlador.
- `src/modules/tourPackage/`: creación transaccional y VO con rangos resueltos.
- `src/modules/booking/`: `dateRangeId`, turistas, estados, pagos y timestamps.
- `src/modules/payment/`: fechas, montos y vínculo a reserva.
- `src/shared/setupDI.ts` y `src/modules/apiRouter.ts`: registro futuro de analytics.

### Frontend

- `src/features/tourPackage/types/DateRangeType.ts`.
- Los dos servicios de rango existentes: `features/dateRange/service` y `features/tourPackage/service`.
- `DateRangeContext`, `TourPackageContext`, formularios de paquetes/reservas y vistas de guía.
- `BookingType`, `BookingContext` y `DashboardContext`.
- `axiosConfig` y `ApiResponse<T>`.

## Lista cerrada de bloqueadores

| ID | Bloqueador | Acción mínima autorizada | Momento |
|---|---|---|---|
| BL-01 | Jest no puede importar `nanoid` ESM al cargar la aplicación. | Sustituir la generación de código por una alternativa compatible ya disponible o aislarla detrás de un adaptador; añadir prueba. | Antes de pruebas de integración backend. |
| BL-02 | Vitest falla por cinco archivos de prueba totalmente comentados. | Excluir explícitamente esos archivos heredados o convertir solo los válidos; las pruebas nuevas usarán una convención ejecutable. | Antes de pruebas frontend nuevas. |
| BL-03 | Salidas sin fechas normalizadas ni capacidad. | Evolución aditiva compatible, validación y migración idempotente. | T-805/T-806. |
| BL-04 | Estado `paid` del tipo frontend contradice `confirmed` del backend. | Canonizar a `confirmed` y aceptar `paid` únicamente en normalización legado. | T-805 y contratos analytics. |
| BL-05 | Fechas de pago usan dos separadores. | Parser estricto controlado, reporte de inválidos y fecha normalizada derivada. | T-806/T-807. |
| BL-06 | No existe capa analítica backend. | Crear módulo nuevo sin reemplazar inicialmente el dashboard heredado. | T-808. |
| BL-07 | Existe autenticación, pero no autorización backend reutilizable por rol. | Crear un guard limitado al router analytics que permita `administrador` y `operador de ventas`, sin modificar login o rutas heredadas. | T-808, antes de exponer endpoints. |

No se consideran bloqueadores: bundle grande, patrón N+1 de paquetes, comentarios/código muerto, nombres mixtos, refactor global de auth, cancelación o deuda visual no relacionada.

## Superficie exacta autorizada para el siguiente bloque

La lista siguiente congela los candidatos iniciales. No obliga a modificarlos todos. Cualquier archivo adicional deberá justificarse primero en el plan del bloque.

### Estabilización de pruebas

- Backend: `src/modules/booking/service/BookingService.ts` y una prueba nueva focalizada; `jest.config.ts` solo si la sustitución aislada no basta.
- Frontend: `vite.config.ts` o la configuración Vitest vigente y los cinco archivos heredados detectados: `src/features/booking/test/bookingService.test.ts`, `src/features/touristDestination/tests/touristDestinationService.test.ts`, `src/features/tourPackage/test/tourPackageService.test.ts`, `src/features/tourType/tests/tourTypeService.test.ts` y `src/features/userManagement/tests/userService.test.ts`.

### T-805 — Backend

- `src/modules/dateRange/model/DateRangeModel.ts`
- `src/modules/dateRange/model/IDateRange.ts`
- `src/modules/dateRange/dto/DateRangeDto.ts`
- `src/modules/dateRange/dto/UpdateDateRangeDto.ts`
- `src/modules/dateRange/vo/DateRangeVo.ts`
- `src/modules/dateRange/service/DateRangeService.ts`
- `src/modules/dateRange/service/IDateRangeService.ts`
- `src/modules/tourPackage/dto/TourPackageDto.ts`
- `src/modules/tourPackage/dto/UpdateTourPackageDto.ts`
- `src/modules/tourPackage/service/TourPackageService.ts`
- VO de paquete que incluyen `DateRangeVo`, únicamente si TypeScript exige ajuste.
- Pruebas nuevas del contrato de salida bajo `tests/` o junto al módulo según la convención elegida.

El repositorio/controlador/router de rangos se consultarán, pero no requieren cambio mientras sigan transportando los DTO y VO ampliados.

### T-805 — Frontend

- `src/features/tourPackage/types/DateRangeType.ts`
- `src/features/booking/types/BookingType.ts`
- `src/features/tourPackage/components/tourPackageForm/dateSelector/DateSelectorContainer.tsx`
- `src/features/tourPackage/components/tourPackageForm/dateSelector/DateSelector.tsx`
- `src/features/tourPackage/components/tourPackageForm/dateSelector/card/DateSelectorCard.tsx`
- `src/features/tourPackage/components/tourPackageForm/validation/tourPackageSchema.ts`
- `src/features/tourPackage/components/DateManager/DateSelectorForm/DateSelectorFormContainer.tsx`
- `src/features/tourPackage/components/DateManager/DateSelectorForm/DateSelectorForm.tsx`
- `src/features/tourPackage/components/DateManager/DateSelectorForm/validation/dateRangeSchema.ts`
- `src/features/dateRange/service/DateRangeService.ts` y `src/features/tourPackage/service/DateRangeService.ts` solo si cambia el payload.
- `DateRangeContext.tsx` y `TourPackageContext.tsx` solo si la adaptación no puede resolverse en tipos/formularios.

### Solo consulta durante T-805

- Modelos/servicios de booking y payment, `DashboardContext.tsx`, `apiRouter.ts`, `setupDI.ts`, `authMiddleware.ts`, login, `RoleContext` y `MainDrawer`.
- El nuevo módulo analytics, su router y su guard se crearán recién en T-808.

## Decisiones y pendientes

- La migración debe ejecutarse primero en dry-run sobre el dump y después, con Docker activo, sobre la base viva respaldada.
- La capacidad de los seis registros ficticios no se inventará dentro del código: será un parámetro de configuración documentado para el conjunto simulado.
- El modelo predictivo requerirá mucha más historia simulada; los 6 rangos actuales no son suficientes.
- SPEC 007/OKR no interviene en ninguna decisión de T-804.

## Conclusión

La arquitectura actual permite una evolución aditiva. Los seis bloqueadores delimitan todo lo que debe corregirse antes o durante los siguientes bloques; cualquier corrección adicional requerirá ampliar primero la spec.
