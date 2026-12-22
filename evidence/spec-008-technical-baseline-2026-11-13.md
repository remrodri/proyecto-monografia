# Evidencia — línea base técnica de SPEC 008

## Fecha y alcance

- Fecha: 2026-11-13.
- Tareas: T-802 y T-803.
- Modo: inspección y ejecución de comandos; no se editaron fuentes del backend ni frontend.

## Repositorios

| Componente | Rama y seguimiento | Commit base |
|---|---|---|
| Backend | `feature/analitica-turistica...origin/feature/analitica-turistica` | `7cb1483f4d29274190e981ca76fdfb6f1d5258b6` |
| Frontend | `main...origin/main` | `ed2f36243d52108d0f0b0cb9ae02a0e61274956c` |

Las operaciones Git que recorren estos repositorios requieren acceso fuera de la raíz de escritura de la sesión Codex. Con el acceso aprobado, `git status` funciona normalmente; `core.bare=false` en ambos repositorios. Por tanto, no existe evidencia de repositorios bare o dañados.

## Cambios preexistentes preservados

### Backend

- Modificado: `.vscode/settings.json`.
- Sin seguimiento: `src/database/mongo_dump/`.

### Frontend

- Modificado: `package-lock.json`.

Los estados antes y después de build/pruebas son iguales. Estos cambios se consideran del autor, no se revierten ni se mezclarán con el módulo sin revisión específica.

## Build y pruebas

| Componente | Comando | Resultado |
|---|---|---|
| Backend | `npm run build` | Exit 0; TypeScript compila. |
| Backend | `npm test -- --runInBand` | Exit 1; 1 suite detectada, 0 pruebas ejecutadas. Jest/CommonJS falla al importar `nanoid` ESM desde `BookingService.ts`. |
| Frontend | `npm run build` | Exit 0; TypeScript y Vite compilan 13 719 módulos. |
| Frontend | `npm test -- --run` | Exit 1; 5 archivos detectados, 0 pruebas ejecutadas porque no contienen suites activas. |

## Observaciones no bloqueantes

- Vite generó un bundle principal aproximado de 3,17 MB y emitió advertencia por chunks mayores a 500 kB. Se registra como deuda de rendimiento posterior, salvo que afecte de manera comprobable el módulo.
- La primera ejecución de Vitest recibió por error `--runInBand`, opción de Jest; ese intento se descartó y se repitió con `--run`.

## Bloqueadores candidatos para T-804

1. La incompatibilidad Jest–`nanoid` impide crear una línea de regresión ejecutable en backend.
2. Los cinco archivos vacíos/comentados impiden una línea de regresión ejecutable en frontend.

T-804 deberá decidir la corrección mínima. No se autoriza reactivar pruebas obsoletas sin revisar primero sus contratos actuales.

## Conclusión

Los dos repositorios compilan y conservan sus cambios preexistentes. La infraestructura de pruebas no proporciona hoy pruebas ejecutables; esta condición debe estabilizarse en forma focalizada antes de agregar pruebas del módulo.
