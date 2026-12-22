param(
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\pilot')
)

$ErrorActionPreference = 'Stop'
$outputPath = [System.IO.Path]::GetFullPath($OutputDirectory)
$evidenceRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))

if (-not $outputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Output directory must stay inside evidence: $outputPath"
}

New-Item -ItemType Directory -Force -Path $outputPath | Out-Null

$searches = @(
    [pscustomobject]@{ Id = 'B1'; Query = '("business intelligence" OR "decision support system" OR "data analytics") AND (tourism OR tourist OR travel) AND (planning OR management OR decision)' },
    [pscustomobject]@{ Id = 'B2'; Query = '(tourism OR "tour operator") AND (dashboard OR "descriptive analytics" OR "performance indicator" OR KPI) AND (demand OR booking OR operation)' },
    [pscustomobject]@{ Id = 'B3'; Query = '("tourism demand forecasting" OR "tourist arrivals forecasting" OR "tourism demand prediction") AND ("machine learning" OR regression OR "time series" OR forecasting)' },
    [pscustomobject]@{ Id = 'B4'; Query = '("booking curve" OR "booking pace" OR "pickup forecasting" OR "advance booking") AND (tourism OR hotel OR travel OR tour)' },
    [pscustomobject]@{ Id = 'B5'; Query = '("tour operator" OR "tour package" OR "tour departure") AND ("demand forecasting" OR analytics OR occupancy OR capacity OR booking)' },
    [pscustomobject]@{ Id = 'B6'; Query = '("analítica de datos" OR "inteligencia de negocios" OR "pronóstico de demanda") AND (turismo OR "operadora de turismo" OR "salidas turísticas")' },
    [pscustomobject]@{ Id = 'B7'; Query = '("análise de dados" OR "inteligência de negócios" OR "previsão de demanda") AND (turismo OR "operadora de turismo" OR "saídas turísticas")' }
)

$summary = [System.Collections.Generic.List[object]]::new()
$candidates = [System.Collections.Generic.List[object]]::new()

foreach ($search in $searches) {
    $parameters = [ordered]@{
        'query.bibliographic' = $search.Query
        filter = 'from-pub-date:2015-01-01,until-pub-date:2026-11-10,type:journal-article'
        rows = '20'
        sort = 'relevance'
        order = 'desc'
        select = 'DOI,title,author,published,container-title,type,URL,is-referenced-by-count,abstract,link,license'
    }

    $queryString = ($parameters.GetEnumerator() | ForEach-Object {
        '{0}={1}' -f [uri]::EscapeDataString($_.Key), [uri]::EscapeDataString([string]$_.Value)
    }) -join '&'

    $url = "https://api.crossref.org/works?$queryString"
    $response = Invoke-RestMethod -Uri $url -Headers @{ 'User-Agent' = 'proyecto-monografia-pilot/0.1' }
    $rawFile = Join-Path $outputPath ("crossref-{0}.json" -f $search.Id.ToLowerInvariant())
    $response | ConvertTo-Json -Depth 30 | Set-Content -LiteralPath $rawFile -Encoding utf8NoBOM

    $items = @($response.message.items)
    $summary.Add([pscustomobject]@{
        search_id = $search.Id
        platform = 'Crossref'
        executed_at = (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz')
        query = $search.Query
        filter = $parameters.filter
        reported_total = [int64]$response.message.'total-results'
        retrieved = $items.Count
        raw_file = [System.IO.Path]::GetRelativePath($evidenceRoot, $rawFile).Replace('\', '/')
    })

    foreach ($item in $items) {
        $title = if ($item.title) { [string]$item.title[0] } else { '' }
        $container = if ($item.'container-title') { [string]$item.'container-title'[0] } else { '' }
        $authors = @($item.author | ForEach-Object { (($_.family, $_.given) -ne '') -join ', ' }) -join '; '
        $year = $null
        if ($item.published.'date-parts') { $year = $item.published.'date-parts'[0][0] }
        $hasFullTextLink = @($item.link).Count -gt 0

        $candidates.Add([pscustomobject]@{
            search_id = $search.Id
            doi = [string]$item.DOI
            title = $title
            authors = $authors
            year = $year
            source = $container
            type = [string]$item.type
            language = [string]$item.language
            cited_by_crossref = [int]$item.'is-referenced-by-count'
            url = [string]$item.URL
            has_full_text_link = $hasFullTextLink
        })
    }

    Start-Sleep -Milliseconds 250
}

$summaryFile = Join-Path $outputPath 'pilot-summary.csv'
$summary | Export-Csv -LiteralPath $summaryFile -NoTypeInformation -Encoding utf8NoBOM

$candidateFile = Join-Path $outputPath 'pilot-candidates.csv'
$candidates | Export-Csv -LiteralPath $candidateFile -NoTypeInformation -Encoding utf8NoBOM

$deduplicated = $candidates | Group-Object {
    if ($_.doi) { 'doi:' + $_.doi.ToLowerInvariant() }
    else { 'title:' + (($_.title.ToLowerInvariant() -replace '[^\p{L}\p{Nd}]', '')) }
} | ForEach-Object {
    $first = $_.Group | Select-Object -First 1
    [pscustomobject]@{
        search_ids = ($_.Group.search_id | Sort-Object -Unique) -join ';'
        doi = $first.doi
        title = $first.title
        authors = $first.authors
        year = $first.year
        source = $first.source
        type = $first.type
        language = $first.language
        cited_by_crossref = $first.cited_by_crossref
        url = $first.url
        has_full_text_link = $first.has_full_text_link
        pilot_decision = 'pending-screening'
        screening_note = ''
    }
}

$deduplicatedFile = Join-Path $outputPath 'pilot-candidates-deduplicated.csv'
$deduplicated | Export-Csv -LiteralPath $deduplicatedFile -NoTypeInformation -Encoding utf8NoBOM

[pscustomobject]@{
    output_directory = $outputPath
    searches = $summary.Count
    retrieved_rows = $candidates.Count
    unique_candidates = @($deduplicated).Count
    summary_file = $summaryFile
    candidates_file = $candidateFile
    deduplicated_file = $deduplicatedFile
} | ConvertTo-Json
