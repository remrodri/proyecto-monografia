# Plan de bloque — T-806 migración idempotente de `Date_Ranges`

## Objetivo y trazabilidad

Implementar exclusivamente T-806 de la SPEC 008 para normalizar los seis
documentos legados de `Date_Ranges` mediante un script versionado, auditable e
idempotente. Relación: RT-802, RT-803, RT-815 y RT-816.

## Estado de partida verificado

- MongoDB local se ejecuta en Docker y publica `127.0.0.1:27017`.
- `tourOperatorAPIDB.Date_Ranges` contiene 6 documentos.
- 0 documentos poseen `startDate`, `capacity` o `dataOrigin` persistidos.
- Los seis documentos conservan `dates` válidas en formato `DD-MM-YYYY` y
  timestamps existentes.
- El backend contiene cambios no confirmados de T-805 que deben preservarse.

## Alcance

1. Crear un migrador de backend con modo `dry-run` por defecto y `--apply`
   explícito.
2. Derivar `startDate` y `endDate` mediante el normalizador aprobado en T-805.
3. Asignar capacidad desde una configuración versionada por `dateRangeId`;
   nunca inferirla desde reservas, duración, paquete u otro campo.
4. Marcar los documentos migrados con `dataOrigin: legacy`, porque proceden del
   conjunto heredado. La capacidad configurada se documenta como ficticia.
5. Preservar `_id`, `dates`, `tourPackageId`, `state`, `guides`, `createdAt` y
   `updatedAt`.
6. Emitir conteos antes/después, cambios previstos/aplicados, documentos ya
   normalizados e inválidos con causa, sin PII.
7. Exigir un respaldo fresco verificable antes de admitir `--apply`.
8. Probar que una segunda ejecución no produce cambios adicionales.

## Decisión de capacidad ficticia

La configuración inicial asignará una capacidad explícita de 20 turistas a
cada una de las seis salidas legadas. El valor es una decisión de simulación
para el prototipo, no una estimación de capacidad real ni un resultado derivado
de los datos históricos. T-807 podrá generar variación controlada para el
dataset simulado posterior sin reescribir silenciosamente esta migración.

## Archivos previstos

### Backend

- `src/database/migrations/dateRangeMigrationConfig.ts`.
- `src/database/migrations/dateRangeMigration.ts`.
- `src/database/migrations/runDateRangeMigration.ts`.
- `tests/dateRange/dateRangeMigration.test.ts`.
- `package.json`, únicamente para comandos reproducibles.
- `.gitignore`, únicamente para excluir respaldos locales de ejecución.

### Evidencia

- `evidence/spec-008-t806-migration-evidence.md`.
- `audits/spec-008-t806-initial-audit-2026-11-13.md`.
- Auditoría final posterior a cualquier corrección.

## Pruebas y comandos

- Backend: `npm run build`.
- Backend: `npm test -- --runInBand`.
- Dry-run contra MongoDB local, sin escrituras.
- Respaldo fresco de `tourOperatorAPIDB` antes de aplicar.
- Aplicación explícita contra la base ficticia local respaldada.
- Segundo dry-run y segunda aplicación para demostrar cero cambios.
- Conteos y muestreo estructural sin PII antes/después.

## Condiciones de detención

- No aplicar si falta el respaldo fresco o no contiene `Date_Ranges`.
- No aplicar si aparece una fecha inválida, falta capacidad configurada, la
  capacidad no es entera positiva o existen IDs inesperados.
- No aplicar si el dry-run prevé modificar más o menos de los documentos
  esperados.
- No modificar reservas, pagos, turistas, paquetes, autenticación ni SPEC 007.
- No ejecutar commit, push, despliegue ni migración fuera de la base local
  ficticia sin una autorización distinta.

## Criterios de aceptación

- El dry-run informa 6 migrables y 0 inválidos sin alterar la base.
- Existe un respaldo fresco recuperable previo a la escritura.
- Tras aplicar, los 6 documentos poseen límites temporales, capacidad positiva
  explícita y procedencia, conservando identidad y campos legados.
- La segunda aplicación informa 0 cambios.
- Build y pruebas terminan con código 0.
- Las auditorías inicial y final no dejan hallazgos críticos ni importantes.
