# Cribado humano de 26 candidatos de baja evidencia

## Estado

`CONSTRUIDO` — 2026-11-12. Subfase 2A de T-205.

## Resultado

| Decisión | Registros | Proporción |
|---|---:|---:|
| `include-mapping` | 14 | 53,8 % |
| `exclude` | 12 | 46,2 % |
| **Total** | **26** | **100 %** |

La revisión corrigió 14 falsos negativos de la clasificación automática. Estos trabajos sí conectan el dominio turístico o de viajes con al menos un núcleo del protocolo: BI, analítica descriptiva, demanda, anticipación de reservas, aforo, indicadores, flujo de pasajeros, pronóstico o apoyo a decisiones.

## Inclusiones de mapeo por aporte visible

- Revenue management y asignación dinámica de capacidad hotelera.
- Analítica turística con contenido generado por usuarios.
- Elección de itinerarios y reserva anticipada.
- BI y toma de decisiones turísticas.
- Medición de aforo y capacidad.
- BI aplicada a visitas, caracterización de turistas, destinos y observatorios.
- Pronóstico econométrico de flujo de pasajeros.
- IA aplicada a tendencias de marketing turístico.
- Revisiones de modelos predictivos de demanda.
- Propuestas BI e indicadores turísticos con big data.

`include-mapping` significa pertinencia para describir el campo. No acredita lectura completa, calidad para síntesis ni ingreso a la bibliografía final.

## Exclusiones

| Motivo controlado | Registros |
|---|---:|
| `outside-analytic-scope` | 8 |
| `wrong-document-type` | 3 |
| `tourism-incidental` | 1 |
| **Total** | **12** |

Las exclusiones abarcan estudios sobre pagos con stablecoins, imagen de destinos, dinamización territorial, educación turística, crecimiento macroeconómico, contenido editorial o informativo y comercio electrónico no turístico.

## Controles

- Los 26 registros tienen decisión, motivo específico y base de revisión.
- Las 12 exclusiones usan códigos admitidos por el plan general.
- Los cuatro registros sin resumen se resolvieron con título y metadatos; tres se incluyeron por correspondencia directa y uno se excluyó por alcance distinto.
- No se utilizó citación, acceso abierto o fecha reciente como criterio suficiente.
- No se modificó el archivo provisional original; las decisiones humanas se conservan en una salida independiente.

## Evidencia

- Entrada: `title-abstract-provisional-screening.csv`.
- Salida: `human/low-evidence-human-screening.csv`.
- Integridad: `human/low-evidence-screening-manifest.csv`.

## Pendiente

T-205 continúa abierta. El siguiente lote contiene 156 registros `manual-review`, incluidos registros sin resumen y cuatro conflictos de duplicado. Después deberán confirmarse los 553 `mapping-candidate`.
