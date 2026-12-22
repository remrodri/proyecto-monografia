param(
    [string]$ApiKey,
    [ValidateSet('v1', 'v2', 'v3', 'v4', 'v5', 'v6')]
    [string]$Version = 'v1',
    [string]$OutputDirectory
)

$ErrorActionPreference = 'Stop'
$projectRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))

if ([string]::IsNullOrWhiteSpace($ApiKey)) {
    $localEnvFile = Join-Path $projectRoot '.env'
    if (Test-Path -LiteralPath $localEnvFile) {
        $keyLine = Get-Content -LiteralPath $localEnvFile | Where-Object {
            $_ -match '^\s*OPENALEX_API_KEY\s*='
        } | Select-Object -First 1

        if ($keyLine) {
            $ApiKey = ($keyLine -split '=', 2)[1].Trim().Trim('"').Trim("'")
        }
    }
}

if ([string]::IsNullOrWhiteSpace($ApiKey) -and -not [string]::IsNullOrWhiteSpace($env:OPENALEX_API_KEY)) {
    $ApiKey = $env:OPENALEX_API_KEY
}

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $folder = switch ($Version) {
        'v1' { 'openalex-pilot' }
        'v2' { 'openalex-pilot-v2' }
        'v3' { 'openalex-pilot-v3' }
        'v4' { 'openalex-pilot-v4' }
        'v5' { 'openalex-pilot-v5' }
        'v6' { 'openalex-pilot-v6' }
    }
    $OutputDirectory = Join-Path $PSScriptRoot "..\literature-searches\2026-11-10\$folder"
}
$outputPath = [System.IO.Path]::GetFullPath($OutputDirectory)
$evidenceRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))

if (-not $outputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Output directory must stay inside evidence: $outputPath"
}

if ([string]::IsNullOrWhiteSpace($ApiKey)) {
    throw 'OpenAlex API key not found. Add OPENALEX_API_KEY to the local .env file or the process environment.'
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

if ($Version -eq 'v2') {
    $searches = @(
        [pscustomobject]@{ Id = 'B1'; Query = '("business intelligence" OR "decision support system") AND (tourism OR tourist)' },
        [pscustomobject]@{ Id = 'B2'; Query = '(dashboard OR "descriptive analytics" OR "performance indicator") AND (tourism OR "tour operator")' },
        [pscustomobject]@{ Id = 'B3'; Query = '("tourism demand forecasting" OR "tourist arrivals forecasting" OR "tourism demand prediction") AND ("machine learning" OR regression OR "time series" OR forecasting)' },
        [pscustomobject]@{ Id = 'B4'; Query = '("booking curve" OR "booking pace" OR "pickup forecasting" OR "advance booking") AND (tourism OR hotel OR travel)' },
        [pscustomobject]@{ Id = 'B5'; Query = '("tour operator" OR "tour departure") AND (analytics OR forecasting OR occupancy OR capacity OR booking)' },
        [pscustomobject]@{ Id = 'B6'; Query = '(("inteligencia de negocios" OR "analítica de datos") AND turismo) OR ("pronóstico de demanda" AND turismo)' },
        [pscustomobject]@{ Id = 'B7'; Query = '(("inteligência de negócios" OR "análise de dados") AND turismo) OR ("previsão de demanda" AND turismo)' }
    )
}

if ($Version -eq 'v3') {
    $searches = @(
        [pscustomobject]@{
            Id = 'B5'
            Query = '("tour operator" OR "tour departure") AND ("demand forecast" OR "demand forecasting" OR analytics OR occupancy OR capacity OR "decision support") NOT "best tour operators"'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
        },
        [pscustomobject]@{
            Id = 'B6'
            Query = '(("inteligencia de negocios" OR "analítica de datos") AND turismo) OR ("pronóstico de demanda" AND turismo)'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review,language:es'
        },
        [pscustomobject]@{
            Id = 'B7'
            Query = '(("inteligência de negócios" OR "análise de dados") AND turismo) OR "previsão de demanda turística"'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review,language:pt'
        }
    )
}

if ($Version -eq 'v4') {
    $searches = @(
        [pscustomobject]@{
            Id = 'B5'
            Query = '("tour operator" AND ("demand forecasting" OR analytics OR "decision support")) OR ("tour departure" AND (forecasting OR occupancy OR capacity))'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
        },
        [pscustomobject]@{
            Id = 'B7'
            Query = '("inteligência de negócios" AND turismo) OR ("previsão de demanda" AND turismo)'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review,language:pt'
        }
    )
}

if ($Version -eq 'v5') {
    $searches = @(
        [pscustomobject]@{
            Id = 'B1'
            Query = '("business intelligence" AND (tourism OR hospitality)) OR ("decision support system" AND "tourism planning")'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
        },
        [pscustomobject]@{
            Id = 'B2'
            Query = '((dashboard OR "descriptive analytics") AND (tourism OR "tour operator")) OR "tourism performance indicator"'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
        }
    )
}

if ($Version -eq 'v6') {
    $searches = @(
        [pscustomobject]@{
            Id = 'B2'
            Query = '"tourism dashboard" OR "tourism performance dashboard" OR "tourism analytics dashboard" OR "tour operator dashboard"'
            Filter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
        }
    )
}

$summary = [System.Collections.Generic.List[object]]::new()
$candidates = [System.Collections.Generic.List[object]]::new()
$headers = @{
    Authorization = "Bearer $ApiKey"
    'User-Agent' = 'proyecto-monografia-openalex-pilot/0.1'
}

foreach ($search in $searches) {
    $defaultFilter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
    $activeFilter = if ($search.PSObject.Properties.Name -contains 'Filter') { $search.Filter } else { $defaultFilter }
    $parameters = [ordered]@{
        filter = $activeFilter
        'per-page' = '25'
        select = 'id,doi,display_name,publication_year,publication_date,type,language,cited_by_count,authorships,primary_location,open_access,keywords,topics,relevance_score'
    }
    $searchParameter = if ($Version -eq 'v1') { 'search' } else { 'search.title_and_abstract' }
    $parameters[$searchParameter] = $search.Query

    $queryString = ($parameters.GetEnumerator() | ForEach-Object {
        '{0}={1}' -f [uri]::EscapeDataString($_.Key), [uri]::EscapeDataString([string]$_.Value)
    }) -join '&'

    $url = "https://api.openalex.org/works?$queryString"
    $response = Invoke-RestMethod -Uri $url -Headers $headers
    $rawFile = Join-Path $outputPath ("openalex-{0}.json" -f $search.Id.ToLowerInvariant())
    $response | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $rawFile -Encoding utf8NoBOM

    $items = @($response.results)
    $summary.Add([pscustomobject]@{
        search_id = $search.Id
        platform = 'OpenAlex'
        executed_at = (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz')
        query = $search.Query
        search_scope = $searchParameter
        filter = $parameters.filter
        reported_total = [int64]$response.meta.count
        retrieved = $items.Count
        raw_file = [System.IO.Path]::GetRelativePath($evidenceRoot, $rawFile).Replace('\', '/')
    })

    foreach ($item in $items) {
        $authors = @($item.authorships | ForEach-Object { $_.author.display_name }) -join '; '
        $source = ''
        if ($item.primary_location -and $item.primary_location.source) {
            $source = [string]$item.primary_location.source.display_name
        }
        $keywords = @($item.keywords | ForEach-Object { $_.display_name }) -join '; '
        $topics = @($item.topics | ForEach-Object { $_.display_name }) -join '; '

        $candidates.Add([pscustomobject]@{
            search_id = $search.Id
            openalex_id = [string]$item.id
            doi = [string]$item.doi
            title = [string]$item.display_name
            authors = $authors
            year = $item.publication_year
            publication_date = [string]$item.publication_date
            source = $source
            type = [string]$item.type
            language = [string]$item.language
            cited_by_openalex = [int]$item.cited_by_count
            is_open_access = [bool]$item.open_access.is_oa
            oa_status = [string]$item.open_access.oa_status
            relevance_score = [double]$item.relevance_score
            keywords = $keywords
            topics = $topics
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
    else { 'openalex:' + $_.openalex_id.ToLowerInvariant() }
} | ForEach-Object {
    $first = $_.Group | Select-Object -First 1
    [pscustomobject]@{
        search_ids = ($_.Group.search_id | Sort-Object -Unique) -join ';'
        openalex_id = $first.openalex_id
        doi = $first.doi
        title = $first.title
        authors = $first.authors
        year = $first.year
        publication_date = $first.publication_date
        source = $first.source
        type = $first.type
        language = $first.language
        cited_by_openalex = $first.cited_by_openalex
        is_open_access = $first.is_open_access
        oa_status = $first.oa_status
        relevance_score = $first.relevance_score
        keywords = $first.keywords
        topics = $first.topics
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
