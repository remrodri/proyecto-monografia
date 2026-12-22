# Auditoría inicial — T-804 contratos AS-IS → TO-BE

## Alcance

Auditoría de solo lectura de `evidence/spec-008-t804-as-is-to-be-matrix.md` contra T-804, RT-801 a RT-803, RT-814, SPEC 004, SPEC 008 y las puertas de diseño técnico.

## Resultado general

La matriz caracteriza correctamente salidas, reservas, turistas, pagos, paquetes, reportes, respuestas API y pruebas. Distingue el dump ficticio de una base real, conserva compatibilidad y mantiene SPEC 007 fuera del alcance.

## Hallazgos

### H-804-01 — IMPORTANTE — Contrato de roles incompleto

RT-814 exige reutilizar autenticación y roles existentes. La matriz identifica `authMiddleware`, pero no documenta el contenido real del token, la forma en que el frontend reconoce el rol ni los nombres de roles que podrían autorizar analytics. La frase “si el contrato existente permite” deja el requisito sin decisión verificable.

**Corrección requerida:** inspeccionar JWT, middleware, tipos/contexto frontend y roles del dump sin exponer credenciales; fijar qué puede reutilizarse y qué queda pendiente de una decisión posterior.

### H-804-02 — IMPORTANTE — Lista de archivos aún aproximada

La condición de terminado de T-804 pide archivos exactos. La matriz enumera varios directorios completos y consumidores generales, pero no congela una lista inicial de archivos candidatos para T-805 y la estabilización de pruebas.

**Corrección requerida:** añadir una lista explícita de archivos que pueden cambiar en el siguiente bloque y separar los que solo serán consultados.

## Aspectos aprobados

- Perfil no personal del dump con conteos reproducibles.
- Canon `confirmed` con alias legado `paid`.
- Separación entre turistas, reservas, ingreso reservado y pagos.
- Evolución aditiva de `Date_Ranges` y migración con dry-run.
- Lista cerrada de bloqueadores BL-01 a BL-06.
- Ausencia de cambios funcionales durante T-804.

## Dictamen

`REQUIERE CORRECCIÓN`. No existen hallazgos críticos; H-804-01 y H-804-02 deben cerrarse antes de completar T-804.
