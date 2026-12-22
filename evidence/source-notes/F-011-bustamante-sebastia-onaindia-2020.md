# Nota de fuente F-011

## Referencia

Bustamante, A., Sebastiá, L., & Onaindía, E. (2020). BITOUR: A business intelligence platform for tourism analysis. *ISPRS International Journal of Geo-Information, 9*(11), 671. https://doi.org/10.3390/ijgi9110671

## Acceso y verificación

- Nivel de acceso: texto completo.
- Procedencia: PDF de acceso abierto del sitio editorial.
- Fecha de revisión: 2026-11-10.
- Metadatos verificados: autores, año, título, revista, volumen, número, artículo y DOI.
- Tipo documental: artículo de diseño e implementación de plataforma.

## Propósito del estudio

Diseñar y desarrollar BITOUR, una plataforma de inteligencia de negocios que integra datos abiertos y colaborativos para analizar destinos turísticos y apoyar decisiones.

## Aportes utilizables

1. Presenta una metodología en tres fases: análisis de requisitos, diseño de la solución e implementación/despliegue.
2. Define una arquitectura BI de cuatro capas: fuentes y ETL, integración, procesamiento y visualización.
3. Explicita la necesidad de definir dimensiones, métricas y granularidad antes de construir el almacenamiento analítico.
4. Integra fuentes heterogéneas en un almacén común, procesa los datos y publica resultados mediante una aplicación web.
5. Separa funciones de administración y preparación de datos de las tareas de análisis y visualización del usuario analista.

## Evidencia metodológica relevante

- Diseño: desarrollo y despliegue de una plataforma BI aplicada a destinos.
- Fuentes: OpenStreetMap, Twitter, Tripadvisor y Airbnb.
- Integración: almacén de datos relacional y espacial.
- Procesamiento: rutinas analíticas y estructuras OLAP.
- Salida: gráficos, tablas, filtros y visualización geográfica en entorno web.

## Límites para esta monografía

- Analiza destinos y comportamiento a partir de datos sociales, geográficos y de alojamiento; no operaciones, reservas ni salidas de una operadora.
- Sus fuentes colaborativas presentan problemas propios de calidad y disponibilidad que no equivalen a los registros transaccionales del proyecto.
- La arquitectura sirve como antecedente conceptual; sus tecnologías y modelo de datos no deben copiarse como decisión obligatoria.
- No aborda la predicción de cantidad de turistas por salida.

## Valoración de calidad y uso admisible

| Criterio | Puntuación | Justificación |
|---|---:|---|
| Autoridad y publicación | 2 | Artículo académico de acceso abierto con DOI verificable |
| Pertinencia temática | 2 | Plataforma BI turística web con arquitectura explícita |
| Transparencia metodológica | 2 | Describe requisitos, diseño, capas, datos, procesamiento y despliegue |
| Actualidad o vigencia | 1 | Arquitectura vigente como antecedente, aunque algunas fuentes/tecnologías han cambiado |
| Correspondencia con la afirmación | 2 | Respaldo directo para integración por capas y visualización web |
| **Total** | **9/10** | |

**Uso admisible:** fundamentar una arquitectura analítica por capas, el flujo desde fuentes hasta visualización web y la definición previa de granularidad, métricas y dimensiones.

**Uso no admisible:** afirmar que BITOUR valida la arquitectura tecnológica exacta del proyecto, la calidad de sus datos simulados o el modelo de turistas por salida.

## Ubicación prevista

- Capítulo II, sección 2.3.
- Objetivo OE-3 y fundamento previo del diseño arquitectónico.

## Decisión

Incluir en el núcleo de síntesis por su evidencia concreta de plataforma y arquitectura BI turística. Mantener claramente separadas su unidad de destino y la unidad por salida de esta monografía.
