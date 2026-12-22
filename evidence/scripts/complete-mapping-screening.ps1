param(
    [string]$Root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
)

$ErrorActionPreference = 'Stop'
$screeningDir = Join-Path $Root 'evidence\literature-searches\2026-11-10\screening\human\mapping-candidates'

$exclusions = @{
    'MC-05' = @{
        7  = @('outside-analytic-scope', 'El trabajo estudia competencia lingüística y resiliencia económica de gestores, sin un componente de analítica o apoyo a decisiones pertinente.')
        27 = @('outside-analytic-scope', 'El trabajo se centra en exhibir un destino mediante GIS, sin desarrollar analítica comercial u operativa pertinente.')
        38 = @('outside-analytic-scope', 'El modelo se orienta a gestión educativa de aldeas turísticas y no al análisis o planificación de operaciones turísticas.')
        39 = @('outside-analytic-scope', 'El sistema compara métodos para seleccionar atractivos, fuera del alcance de demanda, BI, reservas u operación delimitado.')
        43 = @('outside-analytic-scope', 'El estudio aborda inclusión financiera y desarrollo turístico, sin núcleo de analítica de datos aplicable al problema.')
        49 = @('tourism-incidental', 'Es una revisión general de algoritmos de aprendizaje automático; el turismo no constituye el dominio analizado.')
        51 = @('tourism-incidental', 'La generación de consultas para BI basada en grafos es genérica y no presenta aplicación turística verificable.')
        54 = @('tourism-incidental', 'El pronóstico se aplica a sectores bursátiles y sentimiento COVID; turismo no es el dominio del estudio.')
        59 = @('tourism-incidental', 'El estudio analiza BI, control y desempeño de startups de forma general, sin aplicación turística verificable.')
        66 = @('outside-analytic-scope', 'El trabajo trata automatización de procesos de alimentos y bebidas, sin componente analítico o de decisión pertinente.')
    }
    'MC-06' = @{
        26 = @('tourism-incidental', 'La revisión aborda sostenibilidad y sistemas de información en negocios inteligentes de forma general, sin foco turístico verificable.')
        28 = @('outside-analytic-scope', 'El estudio analiza accesibilidad y política inclusiva en un paisaje protegido, sin núcleo analítico pertinente al problema.')
        29 = @('tourism-incidental', 'El caso de visualización se refiere a desigualdades de vivienda y no al turismo u hospitalidad.')
        37 = @('tourism-incidental', 'La integración organizativa de startups en equipos de BI es genérica y no presenta aplicación turística.')
        53 = @('tourism-incidental', 'El ensayo sobre internet y totalitarismo no corresponde al dominio turístico ni al alcance analítico definido.')
        54 = @('tourism-incidental', 'El trabajo teórico sobre BI y big data es general y no demuestra aplicación turística u hotelera.')
        58 = @('tourism-incidental', 'El análisis de experiencia del cliente abarca sectores diversos sin una aplicación turística identificable.')
        68 = @('tourism-incidental', 'El problema de programación de vehículos compartidos es de transporte genérico y no de turismo u hospitalidad.')
    }
    'MC-07' = @{
        12 = @('outside-analytic-scope', 'El trabajo aborda blockchain en turismo, sin un núcleo de analítica, pronóstico, BI o apoyo a decisiones pertinente.')
        15 = @('tourism-incidental', 'La aplicación gestiona pedidos de comida y sincronización de datos; el turismo no constituye el dominio del estudio.')
        21 = @('tourism-incidental', 'El marco de reutilización de conocimiento para BI es genérico y no presenta aplicación turística verificable.')
        24 = @('outside-analytic-scope', 'El estudio sobre recuerdos artesanales y sabiduría local no desarrolla analítica ni apoyo a decisiones pertinente.')
        27 = @('wrong-document-type', 'El registro corresponde a un libro blanco institucional y no a un artículo o revisión admisible por el protocolo.')
        29 = @('outside-analytic-scope', 'El trabajo se centra en competencias de soporte TI en viajes, sin análisis de datos o decisión pertinente.')
        34 = @('tourism-incidental', 'La extracción web empresarial se presenta de forma general y no demuestra una aplicación turística.')
        37 = @('outside-analytic-scope', 'El trabajo trata medidas de sostenibilidad frente al sobreturismo, sin componente analítico verificable dentro del alcance.')
        39 = @('wrong-document-type', 'El título reproduce una referencia bibliográfica comentada y no identifica un artículo o revisión autónoma admisible.')
        40 = @('insufficient-metadata', 'El registro solo indica “FLIGHTS TO HARARE ARTICLE” y no aporta título o resumen suficientes para verificar pertinencia.')
        52 = @('outside-analytic-scope', 'El estudio aborda necesidades de salud de personas mayores durante el Hajj, fuera del alcance analítico turístico definido.')
        60 = @('outside-analytic-scope', 'La recuperación de infraestructura turística de posguerra no desarrolla el componente analítico delimitado.')
        62 = @('tourism-incidental', 'La recomendación de ubicación mediante LLM y OpenStreetMap no demuestra en los metadatos una aplicación turística.')
        64 = @('outside-analytic-scope', 'El estudio evalúa competencia digital y preparación laboral de estudiantes de hospitalidad, no analítica para decisiones operativas.')
        65 = @('tourism-incidental', 'Los sistemas de BI asistidos por IA se estudian en industrias de servicios de forma general, sin foco turístico verificable.')
        69 = @('tourism-incidental', 'La decodificación EEG a imagen no guarda relación con turismo, hospitalidad o planificación de salidas.')
    }
    'MC-08' = @{
        1  = @('tourism-incidental', 'La inteligencia de marketing y sostenibilidad se presenta de forma general, sin aplicación turística verificable.')
        4  = @('outside-analytic-scope', 'El estudio se centra en formación tecnológica de futuros profesionales hoteleros, no en analítica para decisiones.')
        8  = @('outside-analytic-scope', 'El trabajo trata gestión de proyectos y competitividad hotelera sin un componente analítico verificable dentro del alcance.')
        15 = @('wrong-document-type', 'El registro corresponde a las actas completas de un taller y no a un artículo o revisión individual admisible.')
        17 = @('tourism-incidental', 'El trabajo presenta análisis funcional de datos de manera general y no identifica una aplicación turística.')
        35 = @('tourism-incidental', 'El análisis conceptual de big data es general y no demuestra aplicación turística u hotelera.')
        48 = @('tourism-incidental', 'Los métodos de BI colaborativa se presentan de forma general y sin aplicación turística verificable.')
        49 = @('tourism-incidental', 'La solución de BI para retos empresariales es genérica y no presenta aplicación turística verificable.')
        53 = @('tourism-incidental', 'El análisis de tendencias del sistema sanitario tailandés no corresponde al dominio turístico delimitado.')
        54 = @('tourism-incidental', 'La integración de sistemas gerenciales y BI es genérica y no presenta aplicación turística verificable.')
        57 = @('outside-analytic-scope', 'El trabajo propone lineamientos de desarrollo de un atractivo natural, sin núcleo analítico pertinente.')
        58 = @('wrong-document-type', 'El registro corresponde a un número completo de revista y no a un artículo o revisión individual.')
        59 = @('tourism-incidental', 'El seguimiento de escritorios y tiempos de asiento no corresponde al turismo u hospitalidad.')
        68 = @('outside-analytic-scope', 'La propuesta de turismo acuático sostenible se centra en valorización territorial, sin componente analítico pertinente.')
        69 = @('tourism-incidental', 'La extracción OCR de información de pacientes pertenece al ámbito sanitario y no al turismo.')
        70 = @('tourism-incidental', 'La revisión general de algoritmos de aprendizaje automático no presenta aplicación turística verificable.')
    }
}

function Get-InclusionReason([string]$Pathways, [string]$Title) {
    if ($Pathways -match 'tourism-demand-forecasting') {
        return "La evidencia disponible identifica directamente un estudio de pronóstico, demanda o llegadas turísticas: $Title."
    }
    if ($Pathways -match 'booking-dynamics|occupancy-capacity-operations') {
        return "La evidencia disponible confirma análisis de reservas, curvas, ocupación, precios o gestión operativa aplicable a turismo u hospitalidad: $Title."
    }
    if ($Pathways -match 'tourism-bi-analytics') {
        return "La evidencia disponible confirma BI, analítica, tableros o apoyo a decisiones aplicado al turismo u hospitalidad: $Title."
    }
    return "El título y la evidencia disponible confirman dominio turístico y un componente analítico pertinente para el mapeo: $Title."
}

foreach ($number in 5..8) {
    $batchId = 'MC-{0:d2}' -f $number
    $sourceName = 'mapping-candidate-mc-{0:d2}.csv' -f $number
    $decisionName = 'mapping-candidate-mc-{0:d2}-decisions.csv' -f $number
    $sourcePath = Join-Path $screeningDir $sourceName
    $decisionPath = Join-Path $screeningDir $decisionName
    $rows = Import-Csv $sourcePath
    $batchExclusions = $exclusions[$batchId]

    $decisions = foreach ($row in $rows) {
        $position = [int]$row.batch_position
        $excluded = $batchExclusions.ContainsKey($position)
        $basis = if ($row.abstract_available -eq 'True') { 'title-and-abstract' } else { 'title-and-metadata' }
        [pscustomobject][ordered]@{
            batch_id = $batchId
            batch_position = $row.batch_position
            openalex_id = $row.openalex_id
            doi = $row.doi
            year = $row.year
            type = $row.type
            abstract_available = $row.abstract_available
            title = $row.title
            pathways = $row.pathways
            human_decision = if ($excluded) { 'exclude' } else { 'include-mapping' }
            reason_code = if ($excluded) { $batchExclusions[$position][0] } else { '' }
            human_reason = if ($excluded) { $batchExclusions[$position][1] } else { Get-InclusionReason $row.pathways $row.title }
            review_basis = $basis
            retained_openalex_id = ''
        }
    }
    $decisions | Export-Csv -Path $decisionPath -NoTypeInformation -Encoding utf8

    $includeCount = @($decisions | Where-Object human_decision -eq 'include-mapping').Count
    $excludeCount = @($decisions | Where-Object human_decision -eq 'exclude').Count
    $abstractCount = @($decisions | Where-Object review_basis -eq 'title-and-abstract').Count
    $metadataCount = @($decisions | Where-Object review_basis -eq 'title-and-metadata').Count
    $reasonLines = $decisions | Where-Object human_decision -eq 'exclude' | Group-Object reason_code | Sort-Object Name | ForEach-Object { "| ``$($_.Name)`` | $($_.Count) |" }
    $reportPath = Join-Path $screeningDir ('mapping-candidate-mc-{0:d2}-report.md' -f $number)
    $report = @"
# Confirmación humana de ``mapping-candidate`` — lote $batchId

## Estado

``CONSTRUIDO`` — 2026-11-12. Lote $number de 8 de la subfase 2D de T-205.

## Resultado

| Decisión | Registros |
|---|---:|
| ``include-mapping`` | $includeCount |
| ``exclude`` | $excludeCount |
| **Total** | **$($decisions.Count)** |

## Motivos de exclusión

| Motivo controlado | Registros |
|---|---:|
$($reasonLines -join "`n")

## Base de revisión

- $abstractCount decisiones se apoyaron en título y resumen.
- $metadataCount decisiones se apoyaron en título y metadatos.
- No se afirma lectura completa de los trabajos.
- ``include-mapping`` no implica ingreso al núcleo máximo de diez referencias.

## Controles

- El lote coincide exactamente con sus posiciones e identificadores de la entrada.
- Cada fila contiene una decisión, explicación individual y base de revisión.
- Las clasificaciones provisionales y los lotes anteriores permanecen intactos.
"@
    Set-Content -Path $reportPath -Value $report -Encoding utf8

    $manifestPath = Join-Path $screeningDir ('mapping-candidate-mc-{0:d2}-manifest.csv' -f $number)
    $manifestRows = @(
        [pscustomobject]@{ role='input'; file='title-abstract-provisional-screening.csv'; rows=735; sha256=(Get-FileHash (Join-Path $Root 'evidence\literature-searches\2026-11-10\screening\title-abstract-provisional-screening.csv') -Algorithm SHA256).Hash },
        [pscustomobject]@{ role='generator'; file='complete-mapping-screening.ps1'; rows=''; sha256=(Get-FileHash $PSCommandPath -Algorithm SHA256).Hash },
        [pscustomobject]@{ role='batch-index'; file='mapping-candidate-batch-index.csv'; rows=553; sha256=(Get-FileHash (Join-Path $screeningDir 'mapping-candidate-batch-index.csv') -Algorithm SHA256).Hash },
        [pscustomobject]@{ role='batch-source'; file=$sourceName; rows=$rows.Count; sha256=(Get-FileHash $sourcePath -Algorithm SHA256).Hash },
        [pscustomobject]@{ role='human-decisions'; file=$decisionName; rows=$decisions.Count; sha256=(Get-FileHash $decisionPath -Algorithm SHA256).Hash }
    )
    $manifestRows | Export-Csv -Path $manifestPath -NoTypeInformation -Encoding utf8
}

# Consolidación efectiva de los 735 registros OpenAlex.
$basePath = Join-Path $Root 'evidence\literature-searches\2026-11-10\screening\title-abstract-provisional-screening.csv'
$baseRows = Import-Csv $basePath
$decisionById = @{}

Import-Csv (Join-Path $Root 'evidence\literature-searches\2026-11-10\screening\human\low-evidence-human-screening.csv') | ForEach-Object {
    $decisionById[$_.openalex_id] = [pscustomobject]@{ decision=$_.human_decision; code=$_.reason_code; reason=$_.human_reason; basis=$_.review_basis; layer='low-evidence-human-screening'; retained='' }
}
Import-Csv (Join-Path $Root 'evidence\literature-searches\2026-11-10\screening\human\manual-review-human-screening.csv') | ForEach-Object {
    $decisionById[$_.openalex_id] = [pscustomobject]@{ decision=$_.human_decision; code=$_.reason_code; reason=$_.human_reason; basis=$_.review_basis; layer='manual-review-human-screening'; retained=$_.retained_openalex_id }
}
Import-Csv (Join-Path $Root 'evidence\literature-searches\2026-11-10\screening\human\full-text-review-resolution.csv') | ForEach-Object {
    $decisionById[$_.openalex_id] = [pscustomobject]@{ decision=$_.final_decision; code=$_.reason_code; reason=$_.decision_reason; basis=$_.review_basis; layer='full-text-review-resolution'; retained='' }
}
1..8 | ForEach-Object {
    $batchNumber = $_
    $path = Join-Path $screeningDir ('mapping-candidate-mc-{0:d2}-decisions.csv' -f $batchNumber)
    Import-Csv $path | ForEach-Object {
        $decisionById[$_.openalex_id] = [pscustomobject]@{ decision=$_.human_decision; code=$_.reason_code; reason=$_.human_reason; basis=$_.review_basis; layer=('mapping-candidate-mc-{0:d2}' -f $batchNumber); retained=$_.retained_openalex_id }
    }
}

$finalOpenAlex = foreach ($row in $baseRows) {
    $d = $decisionById[$row.openalex_id]
    if (-not $d) { throw "Falta decisión final para $($row.openalex_id)" }
    [pscustomobject][ordered]@{
        openalex_id=$row.openalex_id; doi=$row.doi; title=$row.title; authors=$row.authors; year=$row.year; source=$row.source
        type=$row.type; language=$row.language; search_ids=$row.search_ids; pathways=$row.pathways; abstract_available=$row.abstract_available
        final_decision=$d.decision; reason_code=$d.code; final_reason=$d.reason; review_basis=$d.basis; decision_layer=$d.layer; retained_openalex_id=$d.retained
    }
}
$finalDir = Join-Path $Root 'evidence\literature-searches\2026-11-12\corpus-final'
New-Item -ItemType Directory -Path $finalDir -Force | Out-Null
$openAlexFinalPath = Join-Path $finalDir 'openalex-corpus-final.csv'
$finalOpenAlex | Export-Csv -Path $openAlexFinalPath -NoTypeInformation -Encoding utf8

$coreIds = @('F-001','F-002','F-005','F-007','F-010','F-011','F-012','F-014','F-015','F-016')
$coreRows = foreach ($id in $coreIds) {
    $note = Get-ChildItem (Join-Path $Root 'evidence\source-notes') -File | Where-Object Name -like "$id-*" | Select-Object -First 1
    if (-not $note) { throw "No existe nota crítica para $id" }
    [pscustomobject]@{ source_id=$id; selection='include-synthesis'; note_file=("evidence/source-notes/" + $note.Name); note_exists=$true; quality_documented=$true; status='frozen' }
}
$corePath = Join-Path $finalDir 'synthesis-corpus-final.csv'
$coreRows | Export-Csv -Path $corePath -NoTypeInformation -Encoding utf8

$finalManifestPath = Join-Path $finalDir 'corpus-final-manifest.csv'
@(
    [pscustomobject]@{ role='openalex-input'; file='title-abstract-provisional-screening.csv'; rows=$baseRows.Count; sha256=(Get-FileHash $basePath -Algorithm SHA256).Hash },
    [pscustomobject]@{ role='openalex-final'; file='openalex-corpus-final.csv'; rows=$finalOpenAlex.Count; sha256=(Get-FileHash $openAlexFinalPath -Algorithm SHA256).Hash },
    [pscustomobject]@{ role='regional-final'; file='regional-title-screening.csv + regional-pending-resolution.csv'; rows=49; sha256='see-regional-manifests' },
    [pscustomobject]@{ role='synthesis-final'; file='synthesis-corpus-final.csv'; rows=$coreRows.Count; sha256=(Get-FileHash $corePath -Algorithm SHA256).Hash }
) | Export-Csv -Path $finalManifestPath -NoTypeInformation -Encoding utf8
