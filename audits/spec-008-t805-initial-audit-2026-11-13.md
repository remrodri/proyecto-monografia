# Auditoría inicial — T-805 evolución compatible de `Date_Ranges`

## Alcance y modo

Auditoría de solo lectura del diff de T-805 en `tourOperatorExpress` y `tourOperatorReactMui`, contrastado con RT-801 a RT-803, la condición de terminado de T-805, la matriz AS-IS → TO-BE de T-804 y el plan de bloque `evidence/spec-008-t805-change-plan.md`.

## Resultado general

La evolución es aditiva: `dates` se conserva, se añaden `startDate`, `endDate`, `capacity`, `dataOrigin` y timestamps; las escrituras nuevas exigen capacidad positiva; los registros legados se proyectan sin inventar capacidad y las reservas mantienen `dateRangeId`. No se modificaron autenticación, rutas heredadas, migración ni SPEC 007.

## Hallazgos

### H-805-01 — MENOR — Reglas de capacidad del formulario de salidas sin prueba automatizada

`dateRangeSchema` es una superficie modificada de T-805: exige capacidad al crear, la mantiene opcional al editar y rechaza valores no positivos. La única prueba frontend nueva valida `tourPackageSchema`; no cubre ese esquema.

**Corrección requerida:** añadir casos para creación con capacidad válida, creación sin capacidad o con cero, y edición de un rango legado sin capacidad.

### H-805-02 — MENOR — Cobertura incompleta de campos exigidos por RT-802

La prueba de contrato verifica identidad, fechas, capacidad, procedencia y resolución por `dateRangeId`, pero no comprueba `state`, `tourPackageId` ni los timestamps que RT-802 enumera.

**Corrección requerida:** ampliar la prueba de creación para verificar estado, paquete y presencia de `createdAt`/`updatedAt` en la respuesta y en el documento persistido.

## Aspectos aprobados

- `dates` permanece como campo legado y las rutas `GET/POST/PUT` siguen operativas.
- El adaptador rechaza fechas imposibles, límites invertidos y límites inconsistentes con `dates`.
- Las escrituras nuevas no infieren capacidad; la capacidad legada queda ausente hasta T-806/T-807.
- Los documentos legados se proyectan con inicio/fin derivados y `dataOrigin: legacy`.
- El canon `pending/confirmed/cancelled/completed` sustituye a `paid` en los tipos frontend.
- Builds y pruebas ejecutados: backend y frontend compilan; las pruebas existentes y las nuevas aprueban.
- No se expusieron secretos, PII ni comprobantes en el código o la evidencia revisada.
- Los cambios preexistentes de los repositorios no fueron revertidos ni mezclados.

## Observación fuera de alcance

`DateRangeService.create` persiste el rango antes de verificar el paquete turístico, por lo que una referencia inválida podría dejar un documento huérfano. Es deuda preexistente, no introducida por T-805 y no se corrige en este bloque.

## Dictamen

`REQUIERE CORRECCIÓN`. No hay hallazgos críticos ni importantes; H-805-01 y H-805-02 son menores y deben cerrarse antes de la auditoría final.
