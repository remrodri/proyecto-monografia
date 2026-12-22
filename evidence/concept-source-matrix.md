# Matriz concepto–fuente–objetivo–uso

## Control

- Fecha: 2026-11-11.
- Estado: `AUDITORÍA FINAL APROBADA`.
- Alcance: control de evidencia para la redacción futura del Capítulo II.
- Regla: una fila autoriza únicamente la afirmación delimitada; no convierte el contexto de la fuente en el contexto del proyecto.

## 2.1 Bibliometría y delimitación de la revisión

| ID | Concepto o afirmación controlada | Fuente o evidencia | Objetivo | Sección | Uso admisible en la redacción | Límite o contraste | Estado |
|---|---|---|---|---|---|---|---|
| M-201 | La revisión utiliza un procedimiento reproducible de búsqueda, deduplicación, cribado y selección | Protocolo, bitácora y corpus OpenAlex del proyecto | OE-5 | 2.1 | Describir plataformas, cadenas, fechas, cantidades y decisiones documentadas | No afirmar exhaustividad mundial ni cobertura de Scopus/WoS | Confirmado |
| M-202 | El campo combina BI, analítica, pronóstico y apoyo a decisiones en turismo | F-002; F-005; F-012 | OE-2; OE-3; OE-4 | 2.1 | Organizar tendencias y ejes del corpus | No usar frecuencia de aparición como prueba de eficacia | Confirmado |
| M-203 | Existe una brecha de correspondencia entre demanda agregada/hotelera y turistas por salida de una operadora | Síntesis contrastada de F-005, F-007, F-014 y F-015 | OE-4; OE-5 | 2.1; 2.3 | Formular una brecha de unidad de análisis derivada del conjunto revisado | No afirmar ausencia absoluta de estudios ni originalidad mundial | Confirmado |

## 2.2 Marco teórico conceptual

| ID | Concepto o afirmación controlada | Fuente o evidencia | Objetivo | Sección | Uso admisible en la redacción | Límite o contraste | Estado |
|---|---|---|---|---|---|---|---|
| M-204 | Turismo, turista, destino, atractivo y prestador de servicios turísticos en el contexto boliviano | F-016, art. 6 | OE-2; OE-3 | 2.2 | Exponer definiciones normativas breves y relacionadas | No convertir definiciones legales en evidencia empírica | Confirmado |
| M-205 | Las empresas operadoras forman parte de los prestadores de servicios turísticos reconocidos en Bolivia | F-016, art. 6.i | OE-2; OE-3 | 2.2 | Delimitar el tipo de organización del caso de estudio | No afirmar que la aplicación pertenece a una empresa real registrada | Confirmado |
| M-206 | Un producto turístico articula atractivos, servicios y un destino; la salida es la instancia fechada del producto en este proyecto | F-016, arts. 6.a–d; SPEC 001; diagnóstico técnico | OE-2; OE-3 | 2.2 | Separar concepto sectorial de producto y definición operacional de salida | La Ley no define “salida turística”; esa parte es una definición del diseño | Confirmado |
| M-207 | La planificación comercial y operativa requiere relacionar demanda, oferta, recursos e información para decidir anticipadamente | F-010; F-012; caracterización del problema | OE-2; OE-3 | 2.2 | Explicar la función decisional de la analítica | No atribuir prácticas observadas a una empresa real | Confirmado |
| M-208 | BI organiza integración, indicadores, visualización y apoyo a decisiones; BA amplía el análisis predictivo | F-002; F-012 | OE-2; OE-3; OE-4 | 2.2 | Diferenciar y relacionar BI, analítica descriptiva y analítica predictiva | F-012 sintetiza literatura secundaria y no valida el diseño | Confirmado |
| M-209 | La analítica descriptiva resume el desempeño conocido mediante indicadores, reportes y visualizaciones | F-010; F-012 | OE-2; OE-3 | 2.2 | Fundamentar indicadores y dashboards descriptivos | No presentar un dashboard diseñado como implementado o validado | Confirmado |
| M-210 | La analítica predictiva estima resultados futuros y debe distinguirse de la descripción histórica | F-005; F-012; F-015 | OE-4 | 2.2 | Definir predicción/pronóstico y su relación con decisiones anticipadas | No equiparar sofisticación algorítmica con mejor desempeño | Confirmado |
| M-211 | Una plataforma web de BI puede separar integración, procesamiento analítico y visualización | F-011 | OE-3 | 2.2; 2.3 | Fundamentar una arquitectura por capas y entrega web de resultados | La plataforma estudiada no valida la arquitectura concreta del proyecto | Confirmado |
| M-212 | Calidad, integración y trazabilidad de datos condicionan la utilidad analítica | F-002; F-010; F-011 | OE-2; OE-3; OE-5 | 2.2; 2.3 | Fundamentar limpieza, consistencia, integración y gobierno básico | No afirmar que los datos actuales ya cumplen esos criterios | Confirmado |
| M-213 | Los datos simulados permiten probar coherencia del diseño, pero no describen el comportamiento real de una empresa | Constitución; SPEC 001; política de estados | OE-5 | 2.2; 2.3 | Delimitar explícitamente el valor y alcance de la simulación | No usar resultados simulados para generalizar demanda real | Confirmado |

## 2.3 Marco teórico específico

| ID | Concepto o afirmación controlada | Fuente o evidencia | Objetivo | Sección | Uso admisible en la redacción | Límite o contraste | Estado |
|---|---|---|---|---|---|---|---|
| M-214 | La demanda turística presenta temporalidad, estacionalidad, múltiples determinantes y variación por contexto | F-005; F-007; F-015 | OE-2; OE-4 | 2.3 | Explicar por qué el pronóstico debe considerar tiempo, producto y contexto | No trasladar resultados agregados directamente a cada salida | Confirmado |
| M-215 | Reservas, turistas, capacidad y ocupación son variables relacionadas pero no equivalentes | F-001; F-007; definición operacional de la SPEC 001 | OE-2; OE-4 | 2.3 | Definir turistas como objetivo y ocupación como razón derivada de turistas/capacidad | F-001 y F-007 se ubican principalmente en hospedaje | Confirmado |
| M-216 | Las reservas acumuladas antes del servicio forman curvas que cambian según fecha, segmento y contexto | F-014 | OE-2; OE-4 | 2.3 | Fundamentar demanda acumulada, ritmo y anticipación | El estudio usa fechas de estancia hotelera, no salidas turísticas | Confirmado |
| M-217 | El momento de corte debe fijar qué información estaba disponible al producir cada estimación | F-014; F-015 | OE-4; OE-5 | 2.3 | Fundamentar cortes de anticipación y evaluación temporal | Las fuentes no prescriben los cortes concretos del proyecto | Confirmado |
| M-218 | Los indicadores comerciales y operativos deben responder a decisiones, no solo a disponibilidad de datos | F-001; F-010; F-012 | OE-2; OE-3 | 2.3 | Sustentar reservas, turistas, ocupación, ritmo, ingresos u otros indicadores justificados | Los indicadores finales pertenecen al diseño posterior | Confirmado |
| M-219 | Las variables candidatas pueden agruparse en temporales, de producto, de reservas y de contexto | F-005; F-007; F-014; F-015 | OE-2; OE-4 | 2.3 | Organizar predictores posibles según disponibilidad previa al corte | No afirmar que todas estarán disponibles o serán predictivas | Confirmado |
| M-220 | La preparación analítica requiere integrar, limpiar, transformar y conservar significado temporal | F-002; F-011; F-015 | OE-2; OE-3; OE-4 | 2.3 | Fundamentar una capa de preparación reproducible | No presentar la capa como implementada mientras siga propuesta | Confirmado |
| M-221 | La unidad predictiva propuesta es la salida y el objetivo es la cantidad de turistas esperada por salida | SPEC 001; diagnóstico técnico; contraste con F-005, F-007 y F-014 | OE-4 | 2.3 | Definir el problema del proyecto y explicar su adaptación respecto de la literatura | Es una decisión de diseño, no un resultado validado por las fuentes | Confirmado |
| M-222 | Debe evitarse utilizar información generada después del corte de predicción | Principio derivado de las particiones temporales de F-015 y de los horizontes de F-014; criterio analítico del proyecto | OE-4; OE-5 | 2.3 | Introducir fuga de información y disponibilidad temporal de variables | Las fuentes respaldan separación temporal, no una taxonomía exhaustiva de leakage | Confirmado con límite |
| M-223 | La evaluación debe comparar una línea base y reportar métricas compatibles con escala y decisión | F-005; F-007; F-014; F-015 | OE-4; OE-5 | 2.3 | Fundamentar comparación, MAE/RMSE/errores relativos y evaluación por horizonte | No comparar métricas de estudios heterogéneos como ranking de algoritmos | Confirmado |
| M-224 | La interpretabilidad debe permitir relacionar predicción, variables y decisiones operativas | F-010; F-012; F-015 | OE-3; OE-4; OE-5 | 2.3 | Justificar importancia de variables, explicaciones y límites de uso | Atención o importancia de variables no implica causalidad | Confirmado |
| M-225 | La arquitectura objetivo debe conectar datos transaccionales, backend, preparación analítica y frontend | F-011; F-012; diagnóstico AS-IS y CAM-007/CAM-011 | OE-3 | 2.3 | Fundamentar separación de responsabilidades e integración web | Es arquitectura TO-BE; no se presenta como implementada | Confirmado |
| M-226 | La actualización y recalibración son necesarias cuando cambian los patrones de reserva o el contexto | F-014; F-015 | OE-4; OE-5 | 2.3 | Fundamentar monitoreo, ventanas temporales y revisión del modelo | No prometer frecuencia ni desempeño sin datos y pruebas | Confirmado |

## Control de cobertura

| Elemento | Cobertura |
|---|---|
| Bibliometría reproducible | M-201 a M-203 |
| Conceptos generales de 2.2 | M-204 a M-213 |
| Fundamentos específicos de 2.3 | M-214 a M-226 |
| OE-2 | M-202, M-204 a M-209, M-212, M-214 a M-220 |
| OE-3 | M-202, M-204 a M-209, M-211 a M-213, M-218, M-220, M-224, M-225 |
| OE-4 | M-202, M-203, M-208, M-210, M-214 a M-224, M-226 |
| OE-5 | M-201, M-203, M-207, M-212, M-213, M-217, M-222 a M-224, M-226 |

## Estados

- `Confirmado`: texto o evidencia interna revisada y correspondencia comprobada.
- `Confirmado con límite`: respaldo suficiente para una formulación acotada; el límite debe conservarse en la redacción.
- `Candidato`: identificado, pero sin comprobación suficiente.
- `Descartado`: no respalda adecuadamente la afirmación o no supera los criterios.
