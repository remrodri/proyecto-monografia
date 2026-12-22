# Auditoría inicial integral — SPEC 008 / T-821

Fecha: 2026-11-23  
Dictamen inicial: **NO APROBADA hasta corregir dos hallazgos importantes**.

## Evidencia revisada

- Contrato, plan y tareas de SPEC 008.
- Matriz T-820 con 17 RT, 5 RA y 13 CAM.
- Auditorías y evidencias T-801–T-820.
- `docs/change-status.md`, `MEMORY.md` y gobierno documental de SPEC 009.
- Código y pruebas de los HEAD backend `52f7857` y frontend `21bd78c`.
- Build backend y frontend; suites completas backend y frontend.
- Seguimiento de archivos `.env` y búsqueda dirigida de secretos.

## Resultados técnicos repetidos

| Comprobación | Resultado |
|---|---|
| Build backend | Aprobado, código 0 |
| Pruebas backend | 17/17 suites; 129/129 pruebas |
| Build frontend | Aprobado, código 0 |
| Pruebas frontend | 10/10 archivos; 41/41 pruebas |
| Advertencia frontend | Paquete principal de 3.221,65 kB; deuda ya conocida, no bloqueante |
| Secretos | No se hallaron credenciales en los repositorios funcionales; el `.env` frontend versionado contiene solo una URL pública |

El primer intento de build fue rechazado por permisos de escritura del entorno sobre `dist` y temporales de Vite. Tras habilitar únicamente esas superficies, ambos builds finalizaron correctamente; no se clasifica como fallo del producto.

## Hallazgos

### H-821-01 — Importante — Gobierno documental obsoleto en SPEC 008

`spec.md` todavía presenta SPEC 007 como ciclo vigente, condiciona OKR a T-705–T-708 y dirige RT-817 hacia SPEC 007. Sin embargo, `docs/change-status.md` establece que SPEC 007 es histórica y que SPEC 009 gobierna el manuscrito vigente. La contradicción afecta la interpretación académica del cierre.

**Corrección requerida:** conservar la referencia a SPEC 007 como antecedente histórico y declarar que SPEC 009 es el gobierno documental vigente. Mantener fuera de SPEC 008 la implementación de entidades o flujos OKR.

### H-821-02 — Importante — Alcance del plan superior al corte realmente aprobado

La fase descriptiva de `plan.md` ordena agregar anticipación y comparaciones, mientras T-810 y la evidencia de cierre las identifican expresamente como pendientes fuera del corte. El plan no puede declarar completado un alcance que conserva esos elementos como deuda.

**Corrección requerida:** limitar la fase ejecutada a tendencias y ritmo; registrar anticipación y comparaciones como ampliación futura no implementada.

### H-821-03 — Menor — `.env` frontend continúa versionado

El frontend ignora `.env`, pero el archivo sigue en el índice Git. La inspección sanitizada confirmó que contiene únicamente `VITE_API_BASE_URL`, una URL pública, y no una credencial. No viola RT-808, pero contradice la higiene de configuración esperada y una solicitud previa del proyecto.

**Corrección requerida:** crear `.env.example` con la variable pública y retirar `.env` del seguimiento sin borrar la copia local. Esta corrección no cambia el comportamiento de la aplicación.

## Pendientes aceptables que no bloquean

- Verificación visual integrada no repetida por indisponibilidad de la herramienta.
- Paquete frontend grande.
- Pruebas legacy comentadas o excluidas.
- Resumen DateManager por salida en vez de endpoint batch.
- `COLLSCAN` raíz acotado para consultas analíticas sin filtros.
- Reconstrucción predictiva bajo demanda.
- Anticipación y comparaciones analíticas adicionales.
- Ausencia deliberada de validación empresarial y despliegue productivo.

## Decisión

No se aprueba T-821 mientras H-821-01 y H-821-02 permanezcan abiertos. H-821-03 debe corregirse en el mismo cierre por ser segura, acotada y no funcional.
