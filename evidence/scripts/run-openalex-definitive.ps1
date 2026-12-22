param(
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\literature-searches\2026-11-10\openalex-definitive')
)

$ErrorActionPreference = 'Stop'
$projectRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$evidenceRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$outputPath = [System.IO.Path]::GetFullPath($OutputDirectory)

if (-not $outputPath.StartsWith($evidenceRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Output directory must stay inside evidence: $outputPath"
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

New-Item -ItemType Directory -Force -Path $outputPath | Out-Null

$defaultFilter = 'from_publication_date:2015-01-01,to_publication_date:2026-11-10,type:article|review'
$searches = @(
    [pscustomobject]@{ Id = 'B1'; Version = 'v5'; Query = '("business intelligence" AND (tourism OR hospitality)) OR ("decision support system" AND "tourism planning")'; Filter = $defaultFilter },
    [pscustomobject]@{ Id = 'B2'; Version = 'v6'; Query = '"tourism dashboard" OR "tourism performance dashboard" OR "tourism analytics dashboard" OR "tour operator dashboard"'; Filter = $defaultFilter },
    [pscustomobject]@{ Id = 'B3'; Version = 'v2'; Query = '("tourism demand forecasting" OR "tourist arrivals forecasting" OR "tourism demand prediction") AND ("machine learning" OR regression OR "time series" OR forecasting)'; Filter = $defaultFilter },
    [pscustomobject]@{ Id = 'B4'; Version = 'v2'; Query = '("booking curve" OR "booking pace" OR "pickup forecasting" OR "advance booking") AND (tourism OR hotel OR travel)'; Filter = $defaultFilter },
    [pscustomobject]@{ Id = 'B5'; Version = 'v4'; Query = '("tour operator" AND ("demand forecasting" OR analytics OR "decision support")) OR ("tour departure" AND (forecasting OR occupancy OR capacity))'; Filter = $defaultFilter },
    [pscustomobject]@{ Id = 'B6'; Version = 'v3'; Query = '(("inteligencia de negocios" OR "analítica de datos") AND turismo) OR ("pronóstico de demanda" AND turismo)'; Filter = "$defaultFilter,language:es" },
    [pscustomobject]@{ Id = 'B7'; Version = 'v4'; Query = '("inteligência de negócios" AND turismo) OR ("previsão de demanda" AND turismo)'; Filter = "$defaultFilter,language:pt" }
)

$headers = @{
    Authorization = "Bearer $apiKey"
    'User-Agent' = 'proyecto-monografia-openalex-definitive/0.1'
}
$selectFields = 'id,doi,display_name,publication_year,publication_date,type,language,cited_by_count,authorships,primary_location,open_access,keywords,topics,relevance_score'
$summary = [System.Collections.Generic.List[object]]::new()
$allCandidates = [System.Collections.Generic.List[object]]::new()

foreach ($search in $searches) {
    $familyDirectory = Join-Path $outputPath $search.Id.ToLowerInvariant()
    New-Item -ItemType Directory -Force -Path $familyDirectory | Out-Null
    $cursor = '*'
    $pageNumber = 0
    $familyRows = 0
    $reportedTotal = $null

    do {
        $pageNumber++
        $parameters = [ordered]@{
            'search.title_and_abstract' = $search.Query
            filter = $search.Filter
            'per-page' = '200'
            cursor = $cursor
            select = $selectFields
        }
        $queryString = ($parameters.GetEnumerator() | ForEach-Object {
            '{0}={1}' -f [uri]::EscapeDataString($_.Key), [uri]::EscapeDataString([string]$_.Value)
        }) -join '&'
        $url = "https://api.openalex.org/works?$queryString"
        $response = Invoke-RestMethod -Uri $url -Headers $headers

        if ($null -eq $reportedTotal) {
            $reportedTotal = [int64]$response.meta.count
        }

        $rawFile = Join-Path $familyDirectory ('page-{0:d3}.json' -f $pageNumber)
        $response | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $rawFile -Encoding utf8NoBOM
        $items = @($response.results)
        $familyRows += $items.Count

        foreach ($item in $items) {
            $authors = @($item.authorships | ForEach-Object { $_.author.display_name }) -join '; '
            $source = ''
            if ($item.primary_location -and $item.primary_location.source) {
                $source = [string]$item.primary_location.source.display_name
            }
            $keywords = @($item.keywords | ForEach-Object { $_.display_name }) -join '; '
            $topics = @($item.topics | ForEach-Object { $_.display_name }) -join '; '

            $allCandidates.Add([pscustomobject]@{
                search_id = $search.Id
                query_version = $search.Version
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

        $cursor = [string]$response.meta.next_cursor
        Start-Sleep -Milliseconds 250
    } while ($items.Count -gt 0 -and -not [string]::IsNullOrWhiteSpace($cursor))

    $summary.Add([pscustomobject]@{
        search_id = $search.Id
        query_version = $search.Version
        executed_at = (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz')
        search_scope = 'title_and_abstract'
        query = $search.Query
        filter = $search.Filter
        reported_total = $reportedTotal
        retrieved = $familyRows
        pages = $pageNumber
        evidence_directory = [System.IO.Path]::GetRelativePath($evidenceRoot, $familyDirectory).Replace('\', '/')
    })
}

$summaryFile = Join-Path $outputPath 'definitive-summary.csv'
$summary | Export-Csv -LiteralPath $summaryFile -NoTypeInformation -Encoding utf8NoBOM

$allFile = Join-Path $outputPath 'definitive-all-results.csv'
$allCandidates | Export-Csv -LiteralPath $allFile -NoTypeInformation -Encoding utf8NoBOM

$deduplicated = $allCandidates | Group-Object {
    if ($_.doi) { 'doi:' + $_.doi.ToLowerInvariant() }
    else { 'openalex:' + $_.openalex_id.ToLowerInvariant() }
} | ForEach-Object {
    $first = $_.Group | Sort-Object relevance_score -Descending | Select-Object -First 1
    [pscustomobject]@{
        search_ids = ($_.Group.search_id | Sort-Object -Unique) -join ';'
        query_versions = ($_.Group.query_version | Sort-Object -Unique) -join ';'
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
        max_relevance_score = $first.relevance_score
        keywords = $first.keywords
        topics = $first.topics
        title_abstract_decision = 'pending-screening'
        exclusion_reason = ''
        full_text_status = 'not-checked'
        quality_status = 'not-assessed'
    }
}

$deduplicatedFile = Join-Path $outputPath 'definitive-deduplicated.csv'
$deduplicated | Export-Csv -LiteralPath $deduplicatedFile -NoTypeInformation -Encoding utf8NoBOM

$manifest = Get-ChildItem -LiteralPath $outputPath -Recurse -File | ForEach-Object {
    [pscustomobject]@{
        file = [System.IO.Path]::GetRelativePath($outputPath, $_.FullName).Replace('\', '/')
        bytes = $_.Length
        sha256 = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    }
}
$manifestFile = Join-Path $outputPath 'manifest-sha256.csv'
$manifest | Export-Csv -LiteralPath $manifestFile -NoTypeInformation -Encoding utf8NoBOM

[pscustomobject]@{
    output_directory = $outputPath
    families = $summary.Count
    retrieved_rows = $allCandidates.Count
    unique_records = @($deduplicated).Count
    summary_file = $summaryFile
    all_results_file = $allFile
    deduplicated_file = $deduplicatedFile
    manifest_file = $manifestFile
} | ConvertTo-Json
