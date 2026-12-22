# Contexto técnico local

## Fuentes de verdad

- Contrato activo de implementación: `specs/008-prototipo-funcional-analitica/`.
- Diseño técnico de origen: `specs/004-diseno-solucion-analitica/`.
- Estado de cambios: `docs/change-status.md`.
- Decisiones confirmadas: `MEMORY.md`.
- Matriz AS-IS → TO-BE: `evidence/spec-008-t804-as-is-to-be-matrix.md`.
- Línea base: `evidence/spec-008-technical-baseline-2026-11-13.md`.

Todas las rutas anteriores son relativas a `C:/Users/remrodri/Github/proyecto-monografia`.

## Repositorios relacionados

| Componente | Ruta local |
|---|---|
| Gobierno SDD y monografía | `C:/Users/remrodri/Github/proyecto-monografia` |
| Backend | `C:/Users/remrodri/Github/tourOperatorExpress` |
| Frontend | `C:/Users/remrodri/Github/tourOperatorReactMui` |

OpenCode debe iniciarse desde `proyecto-monografia` para descubrir esta skill automáticamente. Si trabaja desde otro repositorio, carga explícitamente la skill por su ruta o configura ese workspace antes de editar.

## Estado protegido conocido

- Backend: preservar `.vscode/settings.json` modificado y `src/database/mongo_dump/` sin seguimiento.
- Frontend: preservar `package-lock.json` modificado.
- Verificar siempre el estado actual; esta lista puede quedar obsoleta.
- `.env` es local, secreto e ignorado. Nunca mostrar ni versionar sus valores.

## Decisiones vigentes de SPEC 008

- `Date_Ranges` evoluciona aditivamente; se conservan `dates` y `dateRangeId` durante la compatibilidad.
- Canon de reservas: `pending`, `confirmed`, `cancelled`, `completed`; `paid` es solo alias legado de `confirmed`.
- Analytics cuenta turistas mediante `touristsIds`, separa ingreso reservado de pagos y no expone PII.
- El acceso analítico previsto es para `administrador` y `operador de ventas`; guía queda fuera.
- Autenticación global, cancelación, deuda no relacionada, despliegue y OKR están fuera de alcance salvo cambio explícito de spec.

## Validación base

- Backend: `npm run build` y `npm test -- --runInBand`.
- Frontend: `npm run build` y `npm test -- --run`.
- No ocultar regresiones con `passWithNoTests`, pruebas omitidas o exclusiones nuevas no planificadas.
