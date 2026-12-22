param(
    [string]$InputCsv = "evidence/literature-searches/2026-11-10/screening/title-abstract-provisional-screening.csv",
    [string]$OutputDirectory = "evidence/literature-searches/2026-11-10/screening/human/mapping-candidates"
)

$ErrorActionPreference = "Stop"
$records = @(Import-Csv $InputCsv | Where-Object { $_.provisional_decision -eq "mapping-candidate" })
if ($records.Count -ne 553) {
    throw "Se esperaban 553 mapping-candidate y se obtuvieron $($records.Count)."
}

New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$index = for ($i = 0; $i -lt $records.Count; $i++) {
    [int]$batchNumber = [math]::Floor($i / 69) + 1
    if ($batchNumber -gt 8) { $batchNumber = 8 }
    $batchId = "MC-{0:D2}" -f $batchNumber
    [pscustomobject]@{
        global_position = $i + 1
        batch_id = $batchId
        batch_position = if ($batchNumber -lt 8) { ($i % 69) + 1 } else { $i - 483 + 1 }
        openalex_id = $records[$i].openalex_id
        title = $records[$i].title
    }
}

$index | Export-Csv (Join-Path $OutputDirectory "mapping-candidate-batch-index.csv") -NoTypeInformation -Encoding utf8

for ($batchNumber = 1; $batchNumber -le 8; $batchNumber++) {
    $batchId = "MC-{0:D2}" -f $batchNumber
    $ids = @($index | Where-Object batch_id -eq $batchId)
    $batch = foreach ($item in $ids) {
        $source = $records[$item.global_position - 1]
        [pscustomobject]@{
            batch_id = $batchId
            batch_position = $item.batch_position
            openalex_id = $source.openalex_id
            doi = $source.doi
            title = $source.title
            year = $source.year
            type = $source.type
            language = $source.language
            pathways = $source.pathways
            abstract_available = $source.abstract_available
            abstract_text = $source.abstract_text
        }
    }
    $batch | Export-Csv (Join-Path $OutputDirectory ("mapping-candidate-{0}.csv" -f $batchId.ToLower())) -NoTypeInformation -Encoding utf8
}

