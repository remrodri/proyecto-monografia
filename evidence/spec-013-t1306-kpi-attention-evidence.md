# Evidencia T-1306 — KPI, estados y salidas prioritarias

## Jerarquía de indicadores

Permanecen visibles como indicadores principales: turistas confirmados, reservas vigentes, ocupación confirmada y cupos disponibles. Importe reservado, pagos, saldo y personas por reserva se conservan íntegros en `Información financiera secundaria`, cerrada inicialmente y accesible mediante acordeón.

## Estados y orden

El backend amplía de forma compatible cada salida con `attention`: prioridad, ciclo temporal, etiqueta, mínimo, faltantes, urgencia y fecha límite. Admite:

- `attention`, usado por la pantalla como `Atención primero`;
- `chronological`, conservado como comportamiento compatible y presentado como `Fecha más próxima`.

La prioridad implementa los ocho grupos congelados en T-1301. Las etiquetas no dependen solo del color: `Información económica incompleta`, `Decisión requerida`, `Revisión prioritaria`, `Acción comercial recomendada`, `Faltan N turistas`, `Mínimo alcanzado`, `Capacidad completa` y `Salida histórica`, además de estados inválidos.

## Carga acotada

La tabla solicita 20 filas por página y ofrece controles Anterior/Siguiente. La consulta de filtros conserva referencias ligeras, mientras la tabla administrativa no recibe cien salidas de una vez. El desplazamiento vertical interno heredado de la tabla fue retirado.

## Comprobaciones

- Frontend: 7/7 pruebas dirigidas.
- Tipado backend: aprobado sin emitir archivos.
- Tipado frontend: aprobado sin emitir archivos.
- Verificación directa contra MongoDB Docker: primera página 20; prioridades no decrecientes `0,1,2,2,2,3,3,4,4,4,5,5,5,5,5,5,5,5,6,7`; segunda página 20; duplicados 0.
- La suite Jest backend no inició por la restricción ya registrada de MongoDB temporal; la lógica se verificó directamente con repositorio y servicio reales.

No se ejecutaron builds. No se modificaron fórmulas económicas, autenticación, roles, opacidad ni fondo.

