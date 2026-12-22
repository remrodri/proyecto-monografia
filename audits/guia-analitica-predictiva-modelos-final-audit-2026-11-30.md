# Auditoría final — guía de analítica predictiva y modelos

**Fecha:** 30 de noviembre de 2026  
**Archivo:** `docs/guia-exposicion-analitica-predictiva-modelos.md`

## Verificaciones

- Los algoritmos coinciden con el contrato técnico: dos líneas base, regresión Ridge y árbol de regresión.
- Los hiperparámetros coinciden con la implementación: lambda 0,1, 1 y 10; profundidad 2, 3 y 4; mínimo 12 registros por hoja.
- La selección se explica correctamente: recomendación mediante validación y prueba reservada para evaluación final.
- Se registran correctamente los métodos elegidos: árbol de profundidad 4 a 30 días y acumulado al corte a 14 y 7 días.
- Los MAE informados coinciden con la evidencia: 2,1167; 1,3833 y 0,6500 turistas, presentados de forma redondeada.
- Se diferencia aprendizaje automático de líneas base estadísticas.
- Se aclaran decisión humana, datos ficticios y validación empresarial pendiente.
- No se presentan MAE ni banda de error como garantías probabilísticas.

## Dictamen

**APROBADO.** La guía es coherente con la implementación y adecuada para una explicación no técnica y una defensa académica.
