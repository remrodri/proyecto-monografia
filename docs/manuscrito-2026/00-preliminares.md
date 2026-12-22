# Carátula

**UNIVERSIDAD MAYOR DE SAN SIMÓN**

**FACULTAD DE CIENCIAS Y TECNOLOGÍA**

**DIRECCIÓN DE POSGRADO**

**DISEÑO DE UN MODELO DE PLANIFICACIÓN DE SALIDAS TURÍSTICAS BASADO EN OKR APOYADO POR ANALÍTICA DESCRIPTIVA Y PREDICTIVA PARA UNA OPERADORA DE TURISMO**

Monografía presentada para obtener el certificado de Diplomado en Gestión Industrial y Analítica de Datos

**POSTULANTE:** Rodrigo Tucumán Alarcón  
**TUTOR:** Por definir

Cochabamba – Bolivia  
2026

# Resumen

La planificación de salidas turísticas presenta dificultades cuando los datos de reservas, turistas, capacidad, pagos y recursos no se convierten en prioridades, resultados medibles, iniciativas y aprendizaje. Esta monografía tuvo como objetivo diseñar un modelo de planificación de salidas turísticas basado en objetivos y resultados clave (OKR), apoyado por analítica descriptiva y predictiva para una operadora de turismo. Se desarrolló una investigación aplicada, descriptiva, propositiva y no experimental, con predominio cuantitativo, mediante revisión documental, análisis de datos ficticios reproducibles y construcción de instrumentos. La salida programada constituyó la unidad principal de análisis. El componente predictivo produjo dos resultados complementarios en cortes de 30, 14 y 7 días: una estimación de turistas finales no cancelados y una probabilidad orientativa de alcanzar el mínimo final de la salida. El modelo integra dirección, medición, anticipación, acción y aprendizaje mediante un objetivo estratégico demostrativo, tres resultados clave estratégicos, seis contribuciones internas, trece indicadores, seis iniciativas, revisiones semanales y retrospectiva trimestral. La aplicación web permitió consultar indicadores, tendencias y resultados predictivos como evidencia para el seguimiento de los resultados clave. Las comprobaciones técnicas respaldaron el funcionamiento del prototipo con datos ficticios, pero no constituyen validación empresarial. Se concluye que el modelo ofrece una estructura coherente para relacionar evidencia, decisiones e iniciativas; su utilidad e impacto deberán evaluarse posteriormente en una operadora de turismo.

**Palabras clave:** planificación turística; OKR; analítica descriptiva; pronóstico de demanda; salidas turísticas.

# Introducción general

Las operadoras de turismo coordinan paquetes, fechas, capacidad, reservas, turistas, pagos y recursos de terceros para materializar una salida. La existencia de esos registros no garantiza por sí sola una planificación anticipada. Cuando la información permanece distribuida entre funciones transaccionales y reportes aislados, resulta difícil reconocer a tiempo qué salidas requieren atención, qué resultado se pretende modificar, qué iniciativa se ejecutará y qué aprendizaje debe conservarse para el siguiente ciclo.

Este problema exige articular gestión y analítica. OKR proporciona una estructura para formular una prioridad cualitativa, expresarla mediante resultados clave medibles y revisar iniciativas como hipótesis de acción. La analítica descriptiva aporta líneas base, estado, tendencias y comparaciones; la analítica predictiva puede añadir una estimación anticipada de la demanda final. Ninguna señal sustituye la decisión humana: su función es ofrecer evidencia contextualizada para que responsables autorizados mantengan, ajusten, detengan o escalen una iniciativa.

La investigación se orientó por la pregunta de cómo diseñar un modelo de planificación de salidas turísticas basado en OKR y apoyado por analítica descriptiva y predictiva. El objetivo general consistió en diseñar ese modelo para una operadora de turismo. Para alcanzarlo se caracterizó el proceso y sus condiciones de información, se definieron indicadores descriptivos, se estructuró un ciclo OKR, se diseñó el componente predictivo y se evaluó la coherencia interna de la integración.

El estudio adoptó un alcance aplicado y de diseño con predominio cuantitativo. La unidad principal fue la salida turística programada y, para el pronóstico, se utilizó la unidad `salida × fecha de corte`. Los datos son ficticios y reproducibles; abarcan 2024–2026 y utilizan el 13 de noviembre de 2026 como fecha máxima de información. El ciclo OKR demostrativo corresponde al Q3 2026, con check-ins semanales y retrospectiva trimestral. Esta delimitación impide tratar eventos futuros como historia observada y separa la demostración documental de una implantación empresarial.

La propuesta integra cinco capas: dirección, medición, anticipación, acción y aprendizaje. El modelo contiene un objetivo estratégico demostrativo, tres resultados clave estratégicos, seis contribuciones internas, trece KPI y seis iniciativas iniciales. La predicción estima turistas finales no cancelados y calcula la probabilidad de alcanzar el mínimo final a 30, 14 y 7 días. Para la cantidad se comparan líneas base, regresión regularizada y árboles controlados mediante MAE; para la probabilidad se aplica regresión logística y se evalúan Brier score, log-loss, ROC-AUC, precisión, sensibilidad y F1. Ambos enfoques respetan la separación temporal y reconocen la insuficiencia de historia como resultado válido.

La aplicación web funciona como herramienta de analítica de datos para apoyar el seguimiento de los resultados clave. Permite consultar indicadores descriptivos, tendencias, estimaciones de demanda y orientaciones para la planificación. Estas funciones fueron comprobadas técnicamente con datos ficticios, pero no permiten afirmar adopción organizacional, precisión sobre datos empresariales reales ni mejoras atribuibles al modelo.

El documento se organiza en cuatro capítulos. El primero presenta antecedentes, problema, pregunta, objetivos, justificación y alcance. El segundo desarrolla antecedentes investigativos, conceptos de OKR y analítica, fundamentos predictivos y normativa. El tercero expone metodología, fuentes, variables, preparación de datos y diagnóstico AS-IS. El cuarto presenta el modelo TO-BE, su ciclo OKR, componentes descriptivo y predictivo, arquitectura, resultados disponibles, conclusiones y recomendaciones. Los anexos reúnen los instrumentos y controles necesarios para comprender o reproducir el diseño sin sobrecargar el cuerpo principal.
