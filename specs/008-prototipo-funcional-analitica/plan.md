# Plan — SPEC 008

## Estado

`EJECUCIÓN Y AUDITORÍA FINAL T-801–T-821 COMPLETADAS` — 2026-11-23. El prototipo está implementado y probado técnicamente sobre datos simulados; no está validado empresarialmente.

## Resultado objetivo

Prototipo integrado que transforme datos transaccionales y simulados en indicadores descriptivos y estimaciones de turistas por salida, sin romper las funciones actuales.

## Superficie prevista de modificación

- Documentación: `specs/008-prototipo-funcional-analitica/`, `audits/`, `evidence/`, `docs/change-status.md` y `MEMORY.md`.
- Backend: `src/modules/dateRange/`, contratos estrictamente necesarios de `src/modules/booking/`, registro de rutas/DI, un nuevo `src/modules/analytics/`, scripts de migración/simulación y pruebas relacionadas.
- Frontend: un nuevo módulo o feature de analítica, su cliente/tipos, navegación/rutas y pruebas relacionadas.
- Persistencia: colecciones vinculadas con salidas, reservas, turistas, pagos y paquetes, únicamente mediante scripts versionados con dry-run.

T-804 deberá reemplazar estas superficies aproximadas por la lista exacta de consumidores y archivos antes del primer cambio funcional. Toda ampliación de alcance se registrará primero en esta spec o en el plan del bloque correspondiente.

## Fases

### 1. Contrato

Auditar spec, plan y tareas. No intervenir código hasta obtener auditoría final aprobada.

### 2. Línea base y estabilización

1. Aclarar el estado Git de ambos repositorios y preservar cambios existentes.
2. Ejecutar builds y pruebas; registrar fallos preexistentes.
3. Mapear modelos, DTO, rutas y consumidores reales.
4. Cerrar únicamente bloqueadores de datos e integración.
5. Auditar el bloque.

### 3. Salidas y simulación

1. Diseñar y ejecutar la evolución compatible de `Date_Ranges`.
2. Añadir fechas normalizadas, capacidad, estado y procedencia sin retirar campos usados.
3. Crear migración idempotente con dry-run y reporte de inválidos.
4. Crear generador ficticio con semilla e invariantes.
5. Probar integridad e idempotencia; auditar el bloque.

### 4. Corte vertical descriptivo

1. Crear módulo backend `analytics`.
2. Implementar resumen/detalle: turistas, reservas, ingresos, pagos, capacidad, cupos y ocupación.
3. Agregar tendencias y ritmo por salida. La anticipación adicional y las comparaciones entre salidas, paquetes, destinos o tipos quedan como ampliación futura fuera del corte implementado.
4. Aplicar filtros y metadatos comunes.
5. Probar fórmulas, cancelaciones, reservas multiturista y privacidad; auditar.

### 5. Corte vertical predictivo

1. Construir dataset por salida/corte sin fuga.
2. Implementar líneas base y modelos candidatos.
3. Evaluar cronológicamente por horizonte.
4. Registrar artefacto, versión, configuración y métricas.
5. Exponer predicción, métricas y suficiencia; auditar.

### 6. Frontend e integración

1. Crear cliente tipado.
2. Incorporar filtros, resumen, tendencias y detalle predictivo.
3. Implementar estados controlados y accesibilidad básica.
4. Ejecutar builds, contratos y recorrido integrado.
5. Probar regresión de flujos existentes; auditar.

### 7. Evidencia y cierre

1. Ejecutar escenarios de SPEC 004.
2. Actualizar CAM solo con evidencia real.
3. Registrar archivos, pruebas y commits.
4. Ejecutar auditoría integral final.
5. Reservar la actualización del manuscrito para una spec documental posterior.

## Pruebas mínimas

- Builds de backend y frontend.
- Unitarias de normalización y fórmulas.
- Integración de endpoints/filtros y ausencia de PII.
- Compatibilidad de reservas y rangos existentes.
- Idempotencia de migración y simulación.
- Detección de información posterior al corte.
- Comparación reproducible de línea base/modelo.
- Recorridos de carga, vacío, insuficiencia y error.

## Condiciones de detención

- No migrar si no existe respaldo/dry-run verificable.
- No cambiar contrato público sin identificar consumidores y adaptador.
- No publicar predicción si hay fuga, historia insuficiente o evaluación inválida.
- No avanzar de bloque con hallazgos críticos o importantes abiertos.
- No mezclar cambios de deuda general con commits del módulo.

## Evidencia por bloque

Cada bloque conservará plan de cambio, diff, comandos reproducibles, resultados de build/pruebas, auditoría inicial, correcciones y auditoría final.
