param(
    [string]$InputFile = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\openalex-definitive\definitive-deduplicated-v2.csv'),
    [string]$OutputFile = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\screening\title-triage.csv')
)

$ErrorActionPreference = 'Stop'
$inputPath = [System.IO.Path]::GetFullPath($InputFile)
$outputPath = [System.IO.Path]::GetFullPath($OutputFile)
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

$strongPatterns = [ordered]@{
    'tourism-demand' = 'touris(m|t).*demand|demanda.*turis|demanda turistica|tourist arrivals'
    'forecasting' = 'forecast|predict|pronostic|previs|time series'
    'booking-dynamics' = 'booking curve|booking pace|advance booking|reservation curve|pickup forecast'
    'business-intelligence' = 'business intelligence|inteligencia de negocios|inteligencia empresarial|inteligencia de negocio|inteligencia de negocios'
    'decision-support' = 'decision support|apoyo a la decision|toma de decisiones|suporte a decisao'
    'tourism-dashboard' = 'touris(m|t).*dashboard|dashboard.*touris|cuadro de mando.*turis|painel.*turis'
    'occupancy-capacity' = 'occupancy|ocupacion|ocupacao|capacity|capacidad|capacidade'
}

$supportPatterns = [ordered]@{
    'analytics' = 'analytics|analitica|analise de dados|data analysis|big data'
    'machine-learning' = 'machine learning|deep learning|neural network|regression|random forest|transformer'
    'reservations' = 'booking|reservation|reserva'
    'operations' = 'operation|operational|operacion|operativo|operacoes'
    'tour-operator' = 'tour operator|tour departure|tour package|operadora de turismo'
    'visualization' = 'visualization|visualisation|visualizacion|power bi|tableau'
    'indicator' = 'indicator|indicador|kpi|performance measure'
}

$peripheralPatterns = [ordered]@{
    'medical-tourism' = 'medical tourism|health tourism|turismo medico'
    'recommendation-only' = 'recommendation system|recommender system|trip recommendation|destination recommendation'
    'sentiment-only' = 'sentiment analysis|opinion mining'
    'image-only' = 'destination image|tourist image'
    'service-quality-only' = 'service quality|customer satisfaction'
    'sustainability-general' = 'sustainable tourism|tourism sustainability'
    'marketing-general' = 'marketing mix|brand management|social media marketing'
}

$rows = Import-Csv -LiteralPath $inputPath
$result = foreach ($row in $rows) {
    $text = ConvertTo-NormalizedText ($row.title + ' ' + $row.keywords + ' ' + $row.topics)
    $score = 0
    $reasons = [System.Collections.Generic.List[string]]::new()

    foreach ($entry in $strongPatterns.GetEnumerator()) {
        if ($text -match $entry.Value) {
            $score += 3
            $reasons.Add('strong:' + $entry.Key)
        }
    }
    foreach ($entry in $supportPatterns.GetEnumerator()) {
        if ($text -match $entry.Value) {
            $score += 1
            $reasons.Add('support:' + $entry.Key)
        }
    }

    $peripheral = [System.Collections.Generic.List[string]]::new()
    foreach ($entry in $peripheralPatterns.GetEnumerator()) {
        if ($text -match $entry.Value) {
            $peripheral.Add($entry.Key)
        }
    }

    $status = if ($row.duplicate_status -eq 'manual-review') {
        'manual-review-duplicate'
    } elseif ($score -ge 6) {
        'priority-title'
    } elseif ($score -ge 2) {
        'review-title'
    } else {
        'low-priority-title'
    }

    if ($peripheral.Count -gt 0 -and $score -lt 6 -and $status -ne 'manual-review-duplicate') {
        $status = 'low-priority-title'
    }

    $row | Select-Object *,
        @{n='triage_score';e={$score}},
        @{n='triage_status';e={$status}},
        @{n='triage_reasons';e={$reasons -join ';'}},
        @{n='peripheral_flags';e={$peripheral -join ';'}},
        @{n='screening_decision';e={'pending'}},
        @{n='screening_reason';e={''}}
}

$outputDirectory = Split-Path -Parent $outputPath
New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null
$result | Export-Csv -LiteralPath $outputPath -NoTypeInformation -Encoding utf8NoBOM

$summary = $result | Group-Object triage_status | Sort-Object Name | ForEach-Object {
    [pscustomobject]@{ triage_status = $_.Name; count = $_.Count }
}
$summaryFile = Join-Path $outputDirectory 'title-triage-summary.csv'
$summary | Export-Csv -LiteralPath $summaryFile -NoTypeInformation -Encoding utf8NoBOM

[pscustomobject]@{
    input_rows = $rows.Count
    output_rows = @($result).Count
    output_file = $outputPath
    summary_file = $summaryFile
    status_counts = $summary
} | ConvertTo-Json -Depth 5
