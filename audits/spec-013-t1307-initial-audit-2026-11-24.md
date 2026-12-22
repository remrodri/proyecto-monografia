# Auditoría inicial — SPEC 013 T-1307

**Fecha:** 2026-11-24  
**Alcance:** escala, texto, ayudas, valores exactos y accesibilidad.

## Resultado inicial

La nueva escala elimina la superposición de decenas de números, conserva referencias suficientes y no altera los importes. La ayuda exacta dejó de depender de una tarjeta flotante propia. No se encontraron hallazgos críticos.

## Hallazgo importante

El contenedor se había declarado con `role="img"` y contenía botones para las barras. Algunos lectores de pantalla tratan los descendientes de una imagen como presentación, lo que podía impedir consultar los importes individuales.

## Corrección

El contenedor pasó a `role="group"` con descripción vinculada. Cada barra conserva botón, foco, nombre accesible y título exacto. La prueba exige ahora grupo descriptivo y cuatro controles accesibles en el caso de control.

