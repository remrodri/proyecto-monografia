# Auditoría inicial T-1202 — 2026-11-23

## Dictamen inicial

La evolución era compatible y las fórmulas reproducían el contrato, pero se encontraron dos hallazgos importantes de integridad antes del cierre.

## Hallazgos

### I-01 — Mínimo operativo entero no protegido en persistencia

La API rechazaba decimales, pero el esquema de MongoDB solo exigía un valor mayor o igual a uno. Una escritura interna podía persistir un mínimo fraccionario y quebrar RT-1205.

**Corrección:** se añadió validación de entero positivo también en el esquema de persistencia y una prueba de contrato que rechaza `8.5`.

### I-02 — Fecha de actualización controlada por el cliente

El DTO aceptaba `updatedAt` y el servicio lo conservaba, permitiendo registrar una fecha arbitraria como si fuera trazabilidad del servidor.

**Corrección:** creación y actualización reemplazan el valor recibido por la fecha actual del servidor; la prueba envía una fecha antigua y verifica que no se conserve.

## Comprobaciones sin hallazgo

- El cálculo usa techo matemático para el mínimo económico.
- El mínimo operativo solo eleva el mínimo final.
- Margen no positivo y capacidad insuficiente tienen estados explícitos.
- La secuencia temporal se valida después de normalizar fechas legadas.
- Los registros sin plan conservan compatibilidad sin valores inventados.

## Estado

Hallazgos corregidos; procede auditoría final y regresión completa.
