# Auditoría inicial T-1205 — 2026-11-24

## Dictamen inicial

Las fórmulas y estados aprobaron 7/7 pruebas y los contratos descriptivo/predictivo no presentaron regresiones. Se detectó un hallazgo importante y uno menor.

## Hallazgos

### I-01 — Orquestación descriptiva/predictiva sin prueba de servicio

Las pruebas puras cubrían todos los estados, pero no demostraban que el servicio tomara turistas confirmados del agregado descriptivo y descartara una predicción no disponible en vez de convertirla en cero.

**Corrección:** añadir pruebas del servicio con repositorio controlado para predicción disponible y no disponible.

### M-01 — Advertencias duplicadas

El controlador concatenaba las advertencias predictivas y económicas, por lo que la declaración de datos ficticios podía aparecer más de una vez.

**Corrección:** deduplicar las advertencias conservando su orden.

## Comprobaciones sin hallazgo

- Endpoint aditivo; los contratos T-809/T-814 permanecen sin cambios.
- No se expone información personal ni desglose contable sensible.
- Ausencia o vencimiento de predicción produce `estimatedResult: null`.
- Urgencia y recomendaciones permanecen fuera de T-1205.
- Build aprobado; 41/41 pruebas afectadas aprobadas.

## Estado

Requiere corrección y regresión completa antes de auditoría final.
