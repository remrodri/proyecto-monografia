# SPEC 013 — Jerarquía decisional y simplificación de la interfaz

## Estado

`ESPECIFICADA — CAMBIO DE ALCANCE CON AUDITORÍA FINAL APROBADA` — 2026-11-24. Implementación pendiente.

## Propósito

Reorganizar la presentación del módulo de Analítica y corregir la legibilidad del reporte de recaudación para que una persona administradora identifique primero la situación de cada salida, el riesgo existente y la acción que conviene evaluar. Se preservarán cálculos, valores analíticos y transaccionales, identificadores, relaciones, contratos y alcance ya implementados; únicamente cambiarán los textos descriptivos ficticios autorizados por RT-1306.

## Principios de presentación

- Mostrar primero la conclusión administrativa y después su evidencia.
- Conservar el contenido analítico íntegro, pero revelar el detalle de forma progresiva.
- Diferenciar fecha de actualización del sistema, fecha de corte del análisis, fecha límite y fecha de salida.
- No emitir orientación retrospectiva como si fuera una recomendación vigente.
- Utilizar nombres, estados, fechas y resultados comprensibles sin depender solo del color.
- Mantener explícita la decisión humana y evitar repetir la misma advertencia.

## Requisitos técnicos

- **RT-1301 — Coherencia temporal:** una salida histórica se identificará como tal y se analizará con un corte igual o anterior a su inicio; la actualización actual del sistema no se confundirá con el corte histórico.
- **RT-1302 — Orientación temporal:** una salida histórica no recibirá una recomendación comercial vigente. Se mostrará una lectura retrospectiva basada en la información que estaba disponible antes de la salida.
- **RT-1303 — Resumen para decidir:** el detalle abrirá con situación, confirmados, mínimo final, faltantes, resultado planificado, fecha relevante y acción a evaluar.
- **RT-1304 — Evidencia progresiva:** demanda, estimación y viabilidad económica se organizarán en `Resumen para decidir`, `Demanda y estimación` y `Costos y punto de equilibrio`, mediante pestañas o secciones plegables accesibles.
- **RT-1305 — Mensaje principal único:** se consolidarán mínimo alcanzado, punto de equilibrio, evidencia, acción y decisión humana en una orientación principal sin duplicaciones.
- **RT-1306 — Nombres realistas persistidos:** la palabra `simulado` y sus variantes técnicas se retirarán tanto de la interfaz como de los campos descriptivos persistidos de paquetes, turistas, reservas, actividades y salidas ficticias incluidas. Los identificadores, relaciones y metadatos internos de procedencia no se modificarán. La documentación académica conservará la declaración de datos ficticios.
- **RT-1307 — Estados decisionales:** la tabla sustituirá `Ocupación disponible` por estados útiles, como `Sin reservas confirmadas`, `Faltan N turistas`, `Mínimo alcanzado`, `Capacidad completa` o `Revisión prioritaria`, según datos y reglas disponibles.
- **RT-1308 — Priorización de salidas:** se ofrecerá un orden que sitúe primero las salidas que requieren atención, con desempates reproducibles y sin ocultar las restantes.
- **RT-1309 — Indicadores jerarquizados:** turistas confirmados, reservas vigentes, ocupación y cupos disponibles serán primarios; importe reservado, pagos y saldo serán información financiera secundaria.
- **RT-1310 — Fechas locales:** las entradas y ayudas visibles usarán `dd/mm/aaaa` o un selector equivalente en español; no se mostrará `mm/dd/yyyy`.
- **RT-1311 — Resultados económicos:** se presentarán con signo y texto, por ejemplo `+ Bs 220 — resultado favorable` o `− Bs 700 — resultado insuficiente`, sin depender solo del color.
- **RT-1312 — Tabla acotada:** la lista de salidas evitará mostrar cien filas de una vez mediante paginación, carga incremental u otro patrón accesible compatible con los contratos existentes.
- **RT-1313 — Desplazamiento:** se evitarán desplazamientos internos innecesarios dentro de una página que ya posee desplazamiento principal.
- **RT-1314 — Fecha de actualización adaptable:** la fecha de actualización conservará una lectura natural y no quedará comprimida o fragmentada en tamaños admitidos.
- **RT-1315 — Escala de recaudación:** el eje vertical del gráfico mensual mostrará solo referencias legibles —como cero y máximo—, pocas líneas guía y abreviaturas monetarias; el valor exacto se conservará en una ayuda accesible.
- **RT-1316 — Texto del reporte:** se corregirá `Recuadación` por `Recaudación` y las ayudas del menú no deberán cubrir información del gráfico durante su consulta.
- **RT-1317 — Compatibilidad:** no se modificarán fórmulas, modelos predictivos, reglas económicas, autenticación, roles ni contratos salvo que un defecto bloqueante requiera actualizar primero esta spec.
- **RT-1318 — Adaptación y accesibilidad:** las secciones, estados, tablas, ayudas y gráficos serán utilizables con teclado, mouse y toque, acompañarán el color con texto y se comprobarán en tamaños representativos.

## Requisitos académicos

- **RA-1301:** la interfaz demostrativa puede usar nombres realistas, pero la monografía seguirá declarando que los datos son ficticios y no representan una empresa real.
- **RA-1302:** la lectura histórica, la estimación y la recomendación vigente permanecerán conceptualmente diferenciadas.
- **RA-1303:** la simplificación visual no eliminará contenido comprometido por el diseño descriptivo, predictivo, económico u OKR.
- **RA-1304:** la comprobación técnica o visual no se presentará como validación empresarial ni estudio formal con usuarios externos.

## Jerarquía objetivo del detalle

1. **Resumen para decidir:** situación, evidencia mínima, fecha relevante y acción a evaluar.
2. **Demanda y estimación:** evolución, tabla exacta, corte, estimación, margen orientativo y limitaciones.
3. **Costos y punto de equilibrio:** costos, aporte unitario, mínimos, faltantes y resultados.

Los estados históricos reemplazarán acciones vigentes por una explicación retrospectiva. La frase sobre decisión humana aparecerá una sola vez en el contexto principal.

## Superficies incluidas para nombres demostrativos

La retirada de marcas visibles de simulación se limita a:

- título y selector del detalle analítico de una salida;
- columna paquete/destino de la tabla de salidas analíticas;
- catálogos y tarjetas públicas de paquetes que reutilicen esos mismos nombres;
- formularios o diálogos de consulta/edición de los registros ficticios generados que todavía muestren el prefijo técnico;
- textos accesibles asociados a esos elementos.

La limpieza se realizará en dos niveles: datos persistidos e interfaz. La migración abarcará únicamente registros ficticios identificados de forma verificable y deberá ser determinista, idempotente, reversible mediante respaldo y precedida por un `dry-run`. Preservará `_id`, claves de negocio, referencias, fechas, importes, relaciones y metadatos como `dataOrigin`, `simulationId`, versiones o huellas. No se autoriza modificar usuarios, personal, registros manuales ni eliminar la procedencia ficticia interna.

Antes y después de la aplicación se registrarán conteos, campos afectados, huella de relaciones y consulta de marcas residuales. Una segunda ejecución deberá producir cero modificaciones.

## Reglas iniciales de estados

- Capacidad completa: confirmados iguales o superiores a la capacidad válida.
- Mínimo alcanzado: confirmados iguales o superiores al mínimo final y capacidad no completa.
- Sin reservas confirmadas: confirmados iguales a cero.
- Faltan `N` turistas: existe mínimo final válido y todavía no se alcanza.
- Revisión prioritaria: la regla temporal vigente clasifica la salida como acción prioritaria o decisión requerida.
- Información económica incompleta: no existe un mínimo final calculable.

La precedencia exacta, el orden y los desempates deberán congelarse antes de implementar para evitar estados contradictorios.

## Exclusiones

- Cambiar la opacidad de los paneles, la imagen de fondo o la identidad visual general.
- Rediseñar toda la aplicación o sustituir Material UI.
- Modificar fórmulas, predicciones, punto de equilibrio o reglas de negocio ya aprobadas.
- Eliminar evidencia analítica para reducir la longitud.
- Presentar datos ficticios como datos empresariales reales.
- Eliminar o falsificar metadatos internos que identifican la procedencia ficticia.
- Ejecutar commit, push o despliegue sin solicitud expresa.

## Criterios de aceptación

1. Las salidas históricas no mezclan corte analítico posterior ni recomendaciones vigentes.
2. El resumen inicial responde cómo está la salida, qué falta o qué riesgo existe y qué conviene evaluar.
3. La orientación principal no duplica mínimo, punto de equilibrio ni decisión humana.
4. Demanda, estimación y costos siguen disponibles mediante revelado progresivo.
5. No quedan marcas `simulado` en las superficies enumeradas ni en los campos descriptivos migrados de los registros ficticios incluidos; identificadores, relaciones, metadatos y documentación conservan su procedencia ficticia.
6. Los estados de la tabla distinguen situaciones de atención, mínimo y capacidad; el orden prioritario es reproducible.
7. Los cuatro KPI primarios se distinguen de la información financiera secundaria.
8. Las fechas visibles usan formato local y la actualización se adapta sin fragmentarse.
9. Los resultados económicos incluyen signo y descripción textual.
10. La tabla y el detalle evitan desplazamientos internos innecesarios y cargas visuales excesivas.
11. El gráfico de recaudación presenta una escala legible y conserva valores exactos accesibles.
12. `Recaudación` está escrito correctamente y las ayudas no cubren el gráfico.
13. La opacidad, el fondo, los cálculos, los contratos, la autenticación y los roles permanecen sin cambios.
14. Las pruebas específicas y de regresión aprueban; las builds se ejecutan en el cierre integral, no después de cada tarea intermedia.
15. La auditoría final no deja hallazgos críticos ni importantes.
16. La migración persistida cuenta con respaldo, `dry-run`, aplicación verificada, segunda ejecución con cero cambios, relaciones preservadas y cero marcas residuales dentro del alcance.

