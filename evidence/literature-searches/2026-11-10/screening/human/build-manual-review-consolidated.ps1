param(
    [string]$OutputPath = "manual-review-human-screening.csv"
)

$inputs = 1..4 | ForEach-Object { "manual-review-batch-{0:D2}.csv" -f $_ }
$records = foreach ($inputFile in $inputs) {
    if (-not (Test-Path $inputFile)) {
        throw "No se encontró el lote requerido: $inputFile"
    }
    Import-Csv $inputFile
}

if ($records.Count -ne 156) {
    throw "Se esperaban 156 decisiones y se encontraron $($records.Count)."
}

if (($records.openalex_id | Sort-Object -Unique).Count -ne 156) {
    throw "El consolidado contiene identificadores repetidos."
}

$records |
    Sort-Object batch_id, @{ Expression = { [int]$_.batch_position } } |
    Export-Csv $OutputPath -NoTypeInformation -Encoding utf8

