# Evidencia T-1307 — Gráfico mensual de recaudación

## Cambios

- `Recuadación total por mes` fue corregido a `Recaudación total por mes`.
- El eje vertical ya no genera una marca por cada Bs 1.000.
- Solo muestra `Bs 0` y el máximo redondeado y abreviado; por ejemplo, un valor máximo de Bs 39.000 produce una referencia superior de Bs 40 mil.
- El área conserva únicamente tres líneas guía: máximo, mitad y cero.
- Los meses usan abreviaturas de tres letras sin inclinación.
- Cada barra es alcanzable por teclado y expone mes, destino e importe monetario exacto mediante nombre accesible y ayuda del navegador.
- El contenedor se describe como grupo para no ocultar semánticamente sus controles.
- La ayuda flotante propia que podía cubrir otras barras fue retirada de este gráfico.
- Cuando todos los importes son cero se informa que no hay recaudación registrada para el año seleccionado.

## Comprobaciones

- 3/3 pruebas dirigidas aprobadas: máximo legible, abreviatura, importes exactos, cantidad de barras y estado sin datos.
- Tipado frontend aprobado sin emitir archivos.
- Búsqueda final sin `Recuadación`, `roundedMax` ni generación de guías por millares en esta superficie.

No se ejecutó build ni revisión visual multidispositivo; permanecen reservados para T-1310. No se modificaron datos, cálculos de recaudación, backend, opacidad ni fondo.

