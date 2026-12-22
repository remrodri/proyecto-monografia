# Plan — skill OpenCode para el ciclo SDD de la aplicación

## Objetivo

Crear una skill local y reutilizable que permita a OpenCode implementar tareas técnicas de SPEC 008 sin perder el contrato documental ni mezclar alcance, siguiendo obligatoriamente `Plan → Build → Auditoría inicial → Corrección → Auditoría final`.

## Entregables

- `.opencode/skills/ciclo-sdd-aplicacion/SKILL.md`.
- Una referencia con mapa de repositorios, fuentes de verdad y restricciones locales.
- Actualización de `AGENTS.md` para reconocer la skill de OpenCode junto a la skill de Codex.
- Validación estructural con el validador de skills y revisión semántica del flujo.
- Auditorías inicial y final en `audits/`.

## Criterios de aceptación

1. OpenCode puede descubrirla por el ID `ciclo-sdd-aplicacion` desde la raíz de `proyecto-monografia`.
2. Obliga a leer el contexto vigente antes de editar código.
3. Separa construcción, auditoría y corrección.
4. No permite modificar SPEC 007 de forma implícita.
5. Preserva cambios preexistentes y secretos.
6. Exige builds, pruebas y evidencia proporcional.
7. No autoriza commit, push, migración destructiva ni despliegue sin solicitud explícita.
8. Solo actualiza tareas y estados después de una auditoría final aprobada.

## Exclusiones

- Implementar T-805.
- Modificar backend o frontend.
- Instalar OpenCode o alterar su configuración global.
- Crear scripts que ejecuten cambios automáticamente.
