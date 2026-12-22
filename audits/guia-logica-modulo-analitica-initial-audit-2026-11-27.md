# Auditoría inicial — Guía de lógica del módulo de Analítica

## Alcance

Revisión de solo lectura de `docs/guia-logica-modulo-analitica-backend-frontend.md` contra la implementación vigente del backend y frontend, los contratos analíticos, las reglas económicas y predictivas y los principios académicos del proyecto.

## Puertas aplicadas

- fidelidad con la implementación;
- separación de responsabilidades entre backend y frontend;
- claridad para exposición;
- estados técnicos y límites correctamente declarados;
- privacidad y decisión humana;
- ausencia de identificadores internos de gestión en el contenido expositivo;
- estructura y continuidad de títulos.

## Evidencia revisada

- rutas, controlador, servicio, repositorio y tipos del módulo backend;
- dominio de viabilidad y recomendación económica;
- construcción y servicio predictivo;
- cliente, contexto, pantalla principal y detalle del frontend;
- contratos y reglas documentadas del proyecto;
- estado vigente de los cambios analíticos.

## Hallazgos

### M-01 — MENOR — Jerarquía Markdown inconsistente

Las subsecciones `4.1` a `4.9` y `5.1` a `5.8` utilizan encabezados de segundo nivel, iguales a `4. Lógica del backend` y `5. Lógica del frontend`. Esto no altera el contenido, pero dificulta la navegación y la generación automática de una tabla de contenido.

**Corrección requerida:** convertir esas subsecciones a encabezados de tercer nivel.

## Comprobaciones sin hallazgo

- La guía atribuye cálculos, validación y reglas al backend.
- El frontend se describe como consumidor tipado y capa de presentación, sin atribuirle fórmulas de negocio.
- Los endpoints enumerados corresponden a las rutas implementadas.
- La tendencia, los cortes predictivos y la prevención de fuga temporal están descritos de forma coherente.
- Las fórmulas económicas coinciden con el dominio implementado.
- La viabilidad y la urgencia permanecen separadas.
- La decisión humana y `automaticDecision: false` están explícitos.
- Se declara el uso de datos ficticios y la ausencia de validación empresarial.
- No aparecen nombres de specs, tareas o archivos internos en el material expositivo.

## Dictamen

`AUDITADO CON UN HALLAZGO MENOR`. No existen hallazgos críticos ni importantes. La corrección formal debe aplicarse antes de la auditoría final.
