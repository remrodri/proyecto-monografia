param(
    [string]$InputFile = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\screening\title-triage.csv'),
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\screening\abstracts')
)

$ErrorActionPreference = 'Stop'
$projectRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$evidenceRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$inputPath = [System.IO.Path]::GetFullPath($InputFile)
$outputPath = [System.IO.Path]::GetFullPath($OutputDirectory)

if (-not $inputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase) -or
    -not $outputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw 'Input and output must stay inside evidence.'
}

$localEnvFile = Join-Path $projectRoot '.env'
$apiKey = ''
if (Test-Path -LiteralPath $localEnvFile) {
    $keyLine = Get-Content -LiteralPath $localEnvFile | Where-Object {
        $_ -match '^\s*OPENALEX_API_KEY\s*='
    } | Select-Object -First 1
    if ($keyLine) {
        $apiKey = ($keyLine -split '=', 2)[1].Trim().Trim('"').Trim("'")
    }
}
if ([string]::IsNullOrWhiteSpace($apiKey) -and -not [string]::IsNullOrWhiteSpace($env:OPENALEX_API_KEY)) {
    $apiKey = $env:OPENALEX_API_KEY
}
if ([string]::IsNullOrWhiteSpace($apiKey)) {
    throw 'OpenAlex API key not found in local .env or process environment.'
}

function ConvertFrom-InvertedAbstract {
    param($InvertedIndex)
    if ($null -eq $InvertedIndex) { return '' }
    $positions = [System.Collections.Generic.SortedDictionary[int,string]]::new()
    foreach ($term in $InvertedIndex.Keys) {
        foreach ($position in @($InvertedIndex[$term])) {
            if (-not $positions.ContainsKey([int]$position)) {
                $positions.Add([int]$position, [string]$term)
            }
        }
    }
    return ($positions.Values -join ' ')
}

New-Item -ItemType Directory -Force -Path $outputPath | Out-Null
$rows = Import-Csv -LiteralPath $inputPath
$headers = @{
    Authorization = "Bearer $apiKey"
    'User-Agent' = 'proyecto-monografia-openalex-abstracts/0.1'
}
$abstracts = @{}
$batchSize = 50
$batchNumber = 0

for ($offset = 0; $offset -lt $rows.Count; $offset += $batchSize) {
    $batchNumber++
    $batch = @($rows | Select-Object -Skip $offset -First $batchSize)
    $ids = @($batch | ForEach-Object { ($_.openalex_id -replace '^https://openalex.org/', '') })
    $filterValue = 'openalex_id:' + ($ids -join '|')
    $parameters = [ordered]@{
        filter = $filterValue
        'per-page' = '200'
        select = 'id,abstract_inverted_index'
    }
    $queryString = ($parameters.GetEnumerator() | ForEach-Object {
        '{0}={1}' -f [uri]::EscapeDataString($_.Key), [uri]::EscapeDataString([string]$_.Value)
    }) -join '&'
    $webResponse = Invoke-WebRequest -Uri ("https://api.openalex.org/works?$queryString") -Headers $headers
    $rawContent = [string]$webResponse.Content
    $response = $rawContent | ConvertFrom-Json -AsHashtable
    $rawFile = Join-Path $outputPath ('abstract-batch-{0:d3}.json' -f $batchNumber)
    $rawContent | Set-Content -LiteralPath $rawFile -Encoding utf8NoBOM

    foreach ($item in @($response['results'])) {
        $abstracts[[string]$item['id']] = ConvertFrom-InvertedAbstract $item['abstract_inverted_index']
    }
    Start-Sleep -Milliseconds 250
}

$enriched = foreach ($row in $rows) {
    $abstract = [string]$abstracts[$row.openalex_id]
    $row | Select-Object *,
        @{n='abstract_available';e={-not [string]::IsNullOrWhiteSpace($abstract)}},
        @{n='abstract_text';e={$abstract}},
        @{n='abstract_screening_decision';e={'pending'}},
        @{n='abstract_screening_reason';e={''}}
}

$outputFile = Join-Path $outputPath 'title-abstract-source.csv'
$enriched | Export-Csv -LiteralPath $outputFile -NoTypeInformation -Encoding utf8NoBOM

$manifest = Get-ChildItem -LiteralPath $outputPath -File | ForEach-Object {
    [pscustomobject]@{
        file = $_.Name
        bytes = $_.Length
        sha256 = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    }
}
$manifestFile = Join-Path $outputPath 'manifest-sha256.csv'
$manifest | Export-Csv -LiteralPath $manifestFile -NoTypeInformation -Encoding utf8NoBOM

[pscustomobject]@{
    input_rows = $rows.Count
    batches = $batchNumber
    abstracts_found = @($enriched | Where-Object abstract_available -eq 'True').Count
    abstracts_missing = @($enriched | Where-Object abstract_available -ne 'True').Count
    output_file = $outputFile
    manifest_file = $manifestFile
} | ConvertTo-Json
