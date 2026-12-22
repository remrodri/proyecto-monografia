# Anexos

Los anexos reúnen instrumentos y controles que respaldan la comprensión y reproducibilidad del diseño. No incorporan resultados empresariales nuevos. Cada valor de negocio se identifica como simulado y cada evidencia técnica conserva el estado que le corresponde.

## Anexo A. Instrumento del ciclo OKR Q3 2026

Este anexo sintetiza el libro de trabajo conciliado. El ciclo es demostrativo, se extiende del 1 de julio al 30 de septiembre de 2026 y utiliza valores simulados. El archivo editable completo se conserva como evidencia digital complementaria.

**Tabla A1. Ficha del OKR estratégico demostrativo**

| Campo | Contenido |
|---|---|
| Objetivo | Consolidar una planificación anticipada, coordinada y basada en evidencia para las salidas turísticas |
| Periodo | Q3 2026 |
| Cadencia | Check-in semanal y retrospectiva trimestral |
| E1.1 | Incrementar salidas que alcanzan el umbral de ocupación al menos 14 días antes |
| E1.2 | Reducir salidas cuya primera intervención ocurre en los últimos 7 días |
| E1.3 | Incrementar salidas con capacidad y recursos principales confirmados al menos 7 días antes |
| Contribuciones | C1.1–C1.3 comerciales y O2.1–O2.3 operativas, subordinadas al objetivo común |
| Estado de evidencia | Prototipo documental con valores simulados; no implantado empresarialmente |

*Nota.* Elaboración propia a partir del libro de trabajo OKR conciliado.

**Tabla A2. Campos mínimos del check-in semanal**

| Bloque | Campos | Regla de revisión |
|---|---|---|
| Identificación | Fecha, KR, responsable y periodo | Sin responsable no existe decisión asignada |
| Medición | Línea base, meta, valor actual y avance | Diferenciar fórmulas de aumento y reducción |
| Confianza | Alta, media o baja, con fundamento | No derivarla automáticamente del avance |
| Evidencia | KPI, tendencia, pronóstico o estado de preparación | Registrar fecha de cálculo y fuente |
| Obstáculo | Causa, dependencia o insuficiencia | No ocultar historia insuficiente |
| Decisión | Mantener, ajustar, detener o escalar | Respetar capacidad, margen, seguridad y calidad |
| Próxima acción | Acción, responsable y fecha | La actividad no sustituye al KR |

*Nota.* Elaboración propia. La ficha registra conversaciones y decisiones; no evalúa desempeño individual.

La retrospectiva compara el resultado de cada KR con las iniciativas ejecutadas y los supuestos iniciales. No atribuye causalidad por coincidencia: una mejora sin diseño de evaluación se registra como resultado observado en el escenario, no como efecto probado de una iniciativa.

## Anexo B. Diccionario resumido de datos e indicadores

El diccionario relaciona los campos mínimos con su función y regla de calidad. Su finalidad es mantener una definición común entre análisis, API, interfaz y futuras pruebas.

**Tabla B1. Datos principales por salida turística**

| Dato | Tipo o unidad | Función | Regla principal |
|---|---|---|---|
| Identificador de salida | identificador técnico | Unir registros sin exponer personas | Único y no vacío |
| Fecha de inicio y finalización | fecha normalizada | Periodo, cortes y elegibilidad | Inicio no posterior a finalización |
| Capacidad | turistas | Denominador de ocupación | Entero positivo; inválida queda no disponible |
| Paquete, destino y tipo | categoría técnica | Filtro y segmentación | Referencia existente |
| Reserva y estado | evento | Demanda incluida | Excluir `cancelled`; reconocer alias documentado |
| Turistas asociados | conteo | Demanda acumulada y final | Referencias válidas, sin duplicación |
| Precio reservado | moneda | Ingreso reservado | No negativo |
| Pago y fecha | moneda y fecha | Cobranza disponible al corte | Deduplicado y no posterior al corte |
| Recurso y confirmación | categoría y fecha | Preparación operativa | Disponible solo si fue conocido al corte |

*Nota.* Elaboración propia a partir del contrato analítico y la metodología.

**Tabla B2. Catálogo resumido de KPI**

| Grupo | Indicadores | Uso |
|---|---|---|
| Demanda | KPI-01 turistas; KPI-02 reservas; KPI-03 tamaño medio | Describir volumen y composición |
| Valor | KPI-04 ingreso; KPI-05 pagos | Contextualizar valor y cobranza |
| Capacidad | KPI-06 ocupación; KPI-07 cupos | Relacionar demanda y disponibilidad |
| Tiempo | KPI-08 anticipación; KPI-09 ritmo | Detectar evolución y oportunidad |
| Predicción | KPI-10 turistas esperados; KPI-11 ocupación esperada; KPI-12 brecha | Anticipar estado final |
| Evaluación | KPI-13 MAE | Comparar línea base y candidatos |

*Nota.* Elaboración propia. Un denominador inválido o historia insuficiente produce `no disponible`, no un cero inventado.

## Anexo C. Protocolo del componente predictivo

Este protocolo fija las condiciones utilizadas para implementar y evaluar los dos resultados predictivos sin fuga de información. Las métricas proceden de datos ficticios y no constituyen validación empresarial.

**Tabla C1. Contrato de preparación y evaluación**

| Elemento | Definición |
|---|---|
| Unidad | Una salida turística en un corte determinado |
| Cortes | 30, 14 y 7 días antes del inicio; 30 días es el horizonte principal |
| Etiquetas | Turistas finales no cancelados y alcance del mínimo final |
| Predictores permitidos | Demanda acumulada, reservas, capacidad, ritmo, anticipación, calendario y categorías conocidas al corte |
| Exclusiones | Estado final, turistas finales, pagos y actualizaciones posteriores al corte |
| Partición | 70 % entrenamiento, 15 % validación y 15 % prueba en orden cronológico; una salida no se divide entre conjuntos |
| Línea base | Demanda acumulada o ajuste histórico de proporción restante |
| Predicción de cantidad | Líneas base, regresión regularizada y árboles controlados |
| Predicción de mínimo | Regresión logística regularizada con etiqueta alcanzó/no alcanzó |
| Métricas de cantidad | MAE, RMSE y WAPE por horizonte |
| Métricas de clasificación | Brier score, log-loss, ROC-AUC, precisión, sensibilidad y F1 |
| Resultado insuficiente | `INSUFFICIENT_HISTORY`, sin pronóstico fabricado |

*Nota.* Elaboración propia. La selección utilizó validación temporal y reservó el conjunto de prueba para la evaluación final.

**Tabla C2. Ficha de salida predictiva**

| Campo | Propósito |
|---|---|
| Turistas esperados | Estimación central redondeada de manera documentada |
| Ocupación esperada | Turistas esperados / capacidad válida |
| Horizonte y fecha de cálculo | Evitar comparar fotografías temporales distintas |
| Versión de datos y modelo | Permitir reproducibilidad |
| MAE histórico | Contextualizar error observado en evaluación |
| Probabilidad de alcanzar el mínimo | Expresar la clasificación probabilística sin presentarla como certeza |
| Mínimo final utilizado | Mostrar el umbral económico u operativo aplicado |
| Suficiencia y advertencias | Mostrar límites, capacidad inválida o cambio de distribución |
| Decisión | Mantenerla fuera del modelo; corresponde al responsable |

*Nota.* Elaboración propia. La aplicación web presenta ambos resultados como orientación y mantiene la decisión fuera del modelo.

## Anexo D. Escenarios, trazabilidad y evidencia técnica

Este anexo vincula escenarios con respuesta esperada y evidencia disponible. Las pruebas técnicas se realizaron sobre datos ficticios y no prueban utilidad o impacto empresarial.

**Tabla D1. Matriz ampliada de escenarios**

| Escenario | Evidencia | Respuesta del modelo | Decisión permitida |
|---|---|---|---|
| Baja demanda | Ritmo y ocupación esperada bajo umbral | Alerta con horizonte y brecha | Revisar iniciativa comercial |
| Alta ocupación | Demanda cercana a capacidad | Guardrail de cupos | Mantener o revisar capacidad autorizada |
| Sin reservas | Cero demanda con capacidad válida | Ocupación 0 y sin promedio de grupo | Observar o priorizar con motivo |
| Capacidad inválida | Capacidad nula o no positiva | Ocupación no disponible | Corregir dato antes de decidir |
| Sobrecapacidad | Turistas superiores a capacidad | Porcentaje mayor a 100 % y advertencia | Resolver incompatibilidad |
| Historia insuficiente | Casos comparables insuficientes | Sin predicción | Utilizar descriptiva y juicio humano |
| Pronóstico inestable | Error superior a referencia | Advertencia y no escalamiento | Mantener línea base o recalibrar |

*Nota.* Elaboración propia. Ningún escenario ejecuta acciones automáticas.

**Tabla D2. Evidencia técnica alcanzada**

| Componente | Estado | Evidencia | Límite |
|---|---|---|---|
| Fechas y capacidad | Implementado y probado | Migración idempotente y pruebas | Datos ficticios |
| Simulación | Implementada y probada | 6.973 documentos, semilla y hash | No representa mercado real |
| Base analítica y roles | Implementada y probada técnicamente | Contrato, control de roles y comprobaciones | Sin validación organizacional |
| Resumen, lista, tendencias y detalle | Implementados y probados técnicamente | Comprobaciones funcionales reproducibles | Sin validación con usuarios reales |
| Instrumento OKR | Prototipado | Libro Q3 2026 | Sin uso organizacional |
| Predicción | Implementada y probada técnicamente | Dataset temporal, líneas base, modelos y evaluación | Sin validación con datos empresariales reales |

*Nota.* Elaboración propia según el registro verificable de componentes.

## Anexo E. Privacidad, ética y reproducibilidad

El protocolo siguiente se aplica aun cuando la base sea ficticia. Su finalidad es evitar que el diseño dependa de exponer información personal o que una demostración se presente como evidencia empresarial.

**Tabla E1. Lista de control de uso responsable**

| Control | Criterio | Evidencia prevista |
|---|---|---|
| Procedencia | Declarar fuente, versión y condición simulada | Metadatos y documentación |
| Minimización | Excluir nombres, documentos, teléfonos, correos y comprobantes | Respuestas agregadas |
| Temporalidad | Usar solo información disponible al corte | Pruebas de fuga y fecha de cálculo |
| Reproducibilidad | Conservar semilla, versión, `simulationId` y hash | Registro del generador determinista |
| Transparencia | Mostrar advertencias, insuficiencia y estado del componente | `meta`, `warnings` y fichas |
| Decisión humana | No automatizar campañas, capacidad o cancelación | Contratos e interfaz |
| Interpretación | No atribuir causalidad o impacto empresarial | Redacción y auditorías |
| Acceso | Restringir analítica a roles autorizados | Guard de administrador y operador |

*Nota.* Elaboración propia. La validación futura deberá revisar nuevamente estos controles con datos, usuarios y normas vigentes.

El conjunto reproducible utiliza `simulationId` `sim_f12700f935143b4c838d99dc`, versión `t807-v1`, semilla `20261113` y `datasetHash` `5e1459b7ac8efdc488d6b7a7fce6dbffaa5f5188415730016fd49aadf677c512`. Estos valores permiten comprobar identidad técnica, pero no realismo externo.
