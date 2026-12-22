# Deuda técnica fuera del alcance inmediato

Este registro evita mezclar la estabilización del módulo analítico con una corrección general de la aplicación.

## Criterio

Un elemento se mueve desde esta lista a una spec activa únicamente cuando se demuestra que bloquea, altera datos o interfiere directamente con el nuevo módulo.

## Elementos registrados

- Revisar posteriormente autenticación y autorización de forma integral.
- Homogeneizar nombres, convenciones e interfaces entre frontend y backend.
- Reducir usos de `any` y tipos excesivamente opcionales.
- Retirar código comentado y duplicaciones después de estabilizar el módulo.
- Ampliar pruebas de los módulos transaccionales.
- Revisar el diseño general de carga de colecciones completas en el frontend.
- Revisar aspectos generales de seguridad, rendimiento y despliegue que no sean requisito de la demostración académica.

## Exclusiones confirmadas

- La política de cancelación no se habilitará como parte del nuevo módulo.
- El funcionamiento actual del inicio de sesión no se refactorizará en esta etapa.
