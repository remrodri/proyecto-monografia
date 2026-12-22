param(
    [string]$InputPath = "../title-abstract-provisional-screening.csv",
    [string]$OutputPath = "manual-review-batch-index.csv"
)

$records = Import-Csv $InputPath |
    Where-Object { $_.provisional_decision -eq "manual-review" } |
    Sort-Object @{ Expression = { if ($_.duplicate_status -eq "manual-review") { 0 } else { 1 } } }, openalex_id

if ($records.Count -ne 156) {
    throw "Se esperaban 156 registros manual-review y se encontraron $($records.Count)."
}

$index = for ($position = 0; $position -lt $records.Count; $position++) {
    $record = $records[$position]
    [pscustomobject]@{
        batch_id          = "MR-{0:D2}" -f [int]([math]::Floor($position / 39) + 1)
        batch_position    = ($position % 39) + 1
        openalex_id       = $record.openalex_id
        title             = $record.title
        year              = $record.year
        abstract_available = $record.abstract_available
        duplicate_status  = $record.duplicate_status
        duplicate_group   = $record.duplicate_group
    }
}

$index | Export-Csv $OutputPath -NoTypeInformation -Encoding utf8

