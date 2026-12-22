# Nota de fuente F-006

## Referencia

Law, R., Li, G., Fong, D. K. C., & Han, X. (2019). Tourism demand forecasting: A deep learning approach. *Annals of Tourism Research, 75*, 410–423. https://doi.org/10.1016/j.annals.2019.01.014

## Acceso y verificación

- Nivel de acceso: texto completo.
- Procedencia: copia pública alojada en una biblioteca universitaria; contenido cotejado con la página editorial y repositorio institucional.
- Fecha de revisión: 2026-11-10.
- Metadatos verificados: autores, año, título, revista, volumen, páginas y DOI.
- Tipo documental: estudio predictivo aplicado.

## Propósito del estudio

Proponer un enfoque de deep learning para pronosticar llegadas mensuales a Macao y automatizar la selección de variables y rezagos procedentes de índices de intensidad de búsqueda.

## Aportes utilizables

1. Define un flujo de identificación de plataformas, recolección, entrenamiento e interpretación.
2. Integra LSTM y atención para relaciones temporales, variables influyentes y rezagos.
3. Compara el modelo contra naive, SVR, ANN, ARIMA y ARIMAX.
4. Utiliza validación walk-forward y RMSE, MAE y MAPE.
5. Evidencia la importancia de comparar con líneas base y de interpretar variables y rezagos.

## Evidencia metodológica relevante

- Objetivo: llegadas mensuales globales y desde China continental a Macao.
- Periodo: enero de 2011 a agosto de 2018; 92 observaciones mensuales.
- Predictores: 256 series de búsqueda de Google Trends y Baidu Index.
- Validación: avance mensual, repetido para pronósticos anuales entre 2013 y 2017.
- Resultado contextual: el modelo tuvo menor error que las líneas base en las tres métricas del caso estudiado.

## Límites para esta monografía

- Solo emplea indicadores de búsqueda y reconoce menos de 100 observaciones.
- Los resultados corresponden a llegadas agregadas a un destino, no turistas por salida.
- Las palabras clave y rezagos no se generalizan automáticamente a otros mercados.
- La complejidad del modelo puede no ser proporcional al volumen de datos simulados disponible.

## Valoración de calidad y uso admisible

| Criterio | Puntuación | Justificación |
|---|---:|---|
| Autoridad y publicación | 2 | Artículo arbitrado con DOI en revista especializada |
| Pertinencia temática | 2 | Pronóstico turístico, variables temporales y evaluación |
| Transparencia metodológica | 2 | Datos, periodo, variables, líneas base, validación y métricas descritos |
| Actualidad o vigencia | 1 | Método vigente como antecedente, aunque es de 2019 |
| Correspondencia con la afirmación | 2 | Directa para diseño de evaluación y uso de rezagos |
| **Total** | **9/10** | |

**Uso admisible:** ejemplificar modelado temporal, walk-forward, líneas base, métricas, rezagos e interpretabilidad.

**Uso no admisible:** justificar que deep learning sea la elección del proyecto o prometer su desempeño para turistas por salida.

## Ubicación prevista

- Capítulo II, sección 2.3.
- Objetivo OE-4.

## Decisión

Incluir como antecedente metodológico, con advertencia explícita sobre escala, unidad de análisis y transferibilidad.
