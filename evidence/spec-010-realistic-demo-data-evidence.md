# Evidencia — SPEC 010 / Datos ficticios visualmente realistas

Fecha: 2026-11-23  
Estado: **IMPLEMENTADO Y PROBADO TÉCNICAMENTE; NO VALIDADO EMPRESARIALMENTE**.

## Resultado construido

- Perfil `tourist-identity-v1` determinista a partir del identificador técnico estable.
- Nombres y apellidos ficticios plausibles, nacionalidades variadas, documentos compatibles con formularios, teléfonos de ocho dígitos, correos reservados en `example.com` y fechas de nacimiento entre 1950 y 2006.
- Procedencia interna `dataOrigin=simulated`, `simulationId`, semilla y relaciones conservadas.
- Edad calculada desde `YYYY-MM-DD`, `DD-MM-YYYY` o `DD/MM/YYYY`; fecha inválida o futura se representa como `—`.
- La aplicación ya no muestra chips, advertencias, nombres, documentos, nacionalidades, notas ni actividades con marcas visibles de simulación.
- La monografía y la documentación técnica continúan declarando que los datos son ficticios.

## Actualización local reproducible

| Control | Resultado |
|---|---|
| Turistas simulados encontrados | 3.309 |
| Turistas actualizados | 3.309 |
| Registros pendientes tras aplicar | 0 |
| Segundo dry-run | 0 cambios; 3.309 sin cambios |
| Huella de relaciones antes/después | `a0c5d1f5e7e52c8d92f8b8313df9a5217b87e5fe252474268658ed0638fa615c` |
| Relaciones preservadas | Sí |
| Notas de reserva actualizadas | 1.454 |
| Paquetes con actividades actualizadas | 8 |
| Actividades actualizadas | 15 |
| Segundo dry-run de textos | 0 cambios |

Los respaldos se conservaron únicamente en `.local-backups/tourist-identities-20261123/` y `.local-backups/visible-labels-20261123/`, ambas fuera del seguimiento Git.

## Verificación directa

La consulta de cierre sobre MongoDB devolvió:

- turistas con `Simulado`, `Registro`, `SIM-*` o correo `.invalid`: 0;
- reservas con notas que contienen `simulad`: 0;
- actividades de paquetes que contienen `simulad`: 0.

## Pruebas y builds

| Superficie | Resultado |
|---|---|
| Backend build | Aprobado |
| Backend pruebas | 18/18 suites; 131/131 |
| Frontend build | Aprobado |
| Frontend pruebas | 11/11 archivos; 43/43 |
| Pruebas específicas frontend | edad y analítica: 15/15 |

El primer intento de Mongo temporal en entorno restringido agotó el tiempo de arranque; la repetición con acceso local habilitado aprobó tanto las pruebas específicas como la regresión completa.

## Límite consciente

No se fusionaron turistas entre reservas para crear recurrencia. Esa operación modificaría cardinalidades e indicadores ya cerrados en SPEC 008. La cantidad de viajes permanece coherente con las relaciones actuales y la recurrencia queda como ampliación futura opcional.
