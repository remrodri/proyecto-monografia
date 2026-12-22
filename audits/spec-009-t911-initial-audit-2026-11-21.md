# Auditoría inicial — T-911 Capítulo II

## Modo y alcance

Revisión de solo lectura de la primera versión frente al plan, la matriz de fuentes, RA-905 a RA-917 y las puertas de capítulo académico y analítica.

## Evidencia

- 4.606 palabras.
- 31 encabezados y cero encabezados consecutivos.
- Tres tablas introducidas y explicadas.
- Diez de diez fuentes utilizadas.
- Cero apariciones del componente excluido.

## Hallazgos

### H-911-01 — IMPORTANTE — Semántica incompleta de sobrecapacidad

La fórmula de ocupación definía capacidad inválida, pero no explicaba si un resultado superior a 100 % debía recortarse, conservarse o tratarse como error. La ambigüedad podía ocultar sobreventas o inconsistencias.

### H-911-02 — MENOR — Códigos internos en tabla académica

La capa analítica de la Tabla 5 utilizaba `F-905 a F-910`. Aunque los códigos son trazables, obligaban a consultar un documento externo para entender las fuentes.

## Dictamen inicial

`AUDITADO CON UN HALLAZGO IMPORTANTE Y UNO MENOR`. Procede aclarar sobrecapacidad y hacer la tabla autosuficiente.
