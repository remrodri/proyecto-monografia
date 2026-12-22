# Flujo de creación y seguimiento de una salida turística

## Propósito

Este documento explica el flujo operativo desde el registro de un destino hasta el seguimiento descriptivo y predictivo de una salida turística. La aplicación web organiza y presenta la información para apoyar la evaluación de la persona responsable; no toma decisiones administrativas automáticamente.

## Diagrama general

```mermaid
flowchart TD
    A([Inicio]) --> B[Registrar destino turístico]
    B --> B1[Ingresar nombre, descripción e imagen]
    B1 --> C{¿Datos del destino completos?}
    C -- No --> B
    C -- Sí --> D[Registrar tipo de paquete]

    D --> D1[Definir nombre y características del tipo]
    D1 --> E[Crear paquete turístico]

    E --> E1[Seleccionar destino]
    E1 --> E2[Seleccionar tipo de paquete]
    E2 --> E3[Ingresar nombre, descripción, duración y precio]
    E3 --> E4[Registrar información complementaria e imagen]
    E4 --> F{¿Paquete completo y válido?}
    F -- No --> E
    F -- Sí --> G[Paquete turístico disponible]

    G --> H[Seleccionar la opción para crear una salida]
    H --> I[Elegir fecha inicial]
    I --> I1[Calcular fecha final según la duración del paquete]
    I1 --> J[Asignar guía]
    J --> K[Definir capacidad de turistas]

    K --> L{¿Registrar planificación económica?}
    L -- Sí --> M[Ingresar costos fijos planificados]
    M --> M1[Ingresar costo variable por turista]
    M1 --> M2[Definir mínimo operativo opcional]
    M2 --> N[Calcular mínimo de turistas por costos]
    L -- No --> O[Continuar sin información económica]

    N --> P{¿Información de la salida válida?}
    O --> P
    P -- No --> H
    P -- Sí --> Q[Registrar salida turística]

    Q --> R[Salida disponible para reservas]
    R --> S[Crear reserva]
    S --> S1[Seleccionar salida y turistas]
    S1 --> S2[Calcular costo total]
    S2 --> S3[Registrar pagos y saldo]
    S3 --> T{¿Reserva confirmada?}

    T -- No --> U[Reserva pendiente o cancelada]
    T -- Sí --> V[Actualizar turistas confirmados y cupos]
    U --> W[Actualizar información de la salida]
    V --> W

    W --> X[Consultar la salida en planificación analítica]
    X --> Y[Analítica descriptiva]
    Y --> Y1[Reservas, turistas, capacidad y ocupación]
    Y1 --> Y2[Evolución de reservas por día, semana o mes]

    Y2 --> Z{¿Existen antecedentes suficientes?}
    Z -- No --> Z1[Mostrar demanda confirmada y advertencia]
    Z -- Sí --> AA[Estimar turistas al inicio de la salida]
    AA --> AB[Calcular probabilidad de alcanzar el mínimo]

    Z1 --> AC[Comparar demanda con costos y mínimo]
    AB --> AC
    AC --> AD[Generar situación y orientación administrativa]
    AD --> AE[La persona responsable evalúa la decisión]
    AE --> AF([Fin del ciclo de seguimiento])
```

## Secuencia resumida

> Destino → tipo → paquete turístico → salida programada → planificación económica → reservas → seguimiento descriptivo → estimación predictiva → orientación para decidir.

## Explicación por etapas

### 1. Registro del destino

Se crea el destino turístico con su nombre, descripción e imagen. Este registro permite asociar posteriormente uno o varios paquetes turísticos.

### 2. Registro del tipo de paquete

Se define la clasificación que se utilizará para organizar los paquetes turísticos dentro de la aplicación web.

### 3. Creación del paquete turístico

El paquete se relaciona con un destino y un tipo. También se registran su nombre, descripción, duración, precio e información complementaria.

### 4. Programación de la salida

A partir de un paquete turístico se crea una salida concreta. Para ello se selecciona la fecha inicial, se calcula el intervalo correspondiente a la duración del paquete, se asigna un guía y se define la capacidad.

### 5. Planificación económica

De manera opcional se registran los costos fijos, el costo variable por turista y un mínimo operativo. Con esos datos se calcula el mínimo de turistas requerido para cubrir los costos planificados.

### 6. Registro de reservas

La salida queda disponible para crear reservas. Cada reserva relaciona la salida con uno o varios turistas y permite registrar el costo, los pagos y el saldo.

### 7. Actualización de la demanda confirmada

Las reservas vigentes actualizan la cantidad de turistas confirmados, la ocupación y los cupos disponibles de la salida.

### 8. Analítica descriptiva

La aplicación web presenta el estado actual de la salida y la evolución de las reservas por día, semana o mes. Esta información permite conocer lo que ya ocurrió y la situación vigente.

### 9. Analítica predictiva

Cuando existen antecedentes suficientes, se estima la cantidad de turistas al inicio de la salida y la probabilidad orientativa de alcanzar el mínimo. Si no existen datos suficientes, se conserva la información confirmada y se muestra una advertencia.

### 10. Orientación administrativa

La demanda confirmada y estimada se compara con la capacidad, los costos y el mínimo requerido. El resultado se presenta mediante una situación, evidencia y una acción para evaluar. La decisión final corresponde siempre a la persona responsable.

## Validaciones principales

- El destino debe tener información suficiente antes de crear paquetes asociados.
- El paquete debe tener destino, tipo, duración y precio válidos.
- La fecha final de la salida se obtiene a partir de la fecha inicial y la duración del paquete.
- La capacidad de la salida debe ser mayor que cero.
- La fecha final no puede ser anterior a la fecha inicial.
- La planificación económica solo se calcula cuando se registran los datos necesarios.
- Las reservas canceladas no deben contarse como demanda confirmada.
- La ocupación no debe superar la capacidad registrada.
- La estimación predictiva solo debe mostrarse cuando existen antecedentes suficientes.
- Toda estimación debe presentarse como referencia orientativa y no como garantía.

## Alcance de la decisión

La aplicación web no crea salidas automáticamente a partir de una estimación, no confirma reservas por sí misma y no decide si una salida debe continuar, modificarse o cancelarse. Su función es organizar la evidencia descriptiva, económica y predictiva para apoyar la evaluación administrativa.
