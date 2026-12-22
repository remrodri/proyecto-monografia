# Reglas de planificación económica — SPEC 012

## Estado

`CONTRATO APROBADO` — T-1201, 2026-11-23. Son reglas del prototipo sobre datos ficticios; no constituyen una política empresarial validada.

## 1. Entradas económicas

### Obligatorias

- precio planificado por turista, mayor que cero;
- transporte, mayor o igual que cero;
- guía, mayor o igual que cero;
- alimentación por turista, mayor o igual que cero;
- entradas por turista, mayor o igual que cero.

Transporte y guía son campos obligatorios, aunque una salida excepcional pueda registrar cero con una justificación futura. El sistema no confundirá “campo ausente” con “importe cero”.

### Opcionales con valor inicial cero

- administración;
- hospedaje fijo;
- otros costos fijos;
- hospedaje por turista;
- seguro por turista;
- otros costos variables por turista.

Todos los importes usarán BOB, máximo dos decimales y valores finitos no negativos.

## 2. Cálculo del mínimo

```text
costosFijosTotales = transporte + guía + administración + hospedajeFijo + otrosFijos
costoVariableUnitario = alimentación + entradas + hospedaje + seguro + otrosVariables
margenContribuciónUnitario = precioUnitario - costoVariableUnitario
mínimoEconómico = techo(costosFijosTotales / margenContribuciónUnitario)
mínimoFinal = máximo(mínimoEconómico, mínimoOperativo si existe)
```

Casos especiales:

- Si el margen de contribución es cero o negativo, no se publica mínimo económico y el estado es `non-positive-contribution`.
- Si los costos fijos totales son cero y el margen es positivo, el mínimo económico es cero; la interfaz explicará que no se registraron costos fijos. El mínimo operativo, si existe, puede elevar el mínimo final.
- Si el mínimo final supera la capacidad, el valor no se trunca y el estado es `capacity-insufficient`.
- El mínimo operativo es opcional, entero, mayor que cero y no sustituye el cálculo económico.

## 3. Resultado económico simplificado

```text
resultadoConfirmado = confirmados × margenContribuciónUnitario - costosFijosTotales
resultadoEstimado = estimados × margenContribuciónUnitario - costosFijosTotales
```

El resultado estimado solo se publica cuando la predicción está disponible y vigente. Ambos valores son resultados planificados simplificados, no utilidad contable.

## 4. Fechas

Cada plan tendrá:

- `planningStartedAt`: inicio del seguimiento;
- `decisionDeadline`: fecha límite para una decisión;
- `startDate`: inicio de la salida.

Debe cumplirse:

```text
planningStartedAt < decisionDeadline < startDate
```

Para nuevas salidas, `planningStartedAt` se registra al crear o confirmar el plan. Para registros existentes solo podrá derivarse de `createdAt` cuando sea una fecha válida y anterior a la fecha límite. Si no se cumple, el registro quedará pendiente de revisión; no se inventará una fecha histórica.

### Sugerencia de fecha límite

- salida de 1 día: 3 días antes;
- salida de 2 a 3 días: 7 días antes;
- salida de 4 días o más: 14 días antes.

La sugerencia nunca se guarda silenciosamente: una persona debe confirmarla o modificarla.

## 5. Dos ejes de clasificación

Para evitar mensajes contradictorios, la aplicación separará viabilidad y urgencia.

### Viabilidad

- `data-missing`: faltan datos requeridos;
- `non-positive-contribution`: el precio no supera el costo variable;
- `capacity-insufficient`: el mínimo final supera la capacidad;
- `below-break-even`: confirmados por debajo del mínimo y estimación ausente o también inferior;
- `expected-viable`: confirmados por debajo y estimación vigente igual o superior al mínimo;
- `break-even-reached`: confirmados iguales o superiores al mínimo.

### Urgencia

Primero se calcula la fracción de tiempo restante:

```text
fracciónRestante = (decisionDeadline - asOf) / (decisionDeadline - planningStartedAt)
```

- `achieved`: el mínimo final ya fue alcanzado; prevalece sobre los niveles temporales;
- `monitor`: fracción restante mayor que 0,50;
- `commercial-action`: fracción restante mayor que 0,25 y menor o igual que 0,50;
- `priority-action`: fracción restante mayor que 0 y menor o igual que 0,25;
- `decision-required`: `asOf` igual o posterior a la fecha límite sin mínimo alcanzado.

Los umbrales 50 % y 25 % son configurables y se documentan como reglas demostrativas no validadas empresarialmente.

## 6. Mensaje resultante

La recomendación combinará los dos ejes. Por ejemplo:

> **Acción comercial recomendada — viabilidad esperada**  
> Hay 6 turistas confirmados y se necesitan 8. La estimación vigente indica 9 turistas, con un resultado planificado aproximado de Bs 350. Queda entre 25 % y 50 % del tiempo disponible antes de la fecha límite. Evalúe reforzar la promoción y revisar reservas pendientes.

El mensaje mostrará, cuando estén disponibles:

- confirmados;
- mínimo económico, operativo y final;
- turistas faltantes;
- costos fijos y margen unitario;
- resultado confirmado y estimado;
- fecha límite y tiempo restante;
- procedencia de la estimación;
- acción humana a evaluar.

## 7. Precedencia y seguridad

1. Validar datos y fechas.
2. Detectar margen no positivo.
3. Detectar capacidad insuficiente.
4. Calcular viabilidad confirmada/estimada.
5. Calcular urgencia.
6. Generar orientación, nunca una acción automática.

Una predicción ausente, insuficiente o desactualizada no se reemplazará por cero: la recomendación se basará únicamente en confirmados y declarará la limitación.

