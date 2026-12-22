# Evidencia — SPEC 011 / T-1103

## Resultado

Se implementó una capa centralizada de presentación para el módulo de Analítica. En este corte el catálogo queda disponible y probado; su consumo integral por las pantallas corresponde a T-1104 y T-1105.

## Archivos

- `tourOperatorReactMui/src/features/analytics/utils/analyticsPresentation.ts`.
- `tourOperatorReactMui/src/features/analytics/test/analyticsPresentation.test.ts`.

## Cobertura funcional

- Formatos compartidos de número, moneda boliviana, fecha UTC y porcentaje.
- Explicaciones cotidianas de los ocho indicadores generales.
- Presentación de cuatro estados predictivos no disponibles.
- Nombres legibles de cuatro métodos predictivos internos.
- Explicación del margen orientativo basado en error histórico, sin presentarlo como probabilidad.
- Traducción de `NO_DATA`, `NO_ACTIVITY`, `INSUFFICIENT_HISTORY`, `PARTIAL_WINDOW`, `PARTIAL_BUCKET`, `INVALID_BOOKING_DATE`, `EVENTS_AFTER_AS_OF`, `DEFAULT_WINDOW_TRUNCATED`, `INVALID_CAPACITY`, `OVERCAPACITY`, `OVERPAID`, `STALE_MODEL` y `EXPECTED_OVERCAPACITY`.
- Fallback que no expone códigos o detalles desconocidos.
- Conservación del conteo cuando una advertencia de capacidad o pagos lo contiene.
- Omisión visual de advertencias de procedencia ficticia conforme a SPEC 010.

## Pruebas

- Pruebas específicas iniciales: 7/7.
- Auditoría inicial: un hallazgo importante porque la advertencia MAE del backend no posee código prefijado.
- Corrección: detección explícita del mensaje MAE sin prefijo y prueba adicional.
- Pruebas específicas finales: 8/8.
- Regresión frontend final: 12 archivos, 51/51 pruebas aprobadas.
- Build final: aprobado con código de salida 0.
- ESLint dirigido sobre los dos archivos: 0 errores.

La advertencia preexistente del empaquetador sobre el tamaño del bundle permanece fuera del alcance de SPEC 011.

## Estado

T-1103 queda `IMPLEMENTADA` y `PROBADA` técnicamente. CAM-014 permanece parcialmente implementado porque las vistas todavía no consumen de forma integral el diccionario.

