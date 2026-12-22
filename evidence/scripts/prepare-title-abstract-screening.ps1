param(
    [string]$InputFile = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\screening\abstracts\title-abstract-source.csv'),
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\screening')
)

$ErrorActionPreference = 'Stop'
$inputPath = [System.IO.Path]::GetFullPath($InputFile)
$outputPath = [System.IO.Path]::GetFullPath($OutputDirectory)
$evidenceRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))

if (-not $inputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase) -or
    -not $outputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw 'Input and output must stay inside evidence.'
}

function ConvertTo-NormalizedText {
    param([string]$Text)
    if ([string]::IsNullOrWhiteSpace($Text)) { return '' }
    $decomposed = $Text.ToLowerInvariant().Normalize([Text.NormalizationForm]::FormD)
    $builder = [Text.StringBuilder]::new()
    foreach ($character in $decomposed.ToCharArray()) {
        if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($character) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }
    return ($builder.ToString().Normalize([Text.NormalizationForm]::FormC) -replace '\s+', ' ').Trim()
}

$rows = Import-Csv -LiteralPath $inputPath
$screened = foreach ($row in $rows) {
    $title = ConvertTo-NormalizedText $row.title
    $abstract = ConvertTo-NormalizedText $row.abstract_text
    $text = ($title + ' ' + $abstract).Trim()

    $domain = $text -match 'touris|tourist|hospitality|hotel|travel|tour operator|tour departure'
    $bi = $text -match 'business intelligence|inteligencia de negocio|inteligencia de negocios|inteligencia de negocios|decision support system|sistema de apoyo a la decision|toma de decisiones'
    $dashboard = $text -match 'dashboard|cuadro de mando|painel|data visuali|visualizacion de datos'
    $demand = $text -match 'demand|demanda|tourist arrival|visitor arrival|tourist flow|flujo de turistas|fluxo de turistas'
    $forecast = $text -match 'forecast|predict|pronostic|previs|time series|machine learning|deep learning'
    $booking = $text -match 'booking curve|booking pace|advance booking|reservation curve|pickup forecast|booking demand|tour booking'
    $operations = $text -match 'occupancy|ocupacion|ocupacao|capacity|capacidad|capacidade|operational planning|planificacion operativa'
    $operator = $text -match 'tour operator|tour departure|tour package|operadora de turismo'
    $indicator = $text -match 'performance indicator|key performance indicator|indicador de desempeno|kpi'

    $pathways = [System.Collections.Generic.List[string]]::new()
    if ($domain -and $bi) { $pathways.Add('tourism-bi-decision-support') }
    if ($domain -and $dashboard) { $pathways.Add('tourism-dashboard-visualization') }
    if ($domain -and $demand -and $forecast) { $pathways.Add('tourism-demand-forecasting') }
    if ($domain -and $booking) { $pathways.Add('booking-dynamics') }
    if ($domain -and $operations -and ($demand -or $forecast -or $operator)) { $pathways.Add('occupancy-capacity-operations') }
    if ($domain -and $indicator -and ($dashboard -or $bi -or $operator)) { $pathways.Add('tourism-performance-indicators') }
    if ($operator -and ($bi -or $forecast -or $operations)) { $pathways.Add('tour-operator-analytics') }

    $peripheral = $text -match 'medical tourism|health tourism|destination recommendation|recommender system|sentiment analysis|destination image|tourism education'
    $hasAbstract = $row.abstract_available -eq 'True'

    if ($row.duplicate_status -eq 'manual-review') {
        $decision = 'manual-review'
        $reason = 'Conflicto de duplicado pendiente.'
    } elseif ($pathways.Count -gt 0 -and -not ($peripheral -and $pathways.Count -eq 1)) {
        $decision = 'mapping-candidate'
        $reason = 'Ruta pertinente: ' + ($pathways -join ';')
    } elseif (-not $hasAbstract -and $row.triage_status -in @('priority-title','review-title')) {
        $decision = 'manual-review'
        $reason = 'Sin resumen; el título requiere verificación manual.'
    } elseif ($domain -and ($bi -or $dashboard -or $demand -or $forecast -or $booking -or $operations -or $operator -or $indicator)) {
        $decision = 'manual-review'
        $reason = 'Coincidencia parcial; no forma una ruta temática completa.'
    } else {
        $decision = 'low-evidence-candidate'
        $reason = if ($peripheral) { 'Tema periférico sin ruta central suficiente.' } else { 'No conecta dominio turístico y núcleo analítico requerido.' }
    }

    $row | Select-Object *,
        @{n='pathways';e={$pathways -join ';'}},
        @{n='provisional_decision';e={$decision}},
        @{n='provisional_reason';e={$reason}},
        @{n='human_review_status';e={'pending'}},
        @{n='final_screening_decision';e={''}},
        @{n='final_screening_reason';e={''}}
}

New-Item -ItemType Directory -Force -Path $outputPath | Out-Null
$outputFile = Join-Path $outputPath 'title-abstract-provisional-screening.csv'
$screened | Export-Csv -LiteralPath $outputFile -NoTypeInformation -Encoding utf8NoBOM

$summary = $screened | Group-Object provisional_decision | Sort-Object Name | ForEach-Object {
    [pscustomobject]@{ provisional_decision = $_.Name; count = $_.Count }
}
$summaryFile = Join-Path $outputPath 'title-abstract-screening-summary.csv'
$summary | Export-Csv -LiteralPath $summaryFile -NoTypeInformation -Encoding utf8NoBOM

[pscustomobject]@{
    input_rows = $rows.Count
    output_rows = @($screened).Count
    output_file = $outputFile
    summary_file = $summaryFile
    decision_counts = $summary
} | ConvertTo-Json -Depth 5
