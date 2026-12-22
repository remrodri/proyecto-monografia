# Evidencia — T-805 evolución compatible de `Date_Ranges`

## Alcance

Implementación de T-805 de la SPEC 008: evolución aditiva de `Date_Ranges` con inicio, fin, capacidad positiva, procedencia y timestamps, conservando `dates`, `dateRangeId` y las rutas vigentes. Relación: RT-801, RT-802 y RT-803.

No se ejecutó migración (T-806), no se generaron datos simulados (T-807), no se creó el módulo analytics (T-808) y no se modificó autenticación ni SPEC 007.

## Decisiones de contrato aplicadas

- `dates` se conserva como campo legado y sigue en las respuestas.
- Las escrituras nuevas exigen `capacity` entera positiva; no se infiere ni se asigna por defecto.
- `startDate` y `endDate` se derivan de `dates` con parser estricto `DD-MM-YYYY`; también se acepta el par explícito y se derivan las fechas legadas.
- Los límites inconsistentes, invertidos o con fechas imposibles se rechazan con `400`.
- Los documentos legados se proyectan con límites derivados, `dataOrigin: "legacy"` y capacidad ausente.
- El canon de reservas es `pending/confirmed/cancelled/completed`; `paid` no se usa en los tipos frontend.

### Compatibilidad de estado legado

El límite de entrada del frontend normaliza el alias histórico `paid` a
`confirmed` antes de construir `BookingType`. Los cuatro estados canónicos se
conservan sin cambios y los valores ausentes o desconocidos mantienen el valor
seguro preexistente `pending`. La prueba
`src/features/booking/test/normalizeBookingStatus.test.ts` cubre el alias, los
estados canónicos y el fallback.

## Cambios implementados

### Backend

- Nuevo adaptador puro `src/modules/dateRange/domain/dateRangeNormalization.ts`.
- Campos nuevos en `IDateRange` y `DateRangeModel`, con validación de capacidad positiva.
- DTO de creación y actualización con fechas estrictas, capacidad, procedencia y verificación de límites.
- `DateRangeVo.fromDocument` proyecta los campos nuevos y conserva identidad, estado, guías y paquete.
- El servicio normaliza creación y actualización antes de persistir.
- La creación de paquetes propaga la capacidad explícita a cada salida.
- Pruebas nuevas: `tests/dateRange/dateRangeNormalization.test.ts` y `tests/dateRange/dateRangeContract.test.ts`.

### Frontend

- `DateRangeType` incorpora límites, capacidad, procedencia y timestamps.
- `BookingType` y `BookingCreatedResponse` usan el estado canónico.
- Los formularios de creación de paquete y de gestión de salidas exigen capacidad positiva al crear y permiten conservarla ausente al editar registros legados.
- Las tarjetas de salida muestran la capacidad o el estado pendiente.
- Prueba nueva: `src/features/tourPackage/test/dateRangeCapacity.test.ts`.

## Verificación ejecutada

| Componente | Comando | Resultado |
|---|---|---|
| Backend | `npm run build` | Exit 0; compilación TypeScript sin errores. |
| Backend | `npm test -- --runInBand` | Exit 0; 4 suites y 13 pruebas aprobadas. |
| Frontend | `npm run build` | Exit 0; 13 719 módulos transformados y advertencia preexistente de bundle mayor a 500 kB. |
| Frontend | `npm test -- --run` | Exit 0; 2 archivos y 6 pruebas aprobadas. |

## Casos cubiertos

- Parseo de fechas válidas, año bisiesto y fechas imposibles.
- Derivación de inicio/fin desde `dates` sin reordenar el arreglo legado.
- Construcción de `dates` desde límites explícitos.
- Rechazo de límites invertidos o inconsistentes con `dates`.
- Proyección de registros legados sin capacidad inventada.
- Creación por API con fechas legadas, capacidad, estado, paquete y timestamps.
- Actualización de `dates` con recálculo de límites.
- Rechazo de capacidad cero y de fechas imposibles con `400`.
- Conservación de una reserva que referencia `dateRangeId`.
- Validación frontend de capacidad en creación y edición, para paquetes y para el formulario de salidas.

## Compatibilidad y datos

- Las rutas `GET/POST/PUT /api/v1/date-range` mantienen sus contratos de respuesta y transportan los campos ampliados.
- `dateRangeId` no cambió de nombre ni de tipo; las respuestas conservan `id` y `tourPackageId`.
- No se modificaron ni migraron registros históricos.
- Los consumidores frontend de paquetes y salidas reciben campos opcionales, por lo que los registros sin capacidad siguen siendo legibles.

## Privacidad y seguridad

- No se añadieron PII, credenciales, tokens ni rutas de comprobantes.
- La evidencia no reproduce el token que la prueba heredada de autenticación imprime en consola.

## Estado

- T-805: `IMPLEMENTADO` y `PROBADO` en el alcance técnico de compatibilidad.
- No se declara `VALIDADO` a nivel empresarial ni se atribuyen resultados a una empresa real.

## Deuda observada fuera de alcance

- `DateRangeService.create` persiste el rango antes de verificar el paquete turístico; es deuda preexistente.
- La autenticación heredada imprime usuario y JWT en consola; su refactorización sigue diferida.
- La migración de capacidad y límites a los registros existentes corresponde a T-806.
