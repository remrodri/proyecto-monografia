# Auditoría inicial T-818

Fecha: 2026-11-23  
Modo: solo lectura.  
Dictamen inicial: **REQUIERE CORRECCIÓN**.

## Evidencia revisada

- Estado inicial limpio de backend y frontend.
- Build backend aprobado.
- Build frontend aprobado con la advertencia conocida de tamaño del paquete.
- Suite frontend completa: 10 archivos, 41/41 pruebas aprobadas.
- Suite backend completa, repetida de forma aislada: 17 suites, 128/128 pruebas aprobadas.
- Contratos automáticos de autenticación, roles analíticos, reservas, turistas, salidas, simulación y analítica.

## Hallazgos

### I-01 — IMPORTANTE — El inicio de sesión escribe credenciales, usuario completo y token en la salida del servidor

`AuthController.login` registra `req.body` y el token emitido, mientras `AuthRepository.findByEmail` registra el documento completo del usuario. La ejecución de regresión reprodujo en consola la contraseña recibida, el hash almacenado, datos personales y un JWT. Aunque los valores observados pertenecen a pruebas, las mismas instrucciones se ejecutan en el flujo normal y contradicen la detención por secretos/PII y la privacidad del proyecto.

Corrección mínima requerida: retirar exclusivamente esos tres registros sensibles, sin modificar autenticación, respuestas, roles ni contratos; repetir la prueba de login, suite backend y build.

### M-01 — MENOR — El primer arranque aislado de MongoDB temporal excedió el límite de cinco segundos

La primera ejecución completa falló en `beforeAll` antes de abrir la base temporal y produjo errores en cascada de limpieza. Tras habilitar la resolución del binario y repetir de forma aislada, la suite completa aprobó 128/128. Se clasifica como limitación reproducible del entorno frío, no como regresión funcional. No requiere cambio de código de aplicación.

### M-02 — MENOR — Advertencia conocida por tamaño del paquete frontend

El build genera correctamente, pero Vite informa un bloque superior a 500 kB. Es deuda preexistente de rendimiento y no demuestra ruptura de los flujos cubiertos por T-818. No se corrige en esta tarea.

## Regresiones funcionales

No se detectaron regresiones funcionales en las suites completas. La aprobación queda suspendida únicamente hasta cerrar I-01 y completar la verificación de recorridos locales prevista en el plan.

## Alcance preservado

No se inició T-819 ni se modificaron SPEC 009, datos, contratos analíticos, modelo predictivo, autenticación funcional o roles.
