# Reglas de presentación decisional y temporal — SPEC 013

## Estado

`CONTRATO PROPUESTO PARA T-1301` — 2026-11-24. Reglas del prototipo con datos ficticios; no constituyen una política empresarial validada.

## 1. Fechas con significados diferentes

La interfaz no tratará como equivalentes estas fechas:

| Fecha | Significado | Uso visible |
|---|---|---|
| `generatedAt` | Momento técnico en que se generó la respuesta | “Actualizado…”; no define qué reservas podían conocerse. |
| `dataAsOf` | Último instante de información elegible del conjunto | “Información disponible hasta…”; en este prototipo es `2026-11-13T23:59:59.999Z`. |
| `effectiveCutoff` | Corte aplicable a una salida concreta | Evita usar información posterior al inicio de una salida histórica. |
| `planningStartedAt` | Inicio del seguimiento económico | Inicio de la ventana usada para calcular urgencia. |
| `decisionDeadline` | Fecha límite confirmada para revisar la salida | Determina seguimiento, acción comercial, prioridad o decisión requerida. |
| `startDate` | Inicio de la salida turística | Distingue salida histórica de prospectiva. |

`generatedAt` puede ser posterior a la salida porque solo indica cuándo se consultó la aplicación. Nunca se presentará como corte del análisis.

## 2. Corte efectivo por salida

Para una salida con fecha válida:

```text
effectiveCutoff = mínimo(dataAsOf, startDate)
```

Los eventos de reserva incluidos en la lectura histórica deberán cumplir `createdAt <= effectiveCutoff`. Cuando un cálculo utilice cortes predictivos de 30, 14 o 7 días, también deberá respetar el corte propio del horizonte y nunca incorporar eventos posteriores.

Si `startDate` no es válida, no se fabricará un corte: el estado será `Información temporal incompleta` y la salida requerirá revisión de datos.

## 3. Ciclo temporal visible

- **Histórica:** `startDate <= dataAsOf`.
- **Prospectiva:** `startDate > dataAsOf`.
- **Fecha inválida:** no existe una fecha de inicio válida.

Una salida histórica mostrará:

> **Salida histórica** — análisis retrospectivo elaborado con la información disponible hasta el inicio de la salida.

No mostrará verbos vigentes como “promover”, “continuar el seguimiento”, “reprogramar” o “cancelar”. Podrá explicar retrospectivamente si el mínimo se alcanzó, cuántos turistas faltaban al corte y cuál era el resultado planificado.

Una salida prospectiva podrá mostrar acciones para evaluar según su viabilidad y urgencia. Todas conservarán `automaticDecision: false`.

El ciclo histórico actúa como modificador transversal y prevalece sobre cualquier acción. Una salida histórica puede conservar como etiqueta principal `Información económica incompleta`, `Margen no viable` o `Capacidad insuficiente para el mínimo`, pero el texto asociado se redactará como observación retrospectiva y nunca como instrucción vigente. Por ejemplo: “Al corte histórico no existía información económica suficiente para evaluar esta salida”.

## 4. Dos ejes que no deben mezclarse

### 4.1 Estado de información y viabilidad

Se conserva el contrato económico de SPEC 012:

1. `data-missing` — información económica incompleta;
2. `non-positive-contribution` — margen unitario no positivo;
3. `capacity-insufficient` — el mínimo supera la capacidad;
4. `below-break-even` — confirmados y estimación vigente por debajo del mínimo;
5. `expected-viable` — confirmados por debajo, estimación vigente alcanza el mínimo;
6. `break-even-reached` — confirmados alcanzan el mínimo.

### 4.2 Urgencia temporal prospectiva

Solo se usa para salidas prospectivas con fechas y mínimo válidos:

1. `decision-required`;
2. `priority-action`;
3. `commercial-action`;
4. `monitor`;
5. `achieved`.

La urgencia no reemplaza la viabilidad. El resumen puede decir, por ejemplo, “Acción prioritaria — faltan 3 turistas”.

## 5. Precedencia de la etiqueta principal

La interfaz elegirá una sola etiqueta principal mediante este orden:

1. **Información temporal incompleta:** fecha de salida inválida.
2. **Información económica incompleta:** `data-missing`.
3. **Margen no viable:** `non-positive-contribution`.
4. **Capacidad insuficiente para el mínimo:** `capacity-insufficient`.
5. **Salida histórica:** se añade una conclusión retrospectiva secundaria, como “mínimo alcanzado” o “mínimo no alcanzado al corte”.
6. **Decisión requerida:** fecha límite alcanzada sin mínimo.
7. **Revisión prioritaria:** `priority-action` sin mínimo.
8. **Acción comercial recomendada:** `commercial-action` sin mínimo.
9. **Seguimiento recomendado:** `monitor` sin mínimo.
10. **Capacidad completa:** confirmados iguales o superiores a una capacidad válida.
11. **Mínimo alcanzado:** confirmados iguales o superiores al mínimo final.
12. **Faltan N turistas:** mínimo válido aún no alcanzado cuando no existe otra urgencia más específica.
13. **Sin reservas confirmadas:** confirmados en cero y sin una etiqueta superior.

Las condiciones superiores prevalecen y evitan etiquetas contradictorias. “Sin reservas confirmadas” puede aparecer como evidencia, pero no sustituye una alerta de datos, una decisión requerida o una revisión prioritaria.

Después de elegir la etiqueta, se aplicará obligatoriamente el modificador temporal: si la salida es histórica, se suprimirá cualquier acción vigente y se añadirá el contexto retrospectivo, aunque la etiqueta provenga de los niveles 1 a 4.

## 6. Resumen administrativo

El bloque inicial del detalle seguirá este orden:

1. etiqueta principal;
2. frase breve de situación;
3. confirmados, mínimo final y faltantes;
4. resultado confirmado con signo y descripción;
5. fecha de corte o fecha límite pertinente;
6. acción a evaluar solo si la salida es prospectiva;
7. una única aclaración de decisión humana.

Para una salida histórica, el punto 6 se reemplaza por una conclusión retrospectiva. Los detalles de demanda, predicción y costos permanecerán disponibles en las secciones secundarias.

## 7. Prioridad y orden de la tabla

La tabla ofrecerá el orden `Atención primero`. Cada salida recibirá un grupo:

| Prioridad | Grupo |
|---:|---|
| 0 | Prospectiva con información temporal/económica inválida, margen no viable o capacidad insuficiente |
| 1 | Prospectiva en `decision-required` sin mínimo alcanzado |
| 2 | Prospectiva en `priority-action` sin mínimo alcanzado |
| 3 | Prospectiva en `commercial-action` sin mínimo alcanzado |
| 4 | Prospectiva en `monitor` o con faltantes sin urgencia calculable |
| 5 | Prospectiva con mínimo alcanzado |
| 6 | Prospectiva con capacidad completa |
| 7 | Histórica |

Desempates para prioridades 0 a 6:

1. `decisionDeadline` ascendente, con valores ausentes al final del grupo;
2. `startDate` ascendente;
3. `_id` ascendente.

Las históricas se ordenarán por `startDate` descendente y `_id` ascendente. Ninguna salida será ocultada por la prioridad. El usuario podrá conservar un orden cronológico explícito cuando necesite revisar el calendario.

## 8. Casos de control

| Caso | Etiqueta esperada | Acción vigente |
|---|---|---|
| Salida 2024 consultada en 2026 | Salida histórica + conclusión retrospectiva | No |
| Salida histórica con datos económicos incompletos | Información económica incompleta + contexto histórico | No; solo observación retrospectiva |
| Fecha inválida | Información temporal incompleta | Completar/corregir datos |
| Margen unitario no positivo | Margen no viable | Revisar precio y costos |
| Mínimo superior a capacidad | Capacidad insuficiente para el mínimo | Revisar capacidad, costos o configuración |
| Fecha límite alcanzada y faltan turistas | Decisión requerida | Evaluar alternativas; nunca ejecutar automáticamente |
| Queda hasta 25 % del tiempo y faltan turistas | Revisión prioritaria | Evaluar promoción y reservas pendientes |
| Entre 25 % y 50 % y faltan turistas | Acción comercial recomendada | Evaluar refuerzo comercial |
| Más de 50 % y faltan turistas | Seguimiento recomendado | Continuar seguimiento |
| Confirmados alcanzan mínimo | Mínimo alcanzado | Continuar control de reservas y costos |
| Confirmados alcanzan capacidad | Capacidad completa | Revisar disponibilidad; no aceptar automáticamente más reservas |

## 9. Límites

- Estas reglas no modifican fórmulas, predicciones, umbrales económicos ni contratos existentes.
- `dataAsOf` del prototipo permanece fijo para reproducibilidad; no se sustituye silenciosamente por la fecha actual.
- Los estados y acciones son demostrativos y no están validados como política de una empresa real.
- La implementación no mantendrá, reprogramará, cancelará, promoverá ni cambiará precios automáticamente.

