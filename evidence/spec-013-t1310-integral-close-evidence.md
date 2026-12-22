# Evidencia de cierre integral — SPEC 013 / T-1310

Fecha: 2026-11-25

## Resultado

- Backend: 25 suites y 177/177 pruebas aprobadas.
- Frontend: 17 archivos y 84/84 pruebas aprobadas.
- Build backend: aprobado.
- Build frontend: aprobado.
- Lint dirigido sobre los archivos corregidos: aprobado sin errores.
- Navegador: comprobados Reportes y Analítica en presentación normal y ancho reducido.

## Comprobaciones visuales

- El gráfico mensual conserva una escala resumida y legible.
- Las tarjetas de Reportes se reorganizan sin cubrir el gráfico en ancho reducido.
- El encabezado analítico y la tabla se adaptan sin cortar información esencial.
- La tabla mantiene paginación de 20 filas, orden de atención y desplazamiento horizontal explícito cuando resulta necesario.
- El mensaje singular visible es `Falta 1 turista`; no aparece `Faltan 1 turistas`.

## Incidencias de ejecución

El primer intento de pruebas backend no pudo iniciar MongoDB temporal dentro del entorno restringido y un intento de build no pudo reemplazar `dist`. Las repeticiones habilitadas aprobaron sin cambios de código, por lo que se clasifican como incidencias del entorno y no como regresiones.

El build frontend informa un paquete grande. No impide el build ni afecta el cierre funcional; queda como mejora futura de distribución de código.
