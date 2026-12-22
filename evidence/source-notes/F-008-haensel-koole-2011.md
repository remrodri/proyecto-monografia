# Nota de fuente F-008

## Referencia

Haensel, A., & Koole, G. (2011). Booking horizon forecasting with dynamic updating: A case study of hotel reservation data. *International Journal of Forecasting, 27*(3), 942–960. https://doi.org/10.1016/j.ijforecast.2010.10.004

## Acceso y verificación

- Nivel de acceso: texto completo público aportado por uno de los autores en ResearchGate, revisado en HTML.
- Procedencia: página pública del artículo y metadatos cotejados con Vrije Universiteit Amsterdam. No se conserva copia local; el DOI y la procedencia permiten su recuperación mientras el acceso permanezca disponible.
- Fecha de revisión: 2026-11-10.
- Metadatos verificados: autores, año, título, revista, volumen, páginas y DOI.
- Tipo documental: estudio de caso predictivo con reservas reales.

## Propósito del estudio

Pronosticar la curva acumulada y las reservas esperadas por día del horizonte, actualizando dinámicamente el resto del pronóstico cuando aparecen nuevas reservas.

## Aportes utilizables

1. Formaliza el horizonte de reserva y distingue reservas diarias de curva acumulada.
2. Demuestra que observaciones tempranas pueden actualizar el pronóstico del resultado final.
3. Define el momento de predicción y utiliza solo información disponible hasta cada corte.
4. Compara pronósticos sin actualización con actualización por mínimos cuadrados penalizados y proporciones históricas.
5. Evalúa mediante MSE, MWRAE y error relativo total sobre instancias reservadas para evaluación.

## Evidencia metodológica relevante

- Datos: reservas reales de tres regiones, organizadas en seis conjuntos acumulados e individuales.
- Estructura: 155 instancias de producto y 28 días de horizonte; 130 instancias para análisis/estimación y 22 para evaluación, con separación temporal.
- Métodos: reducción por SVD, VAR y Holt-Winters; actualización PLS e histórica.
- Hallazgo: PLS mejoró generalmente el pronóstico y no fue significativamente perjudicial frente a no actualizar.

## Límites para esta monografía

- Caso hotelero y semanal; no corresponde a paquetes y salidas de una operadora.
- Asume independencia entre productos, aunque reconoce que la elección depende de alternativas.
- Es una fuente anterior al periodo principal, incluida como excepción metodológica fundacional.
- No determina la técnica que debe emplearse en el prototipo.

## Valoración de calidad y uso admisible

| Criterio | Puntuación | Justificación |
|---|---:|---|
| Autoridad y publicación | 2 | Revista internacional de pronóstico y DOI verificable |
| Pertinencia temática | 2 | Curvas de reserva, cortes temporales y actualización |
| Transparencia metodológica | 2 | Datos, partición, métodos y métricas descritos |
| Actualidad o vigencia | 1 | Antigua, pero fundacional y metodológicamente vigente |
| Correspondencia con la afirmación | 2 | Directa para horizonte y actualización, no para la unidad del proyecto |
| **Total** | **9/10** | |

**Uso admisible:** fundamentar curva de reserva, cortes temporales, actualización dinámica, partición temporal y evaluación.

**Uso no admisible:** trasladar sus métodos o resultados como rendimiento esperado de la aplicación.

## Ubicación prevista

- Capítulo II, sección 2.3.
- Objetivo OE-4 y diseño del momento de predicción.

## Decisión

Incluir como excepción anterior a 2015 por su aporte metodológico directo a curvas y actualización de reservas.
