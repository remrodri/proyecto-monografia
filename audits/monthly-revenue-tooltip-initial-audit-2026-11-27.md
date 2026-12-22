# Auditoría inicial de la ayuda de recaudación mensual

**Fecha:** 2026-11-27  
**Etapa:** Auditoría inicial de solo lectura  
**Alcance:** gráfico `Recaudación total por mes`

## Cambio revisado

- Se retiró el atributo nativo `title` de cada barra.
- Se incorporó una ayuda controlada con fondo oscuro, borde, espaciado y flecha coherentes con las demás ayudas visuales.
- La ayuda presenta mes, destino y recaudación exacta.
- La etiqueta accesible de cada barra conserva la misma información.
- La interacción admite mouse, foco por teclado y toque.

## Comprobaciones

- No cambiaron importes, escala, colores, meses, destinos ni cálculos.
- El estado sin datos permanece intacto.
- La prueba específica aprobó 3/3 casos.
- La regresión dirigida de ayudas de Reportes aprobó 6/6 casos.
- El lint dirigido terminó sin errores y con dos advertencias preexistentes de actualización rápida.
- La comprobación de diferencias no detectó errores de espacios.

## Hallazgos

No se identificaron hallazgos críticos, importantes ni menores en el cambio.

## Dictamen inicial

La ayuda es coherente con el lenguaje visual de Reportes. No se requirieron correcciones posteriores a esta auditoría.
