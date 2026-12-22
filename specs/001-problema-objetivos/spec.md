# SPEC 001 — Problema, objetivos y alcance

## Estado

Aprobada el 2026-11-09. Enmendada el 2026-11-10 para delimitar los objetivos específicos 3 y 4. Enmendada y aprobada nuevamente el 2026-11-12 para dar precedencia explícita a la guía metodológica del docente en la caracterización del problema, sin modificar el título, la pregunta, los objetivos ni el alcance general.

## Título vigente

**Diseño de una aplicación web de analítica descriptiva y predictiva para apoyar la planificación comercial y operativa de salidas turísticas en una operadora de turismo**

## Tema

Aplicación de analítica descriptiva y predictiva en una solución web orientada a apoyar decisiones de planificación comercial y operativa de salidas turísticas.

## Situación problemática preliminar

La planificación de salidas turísticas requiere decidir qué productos ofrecer, en qué fechas programarlos, con qué capacidad operarlos y cómo responder a distintos niveles de demanda. Estas decisiones necesitan información histórica sobre reservas, turistas, paquetes, destinos, fechas, precios, pagos y comportamiento de las salidas.

Una aplicación transaccional puede registrar dichos elementos sin convertirlos necesariamente en información útil para la planificación. En la situación diagnosticada, los datos se encuentran relacionados y permiten operar reservas y productos turísticos, pero los reportes existentes se concentran en recuentos y visualizaciones generales. No existe una capa analítica que formalice indicadores comerciales y operativos, mida ocupación por salida, compare desempeño bajo reglas uniformes o estime la demanda futura.

Esta limitación dificulta responder de manera sistemática preguntas como:

- ¿Qué destinos, paquetes o tipos de tour concentran mayor demanda?
- ¿Cómo evoluciona la demanda por periodo y temporada?
- ¿Qué salidas presentan riesgo de baja ocupación?
- ¿Cuántas reservas o turistas pueden esperarse para una salida?
- ¿Con cuánta anticipación se realizan las reservas?
- ¿Qué información debería observar el responsable antes de confirmar, promover o ajustar una salida?

Sin indicadores definidos ni estimaciones de demanda, la planificación puede depender principalmente de revisión manual, experiencia personal o datos aislados. Esto reduce la capacidad de anticiparse y de justificar decisiones comerciales y operativas con información consistente.

## Problema central

La información generada por la gestión de reservas y productos turísticos no se transforma de manera sistemática en indicadores descriptivos ni estimaciones predictivas que apoyen la planificación comercial y operativa de las salidas turísticas.

## Formulación del problema

**¿Cómo diseñar una aplicación web de analítica descriptiva y predictiva que apoye la planificación comercial y operativa de salidas turísticas en una operadora de turismo?**

## Objeto de estudio

La planificación comercial y operativa de salidas turísticas apoyada en información.

## Campo de acción

El diseño de una aplicación web de analítica descriptiva y predictiva aplicada a los datos de reservas, paquetes, destinos y salidas turísticas.

## Objetivo general

**Diseñar una aplicación web de analítica descriptiva y predictiva para apoyar la planificación comercial y operativa de salidas turísticas en una operadora de turismo.**

## Objetivos específicos

1. **Diagnosticar** el proceso actual de gestión de información y las necesidades de planificación comercial y operativa de salidas turísticas.
2. **Determinar** los datos, variables e indicadores descriptivos requeridos para analizar la demanda y el desempeño de las salidas turísticas.
3. **Diseñar** la arquitectura, el modelo de datos, el componente de analítica descriptiva y las interfaces de la aplicación web propuesta.
4. **Diseñar** un componente predictivo para estimar la cantidad de turistas esperada por salida a partir de información histórica y variables relevantes.
5. **Establecer** una estrategia de validación que permita valorar la coherencia, utilidad y viabilidad del diseño propuesto.

## Correspondencia preliminar entre problema y objetivos

| Necesidad identificada | Objetivo que responde |
|---|---|
| Comprender el proceso y sus limitaciones | OE-1 |
| Convertir datos operativos en información útil | OE-2 |
| Integrar datos, backend, frontend y visualizaciones | OE-3 |
| Anticipar la demanda de las salidas | OE-4 |
| Comprobar que la propuesta responde al problema | OE-5 |

## Justificación preliminar

### Justificación práctica

La propuesta proporcionará una estructura para transformar datos de operación en información orientada a decisiones. Los responsables podrán disponer de indicadores, tendencias y estimaciones para planificar salidas, priorizar productos y anticipar escenarios de demanda.

### Justificación técnica

El trabajo integrará diseño web, procesamiento de datos, indicadores, visualización y modelado predictivo en una arquitectura coherente. Además, formalizará datos actualmente ausentes o implícitos, como la capacidad por salida, la normalización temporal y las reglas de cálculo de los indicadores.

### Justificación académica

La propuesta permitirá aplicar contenidos del diplomado relacionados con gestión, analítica de datos, preparación de información, visualización, modelos predictivos y apoyo a la toma de decisiones, dentro de un caso de uso del sector turístico.

### Justificación metodológica

La investigación organizará el tránsito desde el diagnóstico hasta el diseño mediante requisitos, modelos, indicadores, prototipos y criterios de validación trazables. Los datos ficticios que se utilicen deberán generarse mediante reglas explícitas y reproducibles.

### Justificación económica preliminar

Una planificación apoyada en información puede contribuir a reducir salidas con baja ocupación, orientar acciones comerciales y utilizar mejor los recursos. La investigación no afirmará ahorros o incrementos económicos reales sin una implementación y medición posteriores.

## Alcance preliminar

### Alcance temático

- Diagnóstico de necesidades de planificación.
- Diseño del modelo de información analítica.
- Definición de indicadores comerciales y operativos.
- Diseño de analítica descriptiva.
- Diseño del componente predictivo.
- Arquitectura de integración web.
- Diseño de interfaces y visualizaciones.
- Estrategia de generación de datos ficticios.
- Estrategia de pruebas y validación del diseño.

### Alcance funcional

La propuesta permitirá diseñar consultas y visualizaciones sobre demanda, reservas, turistas, productos, destinos, salidas, ocupación, temporalidad e ingresos, además de una estimación predictiva vinculada con la planificación de salidas.

### Alcance organizacional

El diseño se desarrolla como caso de estudio aplicado al contexto de una operadora de turismo y se orienta a responsables comerciales, operativos y administrativos. Se utilizarán datos simulados y no se atribuirán procesos, entrevistas o resultados a una empresa real.

### Alcance temporal

El periodo histórico de los datos simulados y el horizonte de predicción serán definidos en la spec de datos y del componente predictivo.

### Alcance predictivo

La variable objetivo principal será la cantidad de turistas esperada por salida turística. El porcentaje de ocupación será un indicador derivado que utilizará la capacidad planificada de la salida.

### Alcance tecnológico

La propuesta considerará una aplicación web compuesta por frontend, backend, base de datos y componente analítico. Las tecnologías concretas podrán justificarse utilizando la arquitectura del prototipo desarrollado por el autor, sin convertir la implementación en el resultado académico obligatorio.

## Delimitaciones

- El resultado principal será el diseño integral de la aplicación.
- La implementación posterior se documentará solo según su estado y evidencia.
- No se medirá impacto real en una empresa si no se ejecuta una intervención organizacional.
- Los datos ficticios no se presentarán como evidencia del comportamiento real del mercado turístico.
- Se diseñará un problema predictivo principal, no un catálogo ilimitado de modelos.
- La política de cancelación no forma parte de la funcionalidad analítica comprometida.
- La revisión integral de autenticación, seguridad, despliegue y deuda técnica general queda fuera del alcance inmediato.

## Requisitos académicos de esta spec

- **RA-001**: EL PROBLEMA deberá describir una brecha de información y decisión, no solamente la ausencia de una tecnología.
- **RA-002**: LA PREGUNTA deberá ser coherente con el título y poder responderse mediante el diseño propuesto.
- **RA-003**: EL OBJETIVO GENERAL deberá corresponder directamente con la pregunta de investigación.
- **RA-004**: LOS OBJETIVOS ESPECÍFICOS deberán ser verificables, no redundantes y suficientes para alcanzar el objetivo general.
- **RA-005**: LA JUSTIFICACIÓN deberá diferenciar aportes prácticos, técnicos, académicos y metodológicos sin afirmar beneficios no medidos.
- **RA-006**: EL ALCANCE deberá distinguir diseño, prototipo, implementación y validación.
- **RA-007**: LAS DELIMITACIONES deberán proteger la coherencia del trabajo frente a restricciones de tiempo y datos.
- **RA-008**: CADA CAPÍTULO y conclusión posterior deberá vincularse con al menos un objetivo específico.
- **RA-009**: LA CARACTERIZACIÓN DEL PROBLEMA deberá seguir la secuencia metodológica de identificación, descripción y formulación presentada en la guía del docente.
- **RA-010**: LA IDENTIFICACIÓN deberá representar visualmente las causas del problema mediante un diagrama de Ishikawa.
- **RA-011**: LA DESCRIPCIÓN deberá organizar causas, problema central y efectos mediante un árbol de problemas, sin presentar como hechos impactos empresariales no medidos.

## Criterios de aceptación

- Existe una única formulación principal del problema.
- El título, la pregunta y el objetivo general utilizan el mismo núcleo conceptual.
- Cada objetivo específico produce un entregable identificable.
- La justificación no depende de afirmar resultados todavía inexistentes.
- El alcance permite completar una monografía defendible sin implementar el módulo.
- La implementación posterior puede incorporarse sin reformular el problema central.
- Los cambios AS-IS/TO-BE están correctamente diferenciados.
- Las decisiones pendientes que puedan modificar objetivos se resuelven antes de aprobar esta spec.
- El Ishikawa coincide con el problema central y sus categorías se explican en el texto.
- El árbol de problemas conserva correspondencia con el Ishikawa, distingue causas y efectos y no fabrica evidencia organizacional.

## Decisiones consolidadas

- El caso se aplicará al contexto de una operadora de turismo con datos simulados, sin atribuir evidencia a una empresa real.
- La estructura institucional suministrada no exige hipótesis ni idea a defender; no se añadirá salvo instrucción posterior del docente.
- La variable predictiva principal será la cantidad de turistas esperada por salida.
- La ocupación será un indicador derivado de turistas esperados y capacidad planificada.
- La validación mínima utilizará trazabilidad, consistencia técnica, escenarios de decisión y prototipos.
- El juicio de expertos será opcional y solo se documentará si efectivamente se realiza.
- La norma bibliográfica será APA, séptima edición, subordinada a requisitos formales específicos de la plantilla institucional.
- Para la caracterización del problema, la guía metodológica del docente será la referencia estructural principal; la monografía de cohorte anterior se utilizará solo como ejemplo de aplicación y presentación.

## Dudas abiertas

- Ninguna que impida aprobar esta spec. La terminología podrá afinarse editorialmente sin alterar el problema ni los objetivos.
