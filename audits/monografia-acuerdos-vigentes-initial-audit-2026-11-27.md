# Auditoría inicial de la monografía frente a los acuerdos vigentes

## Alcance

Se revisó el documento final, incluidas sus tablas y figuras, contra el título confirmado, el contrato académico vigente, el estado técnico registrado y los acuerdos de redacción establecidos hasta el 27 de noviembre de 2026.

## Criterios comprobados

- Título y tutor confirmados.
- Aplicación web subordinada al modelo de planificación basado en OKR.
- Uso exclusivo de “aplicación web” cuando se alude a la herramienta tecnológica.
- Datos y resultados identificados como ficticios o simulados.
- Diferenciación entre diseño, implementación, prueba técnica y validación empresarial.
- Ausencia de bibliometría y de identificadores internos de especificaciones, tareas, archivos de seguimiento, versiones y hashes.
- Terminología pública “fecha de corte”.
- Estado vigente de analítica descriptiva, tendencias y predicción.
- Justificación de la partición temporal 70/15/15.
- Continuidad entre títulos y conservación de la estructura institucional.

## Aspectos conformes

1. El título final y el tutor Gonzalo Ramos Ureña están correctos.
2. El documento presenta OKR como base del modelo y la aplicación web como herramienta de analítica.
3. No aparecen bibliometría, `as-of`, `asOf`, identificadores de tareas o especificaciones ni referencias a archivos internos.
4. Los datos ficticios y los límites de validación empresarial se declaran reiteradamente.
5. La portada, la estructura general y la numeración se conservan.

## Hallazgos

### H-01 — IMPORTANTE — Estados técnicos desactualizados

El Capítulo III, el Capítulo IV, las conclusiones y el Anexo D todavía describen tendencias, predicción, consumo de interfaz e integración técnica como parciales, diseñados o pendientes. El estado vigente confirma que la analítica descriptiva, las tendencias y la estimación predictiva están implementadas y probadas técnicamente con datos ficticios. La validación empresarial continúa pendiente.

### H-02 — IMPORTANTE — Justificación incompleta de la partición predictiva

El documento explica la separación temporal, pero no registra la proporción 70/15/15 ni su razón. La ejecución utilizó 400 salidas elegibles: 280 para entrenamiento, 60 para validación y 60 para prueba en cada horizonte, sin separar observaciones de una misma salida.

### H-03 — IMPORTANTE — Figura de madurez desactualizada

La Figura 9 todavía ubica tendencias, ritmo y predicción como “Diseñado, pendiente”, en contradicción con el estado técnico vigente.

### H-04 — MENOR — Redacción y terminología

Se detectaron frases defectuosas o heredadas, entre ellas “contrato analítico dell diseño”, “la verificación descriptiva la comprobación técnica” y “la capa descriptiva la comprobación técnica”. También aparecen dos usos genéricos de “software” que pueden expresarse con precisión sin crear otro nombre para la aplicación web.

### H-05 — MENOR — Repetición predictiva

El apartado 4.11.4 repite en dos párrafos consecutivos el estado del componente predictivo. Conviene consolidarlo en una explicación que incluya método, resultado técnico y límites.

## Dictamen inicial

**REQUIERE CORRECCIÓN.** El documento conserva el enfoque académico acordado, pero no puede aprobarse mientras mantenga estados técnicos contradictorios y omita la justificación de la partición predictiva.
