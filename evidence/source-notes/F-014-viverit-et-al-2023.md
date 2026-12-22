# Nota de fuente F-014

## Referencia

Viverit, L., Heo, C. Y., Pereira, L. N., & Tiana, G. (2023). Application of machine learning to cluster hotel booking curves for hotel demand forecasting. *International Journal of Hospitality Management, 111*, 103455. https://doi.org/10.1016/j.ijhm.2023.103455

## Acceso y verificación

- Nivel de acceso: texto completo, prepublicación de autor.
- Procedencia: repositorio institucional HES-SO; copia alternativa registrada por OpenAlex.
- Fecha de revisión: 2026-11-11.
- Metadatos verificados: autores, año, título, revista, volumen, artículo y DOI.
- Tipo documental: estudio empírico de pronóstico hotelero.

## Propósito del estudio

Proponer un enfoque que agrupa fechas de estancia según sus curvas históricas de reserva y aplica pronóstico pick-up aditivo dentro de cada grupo.

## Aportes utilizables

1. Trata la curva de reserva como trayectoria acumulada antes de la fecha de servicio.
2. Muestra que fechas distintas pueden presentar horizontes, ocupaciones y patrones de anticipación diferentes.
3. Evalúa pronósticos a 7, 14, 30 y 50 días antes de la llegada.
4. Compara el enfoque por conglomerados con ventanas históricas tradicionales y usa varias métricas.
5. Advierte que rupturas como la pandemia cambian los conglomerados y exigen actualización dinámica.

## Evidencia metodológica relevante

- Datos: reservas reales de tres hoteles durante 2018–2020.
- Unidad: fecha de estancia y curva de reservas acumuladas.
- Procedimiento: agrupamiento autorregresivo de curvas y pronóstico pick-up aditivo por conglomerado.
- Horizonte: hasta ocho semanas; resultados reportados para 7, 14, 30 y 50 días.
- Evaluación: seis medidas de precisión y comparación con enfoques tradicionales.

## Límites para esta monografía

- Predice habitaciones/ocupación hotelera, no turistas por salida.
- Solo incluye tres hoteles y un periodo afectado por COVID-19.
- El propio estudio reconoce que asignar curvas tempranas a conglomerados y operar bajo no estacionariedad sigue siendo un reto.
- No valida que el agrupamiento sea viable con el volumen ficticio previsto en este proyecto.

## Valoración de calidad y uso admisible

| Criterio | Puntuación | Justificación |
|---|---:|---|
| Autoridad y publicación | 2 | Revista especializada, DOI y manuscrito recuperable |
| Pertinencia temática | 2 | Curvas, anticipación, ocupación y decisiones operativas |
| Transparencia metodológica | 2 | Expone datos, unidad, horizontes, comparación y límites |
| Actualidad o vigencia | 2 | Publicado en 2023 y considera ruptura reciente |
| Correspondencia con la afirmación | 2 | Respaldo directo para curvas y cortes temporales, con traslado limitado |
| **Total** | **10/10** | |

**Uso admisible:** fundamentar curvas de reserva, cortes de anticipación, variación entre salidas y necesidad de recalibración.

**Uso no admisible:** afirmar que el proyecto debe usar clustering o pick-up, o trasladar resultados hoteleros directamente a una operadora.

## Ubicación prevista

- Capítulo II, sección 2.3.
- Objetivos OE-2 y OE-4.

## Decisión

Incluir en el núcleo final y sustituir como evidencia principal a F-008 y F-009; estas quedan disponibles como antecedentes históricos, no como citas obligatorias.
