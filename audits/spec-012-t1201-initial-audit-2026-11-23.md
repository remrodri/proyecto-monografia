# Auditoría inicial — T-1201

## Alcance

Revisión de costos requeridos, mínimo operativo, fecha límite, umbrales, predicción, precedencia y estados.

## Hallazgo

### IMPORTANTE — `createdAt` no basta para medir el tiempo disponible

Usar automáticamente la creación técnica de la salida como inicio del seguimiento puede producir ventanas inválidas en datos migrados, especialmente si la fecha falta o es posterior a la fecha límite.

**Corrección requerida:** incorporar `planningStartedAt`, exigir coherencia temporal y derivarlo de `createdAt` solo cuando sea válido; de lo contrario, dejar el plan pendiente de revisión.

## Dictamen

`AUDITADO CON UN HALLAZGO IMPORTANTE`.

