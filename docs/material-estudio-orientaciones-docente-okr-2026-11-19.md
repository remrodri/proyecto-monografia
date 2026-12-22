# Orientaciones del docente de OKR para la monografía

## Propósito del material

Este documento sintetiza las orientaciones aplicables a la monografía expresadas durante una conversación del 19 de noviembre de 2026. Se elaboró a partir de una transcripción automática del audio y conserva marcas de tiempo para facilitar su comprobación. No reproduce literalmente toda la conversación ni incorpora asuntos personales o propuestas ajenas al tema confirmado.

## 1. Priorizar delimitación y coherencia

El docente recomienda ajustar la magnitud del trabajo al propósito académico y al tiempo disponible. Una propuesta bien delimitada y metodológicamente defendible resulta preferible a una solución extensa que no pueda fundamentarse ni concluirse. El alcance debe decidirse antes de intentar una implementación ambiciosa.

**Localizador:** 00:00–02:17.

### Aplicación en la monografía

- Mantener como compromiso principal el diseño del modelo.
- Presentar la implementación alcanzada como demostración funcional.
- Evitar ampliar el proyecto a una implantación integral de OKR.
- Conservar una pregunta y objetivos que puedan responderse con la evidencia disponible.

## 2. Demostrar la problemática antes de formular la solución

La metodología debe partir de una problemática demostrable. El docente sugiere relacionar estrategia y modelo de negocio para identificar limitaciones estructurales y respaldarlas con herramientas como el diagrama de Ishikawa. La herramienta tecnológica no debe ocupar el lugar del problema.

**Localizador:** 02:18–05:25.

### Aplicación en la monografía

El Capítulo I deberá seguir esta secuencia:

1. caracterizar el caso y el proceso de planificación;
2. explicitar la orientación estratégica asumida para el caso simulado;
3. describir el modelo de negocio únicamente en los elementos que afectan la planificación de salidas;
4. identificar las limitaciones que impiden planificar de manera anticipada;
5. organizar causas y efectos mediante árbol de problemas e Ishikawa;
6. formular la pregunta y los objetivos a partir de la problemática demostrada.

## 3. Utilizar estrategia y modelo de negocio como instrumentos diagnósticos

El docente propone definir primero una arquitectura que conecte estrategia, modelo de negocio y problemas. Menciona las elecciones de dónde jugar, cómo ganar, capacidades y sistemas como una forma práctica de identificar las condiciones necesarias para alcanzar la estrategia.

**Localizador:** 03:10–04:57 y 17:38–18:44.

### Aplicación en la monografía

La estrategia y el modelo de negocio no constituirán temas independientes ni una descripción extensa de una empresa ficticia. Se utilizarán como instrumentos de diagnóstico para explicar por qué la planificación de salidas necesita:

- prioridades claras;
- indicadores y líneas base;
- anticipación de demanda;
- coordinación de iniciativas;
- seguimiento y aprendizaje.

Los elementos no observados en una empresa real deberán identificarse como supuestos del caso de estudio.

En consecuencia, cualquier propósito, visión, elección estratégica o componente del modelo de negocio deberá llevar una indicación expresa de `supuesto del caso simulado`; no podrá narrarse como resultado de entrevistas, observación o documentación empresarial inexistente.

## 4. Derivar el título y los objetivos del problema

Según la orientación del docente, el título debe nacer del problema identificado y los objetivos deben responder a las limitaciones demostradas. Durante la conversación se plantean las dimensiones comercial y operativa como posibles dolores del caso, pero también se recomienda acotar a una sola prioridad cuando sea necesario.

**Localizador:** 04:57–06:25.

### Aplicación en la monografía

El título confirmado no se modifica:

> Diseño de un modelo de planificación de salidas turísticas basado en OKR apoyado por analítica descriptiva y predictiva para una operadora de turismo.

Las dimensiones comercial y operativa podrán aparecer como manifestaciones o ámbitos de decisión dentro de la planificación de salidas. No se tratarán automáticamente como dos problemas independientes ni como dos OKR obligatorios. La cantidad final de objetivos y KR se justificará por el diagnóstico, el alcance y la evidencia disponible.

La cantidad y jerarquía definitiva de OKR no se copiará de la conversación ni del ejercicio de clase. Se derivará mediante la cadena `problema priorizado → objetivo → resultados medibles → iniciativas`, y deberá superar la auditoría de coherencia de SPEC 009.

## 5. Emplear OKR para transformar prioridades en resultados e iniciativas

El docente propone convertir las limitaciones prioritarias en objetivos y utilizar OKR para vincularlos con resultados medibles e iniciativas. La utilidad del marco no reside en agregar la palabra OKR, sino en conectar dirección, resultados, acciones y revisión.

**Localizador:** 05:25–08:15 y 18:44–19:25.

### Aplicación en la monografía

El modelo deberá mostrar de forma trazable:

```text
problemática priorizada
→ objetivo
→ resultados clave
→ indicadores y evidencia
→ iniciativas
→ check-ins
→ decisiones y ajustes
→ retrospectiva
```

Los KR medirán cambios. Las actividades de construcción, análisis o configuración se clasificarán como iniciativas o productos, salvo que exista una razón metodológica para utilizar un KR de entrega claramente identificado.

## 6. Subordinar la analítica al modelo de planificación

La analítica descriptiva y predictiva debe formar parte de la respuesta a los objetivos y proporcionar evidencia para las decisiones. El docente la ubica en el despliegue táctico y en las iniciativas necesarias para producir resultados, no como un componente aislado de la estrategia.

**Localizador:** 05:43–08:15 y 09:18–10:17.

### Aplicación en la monografía

- La analítica descriptiva establecerá líneas base, estado, tendencias y desviaciones.
- La analítica predictiva estimará turistas finales por salida en horizontes definidos.
- El módulo web organizará y presentará esa evidencia.
- Los responsables conservarán la decisión.
- Construir el módulo no constituirá por sí mismo un resultado empresarial.

## 7. Diseñar primero la arquitectura completa

El docente recomienda definir primero la “anatomía”, el framework o la arquitectura del trabajo. Una vez establecida esa cadena, los instrumentos particulares —por ejemplo Ishikawa— deben integrarse para respaldarla y no agregarse como elementos desconectados.

**Localizador:** 08:15–10:38 y 47:19–47:46.

### Aplicación en la monografía

Antes de redactar capítulos completos se aprobarán:

- problema y delimitación;
- pregunta y objetivos;
- cadena estratégica y modelo de planificación;
- unidad, periodo y datos;
- jerarquía OKR;
- función de la analítica;
- metodología y evidencia esperada.

Cada diagrama, tabla, indicador y función tecnológica deberá vincularse con esa arquitectura.

## 8. Separar diseño, ejecución y adaptación

Durante la conversación se plantea una secuencia de diseño, construcción y adaptación. Para la monografía, esto implica que una solución bien diseñada puede ser defendible aunque la implementación no alcance todo el modelo, siempre que el estado de cada componente se declare con honestidad.

**Localizador:** 12:31–13:02 y 20:49–21:19.

### Aplicación en la monografía

- `DISEÑADO`: definido mediante requisitos, modelo y criterios.
- `PROTOTIPADO`: representado mediante interfaces o escenarios.
- `IMPLEMENTADO`: existente en código o datos.
- `PROBADO`: comprobado mediante pruebas reproducibles.
- `VALIDADO`: evaluado con el método académico definido.

No se utilizará “validado” como sinónimo de construido o probado técnicamente.

## 9. Orientación metodológica consolidada

La recomendación del audio puede sintetizarse así:

```text
Delimitar el trabajo
→ definir estrategia asumida y modelo de negocio pertinente
→ demostrar la problemática
→ priorizar las limitaciones
→ convertirlas en objetivos y resultados clave
→ definir iniciativas
→ utilizar analítica descriptiva y predictiva como evidencia
→ realizar seguimiento y aprendizaje
→ presentar la implementación solo hasta donde exista evidencia
```

## 10. Contenido excluido deliberadamente

No se incorporaron al material de estudio:

- conversaciones sobre posibles sociedades o colaboraciones profesionales;
- ideas de software, microaplicaciones o servicios no vinculados con la monografía;
- comercialización, transmisiones en vivo y otros modelos de emprendimiento;
- comentarios sobre proyectos de terceros;
- experiencias laborales o personales sin función metodológica;
- aspectos de propiedad o explotación futura de productos;
- recomendaciones generales sobre herramientas de inteligencia artificial que no establecen criterios académicos.

Estas exclusiones evitan confundir el consejo específico para la monografía con una conversación profesional más amplia.

## 11. Uso dentro de SPEC 009

Este material se utilizará para:

- reforzar la caracterización del problema y el alcance;
- justificar el uso acotado de estrategia y modelo de negocio en el diagnóstico;
- orientar el árbol de problemas y el Ishikawa;
- revisar la jerarquía entre problema, OKR, analítica y aplicación;
- mantener el diseño como compromiso central;
- impedir que el manuscrito se convierta en la descripción de una aplicación.

No sustituye la plantilla institucional, la metodología del módulo de monografía ni la bibliografía académica. Funciona como orientación docente contextual y debe conciliarse con el título y las decisiones posteriores confirmadas por el autor.

## Nota sobre fidelidad

La transcripción fue generada automáticamente y presenta errores en algunos nombres y términos, especialmente “OKR” y “KR”. Por ello, este documento utiliza paráfrasis revisadas y marcas de tiempo, no citas textuales. Si se necesitara una cita literal, deberá verificarse directamente contra el audio.

