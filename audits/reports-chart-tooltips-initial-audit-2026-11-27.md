# Auditoría inicial de ayudas visuales en Reportes

**Fecha:** 2026-11-27  
**Etapa:** Auditoría inicial de solo lectura  
**Alcance:** paquetes vendidos por vendedor, experiencia de guías por destino y tendencia de reservas

## Hallazgos

### IMPORTANTE 01 Imágenes relativas sin normalización

Los gráficos recibían rutas relativas de imágenes, pero las enviaban directamente al navegador. Esto impedía mostrar fotografías almacenadas por el backend.

**Corrección aplicada:** el rostro del vendedor y las imágenes de destinos utilizan el constructor común de direcciones y conservan un avatar de respaldo.

### IMPORTANTE 02 Activador incompatible dentro del gráfico de tendencia

La ayuda de la tendencia utilizaba un elemento HTML dentro del SVG. El contenido existía, pero el activador no respondía de forma confiable.

**Corrección aplicada:** el activador se convirtió en un grupo SVG válido y se añadieron puntos visibles durante la interacción.

### MENOR 01 Nombres de destinos invadían barras vecinas

Los nombres se centraban sin límite de ancho y podían extenderse fuera de su segmento.

**Corrección aplicada:** la etiqueta queda limitada al ancho de su segmento mediante elipsis; la ayuda conserva imagen, nombre completo y cantidad de viajes.

### MENOR 02 Estado derivado almacenado mediante efectos

Los gráficos intervenidos guardaban datos derivados en estado mediante efectos síncronos, lo que generaba errores del lint actual.

**Corrección aplicada:** los datos se derivan con memoización sin alterar fórmulas ni valores.

## Decisiones confirmadas por el autor

- Paquetes vendidos muestra el rostro del vendedor.
- Experiencia de guías muestra la imagen del destino, no la del guía.
- El nombre del guía no se repite dentro de la ayuda porque ya aparece en la fila.
- La tendencia informa fecha y reservas registradas.

## Dictamen inicial

Los cuatro hallazgos fueron corregidos y deben pasar por pruebas dirigidas, lint y auditoría final.
