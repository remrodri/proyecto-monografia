# Evidencia T-816 — Resumen y filtros

- Fecha: 2026-11-23.
- Estado: `IMPLEMENTADA` y `PROBADA` técnicamente; no `VALIDADA` empresarialmente.
- Datos: ficticios y simulados.

## Vista implementada

La ruta protegida `/analytics` presenta una vista descriptiva integrada con:

- etiqueta persistente `DATOS SIMULADOS` y fecha de actualización;
- filtros por periodo de salida, paquete, destino y salida;
- acciones para aplicar y limpiar filtros;
- ocho tarjetas: turistas, reservas, tamaño medio de grupo, ocupación confirmada, ingreso reservado, pagos, saldo y cupos;
- ayuda textual de fórmula y unidades;
- tabla de salidas agregadas con fecha, paquete/destino, turistas, capacidad, ocupación y estado de capacidad;
- advertencias del backend;
- estados de carga, vacío y error recuperable.

El ingreso se describe como reservado y no como utilidad. Si la capacidad es inválida, la ocupación y los cupos se presentan como no calculables. La tabla utiliza una primera página de hasta 100 agregados, mientras los indicadores resumen el universo filtrado en backend.

## Filtros y catálogo

El periodo se valida antes de consultar: ambas fechas deben existir y `from <= to`. Los filtros aplicados permanecen visibles con nombres comprensibles.

La auditoría inicial detectó que las opciones se derivaban solo de la primera página. La corrección creó un catálogo paginado que recorre `/analytics/departures` en bloques de 100, deduplica paquetes y destinos y conserva un límite de seguridad de 20 páginas. Solo recibe agregados analíticos; no descarga reservas, turistas, pagos ni PII.

## Pruebas

- Específicas T-816: 5/5 (cuatro de componente y una de catálogo paginado).
- Bloque analítico afectado: 14/14.
- Frontend completo: 9 archivos, 32/32 pruebas.
- Build frontend: aprobado.
- ESLint dirigido: 0 errores; una advertencia preexistente de Fast Refresh en el contexto.
- `git diff --check`: sin errores; solo avisos locales LF/CRLF.

Las pruebas verifican datos, etiqueta simulada, tabla, advertencias, validación y envío de filtros, vacío, reintento y catálogo de dos páginas.

## Límites

- La herramienta de navegador integrada no pudo abrirse por un error local de recursos; no se declara verificación visual manual.
- La advertencia preexistente de tamaño del bundle permanece.
- T-817 no fue iniciada: no se muestran tendencias, gráficos, predicciones ni detalle.
- No se modificaron backend, autenticación, roles, SPEC 009 o flujos transaccionales.
- No hubo commit ni push durante la tarea.

