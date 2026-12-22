# Evidencia T-1305 — Nombres visibles y formatos temporales

## Comprobación de nombres

El autor confirmó en la aplicación levantada que “simulado” ya no aparece en ninguna superficie visible. Esta comprobación se registra como revisión del autor, no como validación empresarial externa.

## Cambios de presentación

- Los campos `Salida desde` y `Salida hasta` muestran y explican el formato `dd/mm/aaaa`.
- Se validan estructura, día, mes, año y orden del periodo antes de consultar.
- El frontend convierte la fecha local a `aaaa-mm-dd` únicamente al construir la petición, sin cambiar el contrato de la API.
- Los filtros activos conservan la fecha local comprensible.
- `Actualizado` fue sustituido por `Consulta generada el`, con hora de Bolivia y la aclaración visible de que ese instante no representa la fecha de las salidas.
- El detalle histórico mantiene `Salida histórica`, corte en la salida y supresión de acciones vigentes, implementados en T-1302.

## Pruebas dirigidas

Dos archivos aprobaron 9/9 pruebas. Se comprobaron conversión local–API, periodo incompleto, fecha inexistente, orden, encabezado de generación, aclaración temporal y tratamiento histórico.

No se ejecutó build; permanece reservado para T-1310. No se modificaron backend, base de datos, cálculos, contratos, opacidad ni fondo.

