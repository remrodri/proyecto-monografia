# Evidencia T-1308 — Compatibilidad y exclusiones

## Cálculos y decisiones

El caso económico de control conservó Bs 2.800 de costos fijos, Bs 150 de costo variable, Bs 350 de aporte unitario, mínimo 8 y resultado confirmado Bs 700 para 10 turistas. Los archivos de fórmulas económicas y predicción no presentan cambios de SPEC 013. `automaticDecision` permanece fijado en `false`.

## Contrato y paginación

- Una petición anterior sin `order` conserva `chronological`.
- `attention` es aceptado como ampliación opcional.
- Un orden desconocido es rechazado.
- El contrato descriptivo conserva `1.1.0` y los indicadores existentes.
- La ampliación `attention` no sustituye campos anteriores.

## Autenticación, roles y privacidad

Todas las rutas analíticas continúan encadenando `authMiddleware` y `analyticsRoleGuard`. Los roles permitidos siguen siendo `administrador` y `operador de ventas`; guía permanece excluida. Ningún archivo de autenticación, seguridad o roles fue modificado.

Una consulta real de 20 salidas no expuso `email`, `phone`, `password`, `token`, `touristsIds`, `paymentIds` ni comprobantes. Solo añade estado agregado de atención.

## Base de datos e interfaz

Conteos antes y después de la auditoría de solo lectura:

| Colección | Antes | Después |
|---|---:|---:|
| Date_Ranges | 425 | 425 |
| Bookings | 1480 | 1480 |
| Tourists | 3335 | 3335 |

La revisión de cambios no encontró modificaciones en fórmulas, modelos predictivos, autenticación o seguridad. Los valores de fondo y opacidad de paneles se conservaron; las apariciones de `opacity` añadidas corresponden únicamente a textos secundarios. Material UI, rutas e identidad visual permanecen.

## Pruebas

- Bloque frontend: 12/13 aprobaron en ejecución conjunta; una prueba funcional excedió cinco segundos sin fallo de aserción.
- Repetición aislada de esa prueba: aprobada en 5,94 segundos con límite de 12 segundos.
- Resultado funcional acumulado: 13/13 aprobado.
- Tipado backend y frontend: aprobado sin emitir archivos.
- Builds: no ejecutadas, reservadas para T-1310.

## Estado de publicación

El frontend de T-1307 está comprometido. El backend conserva localmente archivos de T-1304/T-1306 sin commit ni push. Se registra como pendiente operativo del autor; no altera el dictamen de compatibilidad del código auditado.

