# SPEC 000 — Definición de la monografía

## Estado

Aprobada el 2026-11-09.

## Título vigente

**Diseño de una aplicación web de analítica descriptiva y predictiva para apoyar la planificación comercial y operativa de salidas turísticas en una operadora de turismo**

## Contexto

Una operadora de turismo necesita transformar los datos de su operación en información útil para planificar sus salidas. La gestión transaccional permite administrar elementos como turistas, destinos, paquetes y reservas, pero la planificación comercial y operativa requiere indicadores, tendencias, estimaciones y mecanismos de apoyo a decisiones.

La investigación formulará el diseño integral de una aplicación web con analítica descriptiva y predictiva. La solución se respaldará con la aplicación desarrollada por el autor y, según el avance técnico, con un prototipo funcional del módulo analítico.

## Propósito de esta spec

Establecer el contrato general del trabajo antes de formular el problema definitivo, redactar capítulos o implementar el módulo analítico.

## Usuarios y beneficiarios preliminares

- Responsable comercial de la operadora.
- Responsable de planificación u operaciones.
- Administrador de la aplicación.
- Personal que consulta el estado y demanda de las salidas turísticas.

Los roles exactos y sus decisiones se confirmarán durante el diagnóstico.

## Resultado académico principal

Un diseño documentado y trazable de una aplicación web que integre:

- Gestión de la información necesaria para la planificación.
- Analítica descriptiva comercial y operativa.
- Analítica predictiva aplicada a la cantidad de turistas esperada por salida, con ocupación como indicador derivado de la capacidad planificada.
- Indicadores y visualizaciones para apoyar decisiones.
- Arquitectura, modelo de datos, componentes, interfaces e integración.
- Estrategia de validación de la propuesta.

## Requisitos académicos

- **RA-1**: LA MONOGRAFÍA deberá formular un problema de investigación concreto relacionado con la planificación comercial y operativa de salidas turísticas.
- **RA-2**: LA MONOGRAFÍA deberá definir una pregunta de investigación, un objetivo general y objetivos específicos coherentes entre sí.
- **RA-3**: LA MONOGRAFÍA deberá justificar la pertinencia técnica, académica y práctica de la solución propuesta.
- **RA-4**: LA MONOGRAFÍA deberá sustentar la propuesta con fundamentos sobre turismo, planificación, analítica descriptiva, analítica predictiva y sistemas de apoyo a decisiones.
- **RA-5**: LA MONOGRAFÍA deberá declarar y justificar el enfoque, tipo, métodos, técnicas, datos y procedimiento de la investigación.
- **RA-6**: LA MONOGRAFÍA deberá diseñar integralmente el módulo analítico sin recortar su contenido por limitaciones de implementación.
- **RA-7**: LA MONOGRAFÍA deberá distinguir los elementos diseñados, implementados, probados y pendientes.
- **RA-8**: LA MONOGRAFÍA deberá relacionar cada conclusión con los objetivos y con evidencia presentada en el trabajo.
- **RA-9**: SI se utilizan datos ficticios o simulados, ENTONCES LA MONOGRAFÍA deberá identificarlos y explicar su finalidad y limitaciones.
- **RA-10**: SI se alcanza una implementación funcional, ENTONCES LA MONOGRAFÍA la presentará como prototipo y evidencia de viabilidad del diseño.

## Requisitos técnicos de alcance

- **RT-1**: EL DISEÑO deberá considerar los procesos y datos de turistas, destinos, paquetes, tipos de tour, reservas y salidas que resulten pertinentes.
- **RT-2**: EL DISEÑO deberá especificar indicadores comerciales y operativos accionables.
- **RT-3**: EL DISEÑO deberá incluir análisis descriptivo con filtros, comparaciones y tendencias.
- **RT-4**: EL DISEÑO deberá incluir un componente predictivo orientado a una variable de planificación claramente definida.
- **RT-5**: EL DISEÑO deberá especificar los datos de entrada, transformación, salida y visualización del componente predictivo.
- **RT-6**: EL DISEÑO deberá explicar la integración entre datos, backend, frontend y componentes analíticos.
- **RT-7**: EL DISEÑO deberá incluir manejo de estados sin datos, errores y resultados insuficientes para predecir.
- **RT-8**: EL PROTOTIPO, si se implementa, deberá poder incorporarse sin romper los flujos operativos existentes relevantes para la demostración.

## Estrategia de implementación

1. Confirmar el alcance académico.
2. Revisar de manera focalizada frontend, backend y base de datos.
3. Registrar los cambios necesarios en el modelo objetivo TO-BE.
4. Diseñar por completo el módulo analítico y terminar una versión académica defendible.
5. Implementar posteriormente y de forma incremental sin reducir el diseño acordado.
6. Incorporar evidencia técnica a la monografía solo cuando el estado verificable del cambio lo permita.
7. Registrar la deuda técnica ajena al módulo para una fase posterior.

## Fuera de alcance inicial

- Refactorización general del frontend o backend.
- Rediseño de autenticación o autorización que actualmente funcionan.
- Corrección de defectos sin relación con el módulo analítico.
- Afirmar que el prototipo es un producto listo para producción.
- Política de cancelación como funcionalidad, salvo decisión académica posterior respaldada por datos.
- Despliegue productivo como requisito para aprobar el diseño.

## Evidencias previstas

- Repositorios e historial de desarrollo del autor.
- Diagnóstico técnico y funcional de la aplicación.
- Diccionario y evaluación de datos disponibles.
- Matriz de indicadores y decisiones.
- Arquitectura y modelo de datos propuestos.
- Diseño del proceso analítico y predictivo.
- Prototipos de interfaz y, si se concreta, demostración funcional.
- Pruebas o validaciones acordes con el estado alcanzado.
- Matriz final de trazabilidad entre objetivos, propuesta y resultados.

## Criterios de finalización de la SPEC 000

- Título, modalidad y alcance principal confirmados.
- Límites entre diseño, prototipo e implementación claramente definidos.
- Contenido analítico mínimo comprometido sin ambigüedades sustanciales.
- Estrategia de estabilización técnica aceptada.
- Dudas que afectan el problema, los objetivos o el alcance trasladadas a la siguiente spec o resueltas.
- Constitución y memoria coherentes con esta spec.

## Dudas abiertas

- Identidad y características del caso de estudio: operadora real, caso hipotético o caso anonimizado.
- Decisiones comerciales y operativas concretas que debe apoyar la solución.
- Definición exacta de “salida turística” en el dominio y su representación actual en los datos.
- Variable objetivo definitiva del componente predictivo.
- Periodo de análisis y granularidad temporal.
- Indicadores definitivos y prioridad de usuarios.
- Estrategia de validación académica permitida por el diplomado.
- Normas de formato y citación definitivas exigidas para la entrega.
