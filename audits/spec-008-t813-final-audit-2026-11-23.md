# Auditoría final de T-813

- Fecha: 2026-11-23.
- Modo: solo lectura sobre código, pruebas, contrato, artefacto y evidencia.
- Dictamen: **APROBADO**. No quedan hallazgos críticos ni importantes abiertos.

## Cierre de hallazgos

- I-01, recomendación dependiente de prueba: **cerrado**. Predictor, razón y configuración se deciden exclusivamente con validación. Una prueba cambia solo las etiquetas de `test` y confirma que la recomendación no varía.
- I-02, contrato y evidencia pendientes: **cerrado**. El contrato documenta `t813-v1`, líneas base, candidatos, protocolo, métricas, CLI, regla conservadora y límites. Se guardaron evidencia MD y artefacto JSON reproducible.
- M-01, regla conservadora no cubierta: **cerrado**. Se añadió un caso con línea base acumulada perfecta y los tres horizontes la conservan.

## Verificación final

- Entrada: `t812-v1`, `datasetHash` `8786e43a8fe23c2e6145ad2d6a7710076e6e4fb9917a9498d93efdc77835ae22`.
- Evaluación: `t813-v1`, `runHash` `84328dfb399b39e8f9a1abef5c97aafa625fca4af977d838c19a675d6280aa5d`.
- Muestras por horizonte: 280 entrenamiento, 60 validación y 60 prueba.
- Candidatos: ridge con tres lambdas y árbol con tres profundidades; complejidad acotada.
- Métricas: MAE primaria, RMSE y WAPE secundarias; WAPE nulo con denominador cero.
- Selección: no usa `test`; reentrena en `train + validation` después de elegir configuración.
- Recomendación: árbol a 30 días; acumulado al corte a 14 y 7 días.
- Resultado honesto: los candidatos no superan establemente al acumulado en 14 y 7 días y no se recomiendan allí.
- Predicciones: enteras, no negativas y sin truncamiento silencioso por capacidad.
- Privacidad: artefacto sin claves personales, credenciales o tokens; identificadores únicamente técnicos.
- MongoDB: solo lectura; no hubo escritura ni migración.
- Compatibilidad: no se modificaron API, frontend, autenticación, roles ni flujos transaccionales.

## Ejecuciones

- Build backend: aprobado.
- Pruebas específicas finales: 9/9.
- Regresión backend final: 16 suites, 116/116.
- Build frontend: aprobado; advertencia preexistente de tamaño de bundle.
- Regresión frontend: 7 archivos, 22/22.
- Dos evaluaciones finales: archivos idénticos, SHA-256 `73D3759A59E34BAF5E0A5EB3C127D4CC4823AFBB0617EF2A5D002A7991AD72D1`.

## Límites y deuda

- Datos ficticios: no existe validación empresarial ni evidencia causal de impacto.
- Los modelos son candidatos controlados, no una búsqueda exhaustiva.
- La línea base permanece como mejor opción en dos horizontes; no es un fallo técnico.
- La publicación por API, estados de suficiencia/vigencia y consumo frontend corresponden a T-814 a T-817.
- La impresión de información sensible en logs de pruebas de autenticación es deuda preexistente ya registrada y no fue ampliada por T-813.
- No se inició T-814 y no hubo commit ni push.

## Decisión

T-813 queda `IMPLEMENTADA` y `PROBADA` técnicamente, no `VALIDADA` empresarialmente. La metodología es reproducible, preserva la separación cronológica y mantiene una recomendación conservadora cuando un modelo no mejora las líneas base.

