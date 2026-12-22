# Auditoría inicial de T-814

- Fecha: 2026-11-23.
- Modo: solo lectura sobre contrato, implementación y 11 pruebas específicas.
- Dictamen inicial: **REQUIERE CORRECCIONES**.

## Hallazgos

### I-01 — IMPORTANTE — El artefacto se tipa, pero no se valida en ejecución

El servicio carga el JSON de T-813 y confía en su conversión TypeScript. Un archivo sustituido, incompleto o de otra versión podría publicarse sin comprobar `modelVersion`, `datasetVersion`, `datasetHash`, `runHash` y los tres horizontes.

**Corrección requerida:** validar identidad, estructura mínima, hashes esperados y horizontes al construir el servicio; fallar como error técnico si no coincide. Añadir prueba negativa con artefacto alterado.

### I-02 — IMPORTANTE — Contrato y evidencia T-814 todavía no están documentados

El contrato documental termina en T-813. Faltan rutas, parámetros, sobre, estados, semántica de la banda MAE, vigencia, errores, privacidad y resultados de verificación directa.

**Corrección requerida:** actualizar el contrato y crear evidencia reproducible antes del cierre.

### M-01 — MENOR — `dataOrigin` puede confundirse con el origen de la salida

La respuesta fija `dataOrigin: simulated` para describir el artefacto. En estado `no-data` por una salida `legacy`, el consumidor no puede distinguir ese origen del origen del modelo.

**Corrección requerida:** añadir `departureDataOrigin` como contexto separado y documentar que `dataOrigin` corresponde al artefacto analítico.

## Observaciones aceptadas

- La generación de predictores carga las tres colecciones analíticas y reconstruye el registro en memoria por solicitud. Con 425 salidas el volumen es acotado y el navegador recibe solo un agregado; se registra como deuda de escalabilidad, sin SLA empresarial.
- La banda `±MAE` está etiquetada como `test-mae-band` y advertida como no probabilística.
- Una predicción superior a capacidad se conserva y genera advertencia.
- `stale-model` no publica cifra, y los demás estados no inventan estimaciones.
- Frontend, T-815, autenticación y flujos transaccionales permanecen fuera de alcance.

