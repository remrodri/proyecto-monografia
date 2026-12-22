# Anexo D — Escenarios simulados y fichas de decisión

Este anexo ejemplifica cómo se utilizaría el diseño en situaciones controladas. Los valores son ilustrativos y simulados; no describen operaciones, resultados ni comportamiento de una empresa real.

## D.1 Escenario de seguimiento normal

Una salida simulada tiene capacidad de 30 turistas, 18 confirmados y una estimación final de 25 en el corte de 14 días, con rango de 21 a 29. La interfaz presenta una brecha esperada de cinco cupos y mantiene visible que la decisión corresponde al usuario. El escenario sirve para comprobar que confirmados, esperados, capacidad y rango se interpretan conjuntamente.

## D.2 Escenario de posible presión sobre capacidad

Una estimación simulada supera la capacidad planificada. El diseño no recorta silenciosamente el valor; muestra la brecha negativa, la procedencia, el horizonte y una advertencia. El responsable puede evaluar capacidad, cierre de ventas o una salida adicional, pero el sistema no ejecuta esas acciones.

## D.3 Escenario de historia insuficiente

La salida dispone de turistas confirmados, pero no existe historia suficiente para el corte solicitado. La interfaz devuelve `INSUFFICIENT_HISTORY`, conserva la curva observada y evita fabricar una predicción. El usuario puede cambiar el horizonte o continuar únicamente con información descriptiva.

## D.4 Escenario de capacidad inválida

La capacidad es nula, negativa o no está registrada. El sistema bloquea ocupación y brecha, identifica el dato que debe corregirse y no sustituye el denominador por un valor arbitrario. Los demás datos observables pueden mantenerse visibles si no inducen a una interpretación incorrecta.

## D.5 Ficha resumida de decisión

La ficha reúne en una sola vista el contexto, la evidencia y las advertencias necesarias para interpretar una salida simulada.

**Tabla D1**  
*Contenido de la ficha resumida de decisión*

| Campo | Contenido presentado |
|---|---|
| Identidad | salida, paquete, destino y fecha |
| Situación confirmada | turistas, reservas, capacidad y ocupación |
| Evolución | ritmo y curva acumulada |
| Estimación | turistas esperados, rango, línea base y horizonte |
| Calidad | validez, suficiencia y origen del dato |
| Modelo | versión, fecha, MAE disponible y advertencias |
| Interpretación | texto orientativo proporcional a la evidencia |
| Responsabilidad | decisión final a cargo del usuario |

*Nota.* Elaboración propia. La ficha describe un prototipo conceptual.

Estos escenarios constituyen casos de aceptación del diseño. Su ejecución futura requerirá prototipo o implementación y evidencia reproducible antes de marcarse como probados o validados.

