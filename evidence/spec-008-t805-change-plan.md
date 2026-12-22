# Plan de bloque — T-805 evolución compatible de `Date_Ranges`

## Objetivo y alcance

Implementar exclusivamente T-805 de la SPEC 008: evolucionar `Date_Ranges` de forma aditiva y compatible para incorporar inicio, fin, capacidad positiva, procedencia y timestamps, conservando `dates`, `dateRangeId` y las rutas vigentes. Relación: RT-801, RT-802 y RT-803.

No se incluye migración de datos (T-806), simulación (T-807), módulo analytics (T-808), autenticación, SPEC 007 ni deuda no relacionada.

## Estado de partida

- Backend `feature/analitica-turistica`, HEAD `880620e`, árbol limpio.
- Frontend `feature/analitica-turistica`, HEAD `9b0aa76`, árbol limpio.
- Los cambios preexistentes registrados en la línea base ya fueron integrados por el autor; el estado actual no muestra modificaciones sin seguimiento.

## Decisiones de contrato

1. `dates` se conserva como campo legado y sigue siendo enviado y devuelto mientras existan consumidores.
2. Las escrituras nuevas exigen capacidad entera positiva; nunca se infiere ni se asigna por defecto.
3. `startDate` y `endDate` se derivan de `dates` con un parser estricto `DD-MM-YYYY`; también se aceptan explícitamente y, en ese caso, se deriva la lista de `dates`.
4. Toda respuesta de rango conserva `id` y `tourPackageId`, de modo que las reservas con `dateRangeId` siguen resolviendo.
5. Los documentos legados sin campos normalizados se proyectan con inicio/fin derivados, `dataOrigin` legado y capacidad ausente; la persistencia de la capacidad queda para T-806/T-807.
6. Canon de reservas: `pending`, `confirmed`, `cancelled`, `completed`; `paid` es solo alias legado de `confirmed` y no se usa en tipos nuevos del frontend.

## Archivos planificados

### Backend

- `src/modules/dateRange/domain/dateRangeNormalization.ts` (nuevo adaptador puro).
- `src/modules/dateRange/model/IDateRange.ts`.
- `src/modules/dateRange/model/DateRangeModel.ts`.
- `src/modules/dateRange/dto/DateRangeDto.ts`.
- `src/modules/dateRange/dto/UpdateDateRangeDto.ts`.
- `src/modules/dateRange/vo/DateRangeVo.ts`.
- `src/modules/dateRange/service/DateRangeService.ts`.
- `src/modules/tourPackage/dto/TourPackageDto.ts`.
- `src/modules/tourPackage/service/TourPackageService.ts`.
- `tests/dateRange/dateRangeNormalization.test.ts` (nuevo).
- `tests/dateRange/dateRangeContract.test.ts` (nuevo).

Archivos adicionales justificados: el adaptador concentra el parseo, la derivación de límites y la proyección a VO para evitar duplicación en servicio y controladores; las dos pruebas cubren fórmulas y compatibilidad de rutas/`dateRangeId`.

### Frontend

- `src/features/tourPackage/types/DateRangeType.ts`.
- `src/features/booking/types/BookingType.ts`.
- `src/features/booking/types/BookingCreatedResponse.ts` (justificado: es el tipo de respuesta de creación de reserva y también declara `paid`; debe alinearse al canon).
- `src/features/tourPackage/components/tourPackageForm/dateSelector/DateSelectorContainer.tsx`.
- `src/features/tourPackage/components/tourPackageForm/dateSelector/DateSelector.tsx`.
- `src/features/tourPackage/components/tourPackageForm/dateSelector/card/DateSelectorCard.tsx`.
- `src/features/tourPackage/components/tourPackageForm/validation/tourPackageSchema.ts`.
- `src/features/tourPackage/components/DateManager/DateSelectorForm/DateSelectorFormContainer.tsx`.
- `src/features/tourPackage/components/DateManager/DateSelectorForm/DateSelectorForm.tsx`.
- `src/features/tourPackage/components/DateManager/DateSelectorForm/validation/dateRangeSchema.ts`.
- `src/features/tourPackage/test/dateRangeCapacity.test.ts` (nuevo).

No se modifican contextos, servicios ni configuraciones salvo que el build lo exija; cualquier necesidad adicional se justifica antes de editar.

## Pruebas previstas

- Backend: `npm run build` y `npm test -- --runInBand`.
- Frontend: `npm run build` y `npm test -- --run`.
- Casos backend: fecha válida e inválida, derivación de límites, inicio mayor que fin, capacidad cero/negativa, creación por ruta con `dates` legado, lectura de documento legado y reserva con `dateRangeId`.
- Casos frontend: capacidad positiva aceptada y capacidad cero/negativa rechazada por el esquema de creación.

## Riesgos y detenciones

- Si el build exige cambios fuera de la superficie listada, detenerse y justificar antes de ampliar.
- Si la prueba de integración requiere Docker o datos reales, usar solo `mongodb-memory-server` y datos ficticios.
- No migrar datos, no alterar registros históricos y no ejecutar commit ni push.
- No declarar implementación probada si algún comando falla por causas atribuibles a este cambio.
