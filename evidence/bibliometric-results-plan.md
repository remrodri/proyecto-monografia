# Plan de resultados bibliométricos reproducibles — T-206

## Estado

`PLANIFICADO` — 2026-11-11.

## Alcance

Construir los resultados descriptivos de la recuperación definitiva de OpenAlex ejecutada el 2026-11-10. La unidad de análisis será cada registro de `definitive-deduplicated-v2.csv` después de la depuración secundaria.

Los resultados describirán el **corpus bibliométrico de mapeo recuperado**. No se presentarán como corpus final de síntesis ni como revisión exhaustiva mundial, porque el cribado humano y las búsquedas regionales de T-204/T-205 permanecen pendientes.

## Entradas verificables

- Conjunto bruto: `definitive-all-results.csv` (744 recuperaciones).
- Conjunto depurado: `definitive-deduplicated-v2.csv` (735 registros).
- Resumen de búsquedas: `definitive-summary.csv`.
- Preparación del cribado: `title-abstract-provisional-screening.csv` y su resumen.
- Protocolo y bitácora bibliográfica vigentes.

## Resultados previstos

1. Flujo de recuperación y depuración.
2. Distribución anual de publicaciones.
3. Distribución por familia de búsqueda, aclarando que un registro puede pertenecer a más de una familia.
4. Distribución por idioma, tipo documental y estado de acceso abierto.
5. Fuentes de publicación con mayor frecuencia y trabajos con mayor citación informada por OpenAlex.
6. Distribución de la clasificación automática provisional usada para organizar el cribado.
7. Síntesis prudente de tendencias y límites, sin convertir frecuencia o citación en criterio automático de calidad.

## Reproducibilidad

- Crear un único script PowerShell que lea las entradas, calcule todos los conteos y genere tablas CSV y un informe Markdown.
- Registrar hash SHA-256, número de filas y fecha de corte de cada entrada principal.
- Mantener las salidas en `evidence/bibliometric-results/`.
- Verificar independientemente los totales y conciliaciones durante las auditorías.

## Exclusiones

- No efectuar selección académica automática.
- No afirmar inclusión o exclusión definitiva de los 735 registros.
- No combinar las diez referencias finales del manuscrito con las frecuencias del corpus de mapeo.
- No inferir impacto, calidad o superioridad metodológica únicamente desde citas de OpenAlex.
- No redactar todavía la sección 2.1 del manuscrito; esta tarea producirá su evidencia cuantitativa.

## Trazabilidad y criterios de aceptación

- **RA-202:** toda cifra deriva de archivos conservados y verificables.
- **RA-209:** las tendencias y brechas se formulan sobre patrones del corpus y se expresan como resultados acotados.
- **RE-204:** tablas e informe pueden regenerarse mediante el script documentado.
- Los conteos de flujo concilian 744 → 738 → 735.
- Las distribuciones de categorías mutuamente excluyentes suman 735 o explican expresamente sus faltantes.
- La auditoría final no deja hallazgos críticos ni importantes abiertos.

## Archivos previstos

- `evidence/scripts/build-bibliometric-results.ps1`.
- `evidence/bibliometric-results/README.md`.
- `evidence/bibliometric-results/*.csv`.
- `audits/bibliometric-results-initial-audit-2026-11-11.md`.
- `audits/bibliometric-results-final-audit-2026-11-11.md`.
- Actualizaciones puntuales en `tasks.md` y `MEMORY.md` solo después de aprobar la auditoría final.
