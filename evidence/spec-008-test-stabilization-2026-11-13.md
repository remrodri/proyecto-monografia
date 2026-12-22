# Evidencia — estabilización mínima de pruebas

## Alcance

Resolución de BL-01 y BL-02 antes de T-805. No se modificaron modelos de salida, autenticación, contratos API ni SPEC 007.

## Cambios

### Backend

- `src/modules/booking/service/BookingService.ts`: se reemplazó `nanoid(12)` por `randomBytes(9).toString("base64url")` de Node, conservando el formato `RSV-` más 12 caracteres seguros para URL.
- `tests/generateBookingCode.test.ts`: verifica 100 códigos únicos y el patrón heredado.
- La dependencia `nanoid` permanece instalada pero sin uso; retirarla no es requisito para habilitar Jest y se evita ampliar el diff de paquetes.

### Frontend

- `vite.config.ts`: se excluyeron únicamente los cinco archivos heredados totalmente comentados.
- `src/testInfrastructure.test.ts`: prueba activa mínima que confirma la ejecución de Vitest.
- Los archivos heredados no se borraron ni se presentaron como pruebas válidas.

## Verificación

| Componente | Comando | Resultado |
|---|---|---|
| Backend | `npm run build` | Exit 0. |
| Backend | `npm test -- --runInBand` | Exit 0; 2 suites, 3 pruebas aprobadas. |
| Frontend | `npm run build` | Exit 0; advertencia preexistente de bundle grande. |
| Frontend | `npm test -- --run` | Exit 0; 1 suite, 1 prueba aprobada. |

## Preservación de cambios del autor

- Backend conserva `.vscode/settings.json` modificado y `src/database/mongo_dump/` sin seguimiento.
- Frontend conserva `package-lock.json` modificado.
- Ninguno de esos cambios forma parte de esta estabilización.

## Deuda observada fuera de alcance

La suite de autenticación muestra en consola el documento de usuario de prueba y el JWT por `console.log` heredados en auth. Debe retirarse antes de una entrega productiva, pero no bloquea el módulo analítico y modificar autenticación está expresamente diferido.

## Estado

- BL-01: `IMPLEMENTADO` y `PROBADO` en el alcance de compatibilidad Jest.
- BL-02: `IMPLEMENTADO` y `PROBADO` en el alcance de ejecución Vitest.
- No se declara validación productiva.
