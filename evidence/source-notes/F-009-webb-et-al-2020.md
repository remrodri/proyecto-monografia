# Nota de fuente F-009

## Referencia

Webb, T., Schwartz, Z., Xiang, Z., & Singal, M. (2020). Revenue management forecasting: The resiliency of advanced booking methods given dynamic booking windows. *International Journal of Hospitality Management, 89*, 102590. https://doi.org/10.1016/j.ijhm.2020.102590

## Acceso y verificación

- Nivel de acceso: texto completo HTML editorial revisado; PDF cerrado.
- Procedencia: ScienceDirect. No se conserva copia local porque el PDF permanece cerrado; la revisión utilizó el texto HTML editorial y el DOI conserva la ruta de recuperación.
- Fecha de revisión: 2026-11-10.
- Metadatos verificados: autores, año, título, revista, volumen, artículo y DOI.
- Tipo documental: estudio comparativo de pronósticos.

## Propósito del estudio

Comparar técnicas tradicionales y una red neuronal multicapa para determinar cuáles conservan mejor su precisión cuando cambian las ventanas de reserva.

## Aportes utilizables

1. Muestra que las ventanas de reserva cambian y pueden deteriorar técnicas dependientes de patrones históricos estables.
2. Distingue información de curva de reservas de métodos de pick-up y otros pronósticos de revenue management.
3. Evalúa un MLP junto con seis técnicas habituales y vuelve a probarlas años después del desplazamiento de las ventanas.
4. Señala que la curva de reservas conserva información útil y que la estabilidad temporal importa además de la precisión inicial.
5. Refuerza la necesidad de monitoreo y recalibración cuando cambia el comportamiento de reserva.

## Evidencia metodológica relevante

- Contexto: cuatro propiedades orientadas al ocio y ubicadas cerca de parques nacionales de Estados Unidos.
- Métodos comparados: pick-up aditivo y multiplicativo, regresión lineal y log-lineal, similitud de curvas, ajuste polinómico y MLP.
- Diseño: estimación, muestra de holdout del mismo periodo y nueva prueba años después.
- Evaluación: tres métricas, tres horizontes y tres muestras temporales.
- Límite declarado: solo cuatro propiedades de un contexto geográfico y de mercado particular.

## Límites para esta monografía

- El objeto es hotelero y orientado a revenue management, no a salidas turísticas.
- La transferibilidad está limitada por cuatro propiedades y turismo de ocio cercano a parques.
- La página editorial no expone todas las tablas de propiedades en el texto accesible.
- No valida una arquitectura, variable predictiva o modelo concreto del proyecto.

## Valoración de calidad y uso admisible

| Criterio | Puntuación | Justificación |
|---|---:|---|
| Autoridad y publicación | 2 | Artículo arbitrado con DOI en revista especializada |
| Pertinencia temática | 2 | Ventanas, curvas de reserva y estabilidad del pronóstico |
| Transparencia metodológica | 2 | Objetivos, métodos, muestras temporales y límites descritos |
| Actualidad o vigencia | 2 | Publicación de 2020 y problema todavía vigente |
| Correspondencia con la afirmación | 2 | Directa para cambio de ventanas y robustez temporal |
| **Total** | **10/10** | |

**Uso admisible:** fundamentar ventanas dinámicas, curvas, estabilidad temporal, monitoreo y recalibración.

**Uso no admisible:** afirmar que MLP será el mejor modelo del proyecto o generalizar sus resultados a operadores turísticos.

## Ubicación prevista

- Capítulo II, sección 2.3.
- Objetivo OE-4 y criterios de mantenimiento del componente predictivo.

## Decisión

Incluir por su aporte directo sobre ventanas dinámicas y robustez temporal del pronóstico.
