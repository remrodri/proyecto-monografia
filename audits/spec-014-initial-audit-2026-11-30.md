# Auditoría inicial — SPEC 014

## Dictamen inicial

La implementación era funcional y las pruebas dirigidas aprobaban, pero se identificó un hallazgo importante de interpretación.

## Hallazgo importante corregido

El primer diseño elegía el umbral maximizando F1 de la clase positiva en un intervalo demasiado amplio. Esto podía declarar una situación favorable con probabilidades cercanas al 20–30 %, una lectura inadecuada para una persona administradora. Además, aplicaba pesos de clase aun cuando el desbalance era leve, lo que podía afectar la interpretación probabilística.

## Corrección

- El umbral se limita a 0,35–0,65 y se selecciona por exactitud balanceada de ambas clases en validación.
- Los pesos solo se activan cuando la razón de desbalance alcanza 1,5; en el dataset actual permanecen en 1.
- Se regeneró el artefacto y se repitieron pruebas, tipado y lint dirigidos.

