# Auditoría final — T-805 evolución compatible de `Date_Ranges`

## Alcance y modo

Segunda revisión independiente y de solo lectura de los diffs de backend y frontend, la evidencia `evidence/spec-008-t805-departure-contract.md` y las correcciones ordenadas por la auditoría inicial. Contraste con RT-801 a RT-803, la condición de terminado de T-805 y la matriz de T-804.

## Cierre de hallazgos

| Hallazgo | Evidencia de cierre | Estado |
|---|---|---|
| H-805-01 | `dateRangeCapacity.test.ts` cubre creación con capacidad válida, rechazo de cero/ausente y edición legada sin capacidad; Vitest aprueba 5 casos nuevos. | CERRADO |
| H-805-02 | La prueba de contrato verifica `state`, `tourPackageId` y presencia de `createdAt`/`updatedAt` en respuesta y documento persistido. | CERRADO |

## Puertas repetidas

- Diff final: 8 archivos backend modificados, 1 adaptador nuevo y 2 pruebas nuevas; 10 archivos frontend modificados y 1 prueba nueva. Todos dentro de la superficie planificada, salvo `BookingCreatedResponse.ts`, justificado previamente.
- Contrato: `dates` permanece; `id` y `tourPackageId` se conservan; `dateRangeId` no cambia.
- Normalización: fechas imposibles, límites invertidos y límites inconsistentes se rechazan con `400`.
- Capacidad: obligatoria y positiva en escrituras nuevas; nunca inferida; ausente en registros legados hasta T-806/T-807.
- Estados: canon `pending/confirmed/cancelled/completed`, sin `paid` en tipos nuevos.
- Timestamps: presentes en el modelo y expuestos por el VO.
- Pruebas: backend 4 suites / 13 pruebas aprobadas; frontend 2 archivos / 6 pruebas aprobadas.
- Builds: backend y frontend con exit 0; se conserva la advertencia preexistente de bundle grande.
- Datos: no se migraron ni alteraron registros históricos.
- Privacidad: no se añadieron PII, secretos ni comprobantes; la evidencia no reproduce tokens.
- Cambios preexistentes: no se revirtieron ni mezclaron.
- SPEC 007: sin cambios.

## Observaciones no bloqueantes

- Persistencia del rango antes de validar el paquete turístico: deuda preexistente.
- `console.log` de autenticación con usuario/JWT: deuda preexistente diferida por regla del proyecto.
- La migración de capacidad y límites corresponde a T-806.

## Dictamen

`AUDITORÍA FINAL APROBADA`. No quedan hallazgos críticos ni importantes abiertos. T-805 puede cerrarse y la siguiente tarea habilitada es T-806, sin ejecutarla en este bloque.
