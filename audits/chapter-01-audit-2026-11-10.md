# Auditoría del Capítulo I

## Identificación

- Documento auditado: `docs/monografia/02-capitulo-i.md`.
- Versión declarada: borrador 0.1.
- Fecha de auditoría: 2026-11-10.
- Modalidad: revisión de solo lectura; el capítulo no fue corregido durante la auditoría.
- Marco de control: constitución, SPEC 001, trazabilidad de objetivos, política APA 7, plantilla institucional y fuentes registradas.

## Dictamen

**Resultado: aprobado con correcciones para continuar, no aprobado todavía como versión 1.0.**

El capítulo mantiene el enfoque de diseño, diferencia datos simulados de evidencia real y evita atribuir resultados a una empresa inexistente. La pregunta, el objetivo general y el título son coherentes. No se encontraron fallas críticas que obliguen a replantear el tema.

Antes de cerrar el capítulo deben resolverse cuatro hallazgos importantes y cuatro menores. La siguiente especificación puede prepararse en paralelo, pero el Capítulo I no debe declararse definitivo hasta cerrar I-01 a I-04.

## Resumen de resultados

| Severidad | Cantidad | Estado |
|---|---:|---|
| Crítico | 0 | Sin hallazgos |
| Importante | 4 | Requieren corrección antes de versión 1.0 |
| Menor | 4 | Requieren ajuste editorial o documental |
| Conforme | 9 | Controles superados |

## Hallazgos importantes

### I-01 Inconsistencia interna en el objetivo predictivo

**Evidencia.** La SPEC 001 conserva en su objetivo específico 4 la formulación “demanda u ocupación esperada”, mientras sus decisiones consolidadas y el Capítulo I establecen “cantidad de turistas esperada por salida”.

**Riesgo.** La monografía puede terminar evaluando tres variables distintas como si fueran equivalentes: demanda, turistas y ocupación.

**Acción requerida.** Aplicar el flujo de cambio SDD y unificar SPEC, trazabilidad, capítulo y futuras conclusiones con la formulación:

> Diseñar un componente predictivo para estimar la cantidad de turistas esperada por salida a partir de información histórica y variables relevantes.

La ocupación debe permanecer como indicador derivado de turistas esperados y capacidad planificada.

### I-02 Solapamiento entre los objetivos específicos 3 y 4

**Evidencia.** El objetivo 3 compromete “los componentes analíticos”, lo que semánticamente incluye el componente predictivo definido nuevamente en el objetivo 4.

**Riesgo.** Dificulta demostrar el cumplimiento independiente de cada objetivo y puede producir conclusiones repetidas.

**Acción requerida.** Delimitar el objetivo 3 a arquitectura, modelo de datos, analítica descriptiva e interfaces, reservando el componente predictivo para el objetivo 4. Una formulación candidata es:

> Diseñar la arquitectura, el modelo de datos, el componente de analítica descriptiva y las interfaces de la aplicación web propuesta.

### I-03 Diagnóstico técnico sin referencia visible a su evidencia

**Evidencia.** Los apartados 1.2.1 y 1.2.2 afirman que los reportes son generales, que no existe capacidad por salida y que no hay componente predictivo. Esas afirmaciones sí tienen respaldo en `evidence/technical-review.md`, pero el capítulo no lo identifica como fuente del diagnóstico ni remite a un anexo.

**Riesgo.** Un revisor podría interpretar las afirmaciones como impresiones del autor y no como resultados de una revisión estructurada.

**Acción requerida.** Incorporar una frase metodológica breve que indique que la caracterización deriva de la revisión funcional y técnica del sistema, y trasladar la evidencia detallada a una tabla o anexo. La metodología completa deberá explicarse en el Capítulo III.

### I-04 Antecedentes específicos todavía insuficientes para el cierre

**Evidencia.** El apartado específico utiliza tres fuentes predictivas, centradas en llegadas agregadas y ocupación hotelera. No incluye todavía un antecedente directo sobre operadores turísticos, programación de salidas, curvas de reserva o predicción en un nivel operativo comparable.

**Riesgo.** La brecha entre estudios de destino/hotelería y el diseño por salida turística queda sustentada principalmente por inferencia propia.

**Acción requerida.** Añadir al menos dos antecedentes directamente cercanos al problema, priorizando:

- pronóstico con datos de reservas o curvas de reserva;
- planificación de capacidad o programación de salidas;
- aplicaciones en agencias u operadores turísticos;
- evidencia latinoamericana cuando exista una fuente académica pertinente.

Si no se encuentra un antecedente idéntico, documentar explícitamente la búsqueda y presentar esa ausencia como brecha, no como afirmación sin protocolo.

## Hallazgos menores

### M-01 Año de la referencia institucional del INE

La referencia utiliza “s. f.”, pero el catálogo muestra fecha de publicación del 24 de octubre de 2025 y modificación posterior. Debe decidirse si se cita la publicación como 2025 o, si se mantiene como recurso dinámico sin fecha, justificar la fecha de recuperación. La opción preferida es usar el año de publicación visible y mantener la fecha de consulta conforme a las condiciones de uso del INE.

### M-02 Afirmaciones iniciales con atribución demasiado amplia

La primera oración enumera reservas, pagos, perfiles, productos, destinos, temporadas y capacidad como información producida por el turismo. La idea es razonable, pero conviene vincularla con la revisión de inteligencia de negocios o reformularla como contexto del sistema estudiado.

### M-03 Cursiva dentro del título de un artículo

La referencia de Song et al. aplica cursiva a “Annals of Tourism Research” dentro del título del artículo. En APA 7 el título completo del artículo se presenta sin cursiva; la cursiva corresponde al nombre de la revista que aparece después.

### M-04 Densidad todavía baja para una versión final

El borrador tiene aproximadamente 1.788 palabras y siete referencias. No existe una extensión institucional identificada que lo invalide, pero la cobertura de antecedentes y la explicación de causas, manifestaciones y consecuencias todavía es breve. La ampliación debe aportar evidencia y relaciones, no repetición.

## Controles conformes

1. La estructura reproduce los apartados exigidos para el Capítulo I.
2. Existe una sola pregunta principal de investigación.
3. El objetivo general responde directamente a la pregunta.
4. El capítulo mantiene el diseño como resultado académico principal.
5. Se distingue la implementación posterior de la propuesta actual.
6. Los datos simulados se declaran de forma explícita.
7. No se atribuyen entrevistas, pérdidas ni impactos a una empresa real.
8. Las siete referencias incluidas aparecen citadas en el texto; no se detectaron referencias huérfanas.
9. Las fuentes centrales son recuperables y sus afirmaciones principales fueron verificadas.

## Verificación de fuentes

| Fuente | Verificación | Resultado |
|---|---|---|
| Instituto Nacional de Estadística | Catálogo oficial, metodología, capacidad, registros y controles | Respalda el antecedente nacional |
| Mariani et al. (2018) | Metadatos, DOI y propósito de revisión | Respalda crecimiento y fragmentación de BI/big data en turismo |
| Barrera-Narváez et al. (2020) | Texto, autores, DOI y conclusiones | Respalda BI y sistemas de apoyo a decisiones en turismo |
| Vajirakachorn y Chongwatpol (2017) | Metadatos, DOI y descripción del marco | Respalda las capas de datos, analítica, desempeño y visualización |
| Song et al. (2019) | Metadatos, alcance de 211 estudios y conclusiones | Respalda diversidad de métodos y ausencia de un modelo universal |
| Law et al. (2019) | Autores, DOI, caso y método | Respalda el antecedente de aprendizaje profundo para llegadas turísticas |
| Dowlut y Gobin-Rahimbux (2023) | Autores, DOI, alcance y variables revisadas | Respalda el antecedente de pronóstico de ocupación hotelera |

## Trazabilidad

| Elemento | Resultado de auditoría |
|---|---|
| Título ↔ pregunta | Conforme |
| Pregunta ↔ objetivo general | Conforme |
| Problema ↔ OE-1 | Conforme, requiere hacer visible la evidencia del diagnóstico |
| Datos e indicadores ↔ OE-2 | Conforme como compromiso futuro |
| Diseño integral ↔ OE-3 | Requiere eliminar solapamiento con OE-4 |
| Predicción ↔ OE-4 | Requiere unificar variable objetivo |
| Validación ↔ OE-5 | Conforme como compromiso futuro |
| Alcance ↔ AS-IS/TO-BE | Conforme |

## Puerta de aprobación para la versión 1.0

El Capítulo I podrá aprobarse cuando:

- [x] La SPEC 001 y el capítulo utilicen una sola variable predictiva.
- [x] Los objetivos 3 y 4 tengan entregables no solapados.
- [x] El diagnóstico técnico sea trazable a evidencia o anexo.
- [x] Se refuercen los antecedentes específicos o se documente la brecha de búsqueda.
- [x] Se corrijan la referencia del INE y la cursiva de Song et al.
- [x] Una segunda revisión confirme que no se introdujeron contradicciones.

## Registro de correcciones

- 2026-11-10: I-01 corregido en SPEC 001, trazabilidad y Capítulo I.
- 2026-11-10: I-02 corregido delimitando OE-3 a analítica descriptiva y OE-4 a predicción.
- 2026-11-10: I-03 corregido mediante referencia al anexo técnico y creación del Anexo A.
- 2026-11-10: I-04 reforzado con Haensel y Koole (2011), Webb et al. (2020) y declaración explícita de la brecha.
- 2026-11-10: M-01, M-02 y M-03 corregidos. M-04 se aborda mediante ampliación sustantiva de antecedentes y evidencia.

## Auditoría de cierre

- Fecha: 2026-11-10.
- Resultado: conforme.
- Formulaciones antiguas: eliminadas de las specs activas y del manuscrito; permanecen únicamente como evidencia histórica en este informe.
- Objetivos SPEC 001 ↔ Capítulo I: coincidencia confirmada.
- Variable predictiva: cantidad de turistas esperada por salida en constitución de alcance, SPEC 001, trazabilidad y capítulo.
- Ocupación: indicador derivado de turistas y capacidad.
- Referencias citadas: nueve.
- Referencias huérfanas: ninguna.
- Citas sin referencia: ninguna detectada.
- Anexo técnico: creado y vinculado desde la caracterización del problema.
- Antecedentes específicos: reforzados con estudios de horizonte y curvas de reserva.

### Dictamen final

**Capítulo I aprobado como versión 1.0.**

Las ampliaciones bibliográficas futuras de la SPEC 002 podrán enriquecer los antecedentes, pero no son un bloqueo para cerrar el contrato actual del capítulo. Cualquier cambio posterior en pregunta, objetivos o alcance deberá ejecutarse primero como cambio de spec y requerirá una nueva revisión de trazabilidad.

## Recomendación de avance

Corregir primero I-01 e I-02 porque cambian el contrato de objetivos y deben actualizarse en la spec antes que en el manuscrito. Luego resolver I-03 e I-04 y los ajustes APA. Después ejecutar una auditoría breve de cierre y aprobar el Capítulo I como versión 1.0.
