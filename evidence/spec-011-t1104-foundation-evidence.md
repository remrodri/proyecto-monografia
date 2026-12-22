# Evidencia — SPEC 011 / T-1104

## Implementación

La pantalla principal de Analítica fue adaptada para público no técnico:

- introducción sobre finalidad y responsabilidad humana;
- ocho tarjetas con nombres y explicaciones cotidianas;
- ayudas enfocables, compatibles con interacción táctil y sin etiqueta de “fórmula”;
- fechas denominadas “Salida desde” y “Salida hasta”;
- filtros ordenados como periodo → destino → paquete turístico → salida;
- paquetes limitados al destino y salidas limitadas al paquete y periodo;
- limpieza automática de niveles inferiores al cambiar destino, paquete o periodo;
- mensajes cuando faltan pasos u opciones compatibles;
- errores normalizados sin mostrar el mensaje interno recibido;
- tabla sin referencias a “backend”, identificadores como nombres ni estados técnicos crudos;
- advertencias convertidas a título, explicación y acción.

## Pruebas

- Pruebas de la pantalla principal: 5/5.
- Pruebas del diccionario: 8/8.
- Regresión frontend final: 12 archivos y 52/52 pruebas aprobadas.
- Build final: aprobado con código 0.
- ESLint dirigido final: 0 errores y 0 advertencias.

La advertencia preexistente del empaquetador sobre el tamaño del bundle no fue introducida por T-1104 y permanece fuera de alcance.

## Limitaciones

- No se modificó el detalle de tendencia y predicción; corresponde a T-1105.
- No se añadió la recomendación por cupo mínimo; faltan el campo, fecha límite y umbrales definidos para T-1106.
- La herramienta de navegador integrada no pudo inicializarse durante T-1101; T-1104 cuenta con pruebas de componentes, pero la verificación visual y táctil real permanece para T-1107.

