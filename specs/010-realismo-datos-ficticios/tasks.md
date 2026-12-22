# Tareas — SPEC 010

- [x] **T-1001. Definir y auditar el contrato de realismo visual.** Relación: todos los requisitos.
- [x] **T-1002. Implementar perfiles ficticios deterministas.** Relación: RT-1001, RT-1003; RA-1001, RA-1002.
  - Nombres, apellidos, nacionalidades, documentos, teléfonos, correos y fechas de nacimiento plausibles, variados, ficticios y reproducibles.
- [x] **T-1003. Implementar actualización segura de turistas existentes.** Relación: RT-1003, RT-1004, RT-1006.
  - 3.309 turistas actualizados; segunda ejecución con 0 cambios; huella de relaciones preservada; respaldos en `.local-backups/`.
- [x] **T-1004. Corregir edad y retirar marcas visibles en frontend.** Relación: RT-1002, RT-1005.
  - Edad ISO/legada correcta, inválidos como `—`, chips y advertencias de procedencia ocultos en la aplicación.
- [x] **T-1005. Ejecutar pruebas, actualización local y auditorías.** Relación: todos los requisitos.
  - Backend 18/18 suites y 131/131 pruebas; frontend 11/11 archivos y 43/43 pruebas; comprobación directa con cero marcas visibles residuales.

## Condición de cierre

SPEC 010 se cerrará únicamente con auditoría final aprobada, datos locales actualizados de forma verificable y cero hallazgos críticos o importantes abiertos.
