# Auditoría independiente de T-805

Fecha: 2026-11-13  
Alcance: cambios no confirmados de backend y frontend atribuidos a T-805.  
Modo: solo lectura sobre la implementación; no se corrigió código ni se inició T-806.

## Resultado

T-805 **no queda aprobada todavía**. La evolución compatible de `Date_Ranges`, sus pruebas y sus compilaciones fueron verificadas, pero permanece un hallazgo importante de compatibilidad con el contrato aprobado en T-804.

## Verificaciones aprobadas

- Backend: compilación con código de salida 0.
- Backend: 4 suites y 13 pruebas aprobadas.
- Frontend: compilación con código de salida 0; permanece únicamente la advertencia conocida por tamaño del bundle.
- Frontend: 2 archivos y 6 pruebas aprobadas.
- `Date_Ranges` conserva `dates`, `id`, `tourPackageId` y la relación mediante `dateRangeId`.
- Se añadieron límites normalizados, capacidad, procedencia y timestamps; las fechas imposibles y los límites inválidos se rechazan.
- Los documentos legados se proyectan sin inventar capacidad.
- No se inició T-806 durante esta auditoría.

## Hallazgo importante H-01

**Contrato incumplido:** T-804 estableció que `paid` debe aceptarse únicamente como alias legado de `confirmed` y asignó su normalización a T-805 y a los contratos analíticos.

**Evidencia:** el frontend eliminó `paid` de `BookingStatus`, pero `transformApiBooking` continúa copiando `apiBooking.status` sin convertir `paid` a `confirmed`. Tampoco existe una prueba que cubra ese alias. Una respuesta o registro histórico con `paid` atraviesa el adaptador sin normalización y queda fuera del tipo declarado.

**Corrección mínima requerida:** introducir un normalizador de estado en el límite de entrada del frontend (o adaptador compartido equivalente), convertir `paid` a `confirmed`, conservar los cuatro valores canónicos y añadir al menos una prueba de regresión que demuestre el alias legado.

## Dictamen

La evidencia de compilación y pruebas reportada es reproducible, pero la auditoría final previa omitió H-01. T-805 debe permanecer detenida y T-806 no debe iniciarse hasta corregir el alias, repetir pruebas/builds y realizar una auditoría final corta.
