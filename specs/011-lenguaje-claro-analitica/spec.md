# SPEC 011 — Lenguaje claro y ayuda contextual del módulo de Analítica

## Estado

`IMPLEMENTADA Y PROBADA TÉCNICAMENTE` — 2026-11-24. Cierre aprobado; no validada empresarialmente ni mediante estudio formal con usuarios externos.

## Propósito

Hacer que el módulo de Analítica pueda ser comprendido y utilizado por personas sin conocimientos de programación, estadística o analítica de datos. Cada dato, indicador, gráfico, estado y recomendación deberá explicar qué representa, cómo interpretarlo, qué limitaciones posee y, cuando corresponda, qué acción humana conviene evaluar.

## Principios de comunicación

- Usar lenguaje cotidiano y conservar los términos técnicos solo cuando sean indispensables y estén explicados.
- No mostrar códigos internos como `PARTIAL_BUCKET`, `NO_DATA`, `insufficient-history`, `invalid-capacity` o `stale-model` sin una traducción comprensible.
- Diferenciar de forma explícita dato observado, estimación, margen orientativo y recomendación.
- No presentar predicciones ni recomendaciones como certezas o decisiones automáticas.
- Mostrar unidad, moneda, periodo, filtros y fecha de actualización cuando sean necesarios para interpretar un valor.
- Explicar primero de forma breve y ofrecer el detalle mediante ayuda contextual o “Más información”.
- Comunicar qué ocurrió, por qué importa y qué puede hacer la persona usuaria.
- No depender exclusivamente del color, del paso del mouse ni de conocimientos previos.

## Requisitos técnicos

- **RT-1101 — Inventario visible:** identificar indicadores, tarjetas, filtros, tablas, gráficos, leyendas, advertencias, estados, errores, ayudas y recomendaciones visibles en el módulo.
- **RT-1102 — Diccionario centralizado:** mantener una traducción única de códigos y conceptos analíticos a título, explicación breve, explicación ampliada, acción sugerida y nivel de importancia.
- **RT-1103 — Indicadores comprensibles:** explicar ocupación, demanda confirmada, capacidad, cupos disponibles, reservas, ingresos, pagos, saldo, tendencias, demanda estimada y métricas predictivas sin fórmulas innecesarias.
- **RT-1104 — Predicción responsable:** diferenciar confirmados y estimados; indicar horizonte, corte, actualización y margen orientativo; explicar que la banda basada en MAE no es un intervalo probabilístico.
- **RT-1105 — Estados y advertencias claros:** traducir periodos incompletos, ausencia de datos, historial insuficiente, capacidad inválida, modelo desactualizado, filtros sin resultados y fallos recuperables.
- **RT-1106 — Recomendaciones contextuales:** mostrar orientación proporcional a la situación sin reemplazar la decisión humana ni ordenar automáticamente promover, mantener, reprogramar o cancelar una salida.
- **RT-1107 — Salida próxima sin cupo mínimo:** cuando corresponda, presentar días restantes, turistas confirmados, cupo mínimo, faltantes, ocupación, demanda estimada disponible y fecha límite interna disponible; ajustar el mensaje entre seguimiento, acción comercial recomendada y decisión requerida.
- **RT-1108 — Estados de interacción:** ofrecer mensajes sencillos de carga, vacío y error, con una acción útil como ajustar filtros, completar información o reintentar.
- **RT-1109 — Accesibilidad y adaptación:** permitir consultar ayudas con teclado, toque o mouse; acompañar colores con texto y evitar ayudas cortadas o fuera de pantalla.
- **RT-1110 — Consistencia de formato:** usar nombres, fechas, porcentajes, monedas, unidades y reglas de redondeo consistentes.
- **RT-1111 — Privacidad y procedencia:** no revelar datos personales, nombres técnicos de colecciones, trazas ni detalles internos; conservar en la monografía la declaración de que la demostración usa datos ficticios.
- **RT-1112 — Compatibilidad:** no modificar fórmulas, agregaciones, modelos, contratos analíticos ni resultados numéricos salvo que una auditoría identifique un defecto independiente y se autorice otro cambio de alcance.
- **RT-1113 — Filtros dependientes:** presentar la selección en el orden periodo, destino, paquete turístico y salida; las opciones posteriores deberán limitarse a las selecciones anteriores y nunca ofrecer combinaciones incompatibles.
- **RT-1114 — Reinicio coherente de filtros:** al cambiar o limpiar el destino se limpiarán el paquete y la salida seleccionados; al cambiar o limpiar el paquete se limpiará la salida; al cambiar el periodo se conservarán únicamente selecciones que sigan siendo válidas.
- **RT-1115 — Orientación durante la selección:** mientras falte el destino, el paquete permanecerá deshabilitado con la indicación “Primero selecciona un destino”; mientras falte el paquete, la salida permanecerá deshabilitada con la indicación “Primero selecciona un paquete”. La ausencia de paquetes o salidas compatibles tendrá un mensaje específico.

## Requisitos académicos

- **RA-1101:** la presentación deberá conservar la distinción metodológica entre observación, estimación, incertidumbre y recomendación.
- **RA-1102:** las recomendaciones se describirán como apoyo a la planificación de salidas turísticas y al seguimiento de iniciativas, no como decisiones automáticas.
- **RA-1103:** la documentación seguirá declarando el carácter ficticio de los datos aunque la interfaz demostrativa no muestre marcas de simulación.
- **RA-1104:** la evidencia diferenciará comprensión técnica comprobada de validación empresarial; una prueba de interfaz no constituye validación con usuarios reales.

## Regla de presentación

La estructura preferida será:

> Nombre sencillo → valor y unidad → explicación cotidiana → periodo o contexto → limitación → acción sugerida.

La explicación principal será breve. La fórmula o precisión metodológica se ofrecerá en una ayuda secundaria cuando aporte valor.

## Casos mínimos

1. **Periodo incompleto:** explicar que el primer o último periodo contiene menos días y que esto puede afectar la comparación.
2. **Margen basado en MAE:** describirlo como referencia construida con errores anteriores y aclarar que no representa una probabilidad.
3. **Sin datos o sin resultados:** distinguir entre ausencia real de información y filtros sin coincidencias.
4. **Historial insuficiente:** indicar que todavía no existen antecedentes suficientes para una estimación confiable.
5. **Capacidad inválida:** pedir registrar una capacidad válida antes de interpretar ocupación o cupos.
6. **Modelo desactualizado:** informar que existen datos posteriores que todavía no fueron incorporados.
7. **Salida próxima sin cupo mínimo:** orientar según urgencia y déficit, dejando la decisión final a la persona responsable.
8. **Predicción disponible:** separar demanda confirmada, demanda estimada y margen orientativo.
9. **Filtrado dependiente:** seleccionar un destino limitará los paquetes a ese destino y seleccionar un paquete limitará las salidas a ese paquete y al periodo vigente.

## Jerarquía de filtros

La secuencia de interacción será:

> Periodo → Destino → Paquete turístico → Salida

- El destino es la primera selección temática y determina qué paquetes pueden elegirse.
- El paquete turístico solo mostrará opciones asociadas al destino seleccionado.
- La salida solo mostrará fechas asociadas al paquete seleccionado y compatibles con el periodo indicado.
- Cambiar una selección superior invalidará y limpiará de inmediato las selecciones inferiores incompatibles, antes de solicitar nuevos resultados.
- “Limpiar” restablecerá periodo, destino, paquete y salida.
- Una salida se mostrará con fecha, nombre del paquete y, cuando el contrato lo permita, cupos disponibles; nunca se usará un identificador interno como etiqueta visible.
- La implementación podrá derivar la relación mediante el catálogo actual de salidas, siempre que no descargue colecciones transaccionales completas ni cambie los contratos analíticos.

## Recomendación por proximidad y cupo mínimo

- **Seguimiento recomendado:** aún existe tiempo suficiente, pero no se alcanzó el cupo mínimo.
- **Acción comercial recomendada:** la salida se aproxima y faltan turistas; conviene evaluar promoción, contactos o reservas pendientes, siempre que sean viables.
- **Decisión requerida:** se alcanzó la fecha límite interna; corresponde revisar si se mantiene, reprograma o cancela la salida.
- **Cupo mínimo alcanzado:** la salida ya cumple la cantidad mínima prevista.

La clasificación deberá usar umbrales configurables o reglas de negocio documentadas. Esta SPEC no autoriza inventar un número fijo de días ni un cupo mínimo inexistente en los datos.

## Exclusiones

- Cambiar los modelos predictivos, sus métricas o sus artefactos.
- Modificar fórmulas de indicadores o agregaciones del backend.
- Automatizar decisiones comerciales u operativas.
- Incorporar datos personales reales.
- Declarar validación empresarial sin una actividad formal con participantes y evidencia autorizada.
- Crear inicialmente un glosario independiente; se prioriza la ayuda junto al dato. Podrá proponerse después si la evaluación demuestra su necesidad.

## Criterios de aceptación

1. No se muestran códigos técnicos crudos o mensajes internos al usuario final.
2. Cada indicador principal explica qué representa y el periodo o contexto al que pertenece.
3. Las predicciones distinguen claramente confirmados, estimados y margen orientativo, sin prometer certeza.
4. Los estados de ausencia, insuficiencia, capacidad inválida, periodo incompleto y modelo desactualizado incluyen una explicación y una acción pertinente.
5. La salida próxima sin cupo mínimo recibe una orientación gradual con los datos disponibles y sin decisión automática.
6. Las ayudas pueden consultarse con mouse, teclado y toque, no se cortan en los tamaños de pantalla admitidos y no dependen solo del color.
7. Los errores de la interfaz no exponen trazas, colecciones, contratos internos ni datos personales.
8. Ninguna fórmula, contrato o resultado analítico cambia como efecto de esta SPEC.
9. Los filtros se muestran en el orden periodo, destino, paquete y salida, y no permiten combinaciones incompatibles.
10. Cambiar o limpiar una selección superior limpia las selecciones inferiores y evita consultas con valores obsoletos.
11. Los estados deshabilitados y los casos sin paquetes o salidas explican qué debe hacer la persona usuaria.
12. Las pruebas específicas, regresión y builds aprueban.
13. La auditoría final no deja hallazgos críticos ni importantes.

