param(
    [string]$RepositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot "../.."))
)

$ErrorActionPreference = "Stop"
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$searchRoot = Join-Path $RepositoryRoot "evidence/literature-searches/2026-11-10"
$definitiveRoot = Join-Path $searchRoot "openalex-definitive"
$screeningRoot = Join-Path $searchRoot "screening"
$outputRoot = Join-Path $RepositoryRoot "evidence/bibliometric-results"
New-Item -ItemType Directory -Force -Path $outputRoot | Out-Null

$allPath = Join-Path $definitiveRoot "definitive-all-results.csv"
$firstDedupPath = Join-Path $definitiveRoot "definitive-deduplicated.csv"
$corpusPath = Join-Path $definitiveRoot "definitive-deduplicated-v2.csv"
$screeningPath = Join-Path $screeningRoot "title-abstract-provisional-screening.csv"

$all = @(Import-Csv $allPath)
$firstDedup = @(Import-Csv $firstDedupPath)
$corpus = @(Import-Csv $corpusPath)
$screening = @(Import-Csv $screeningPath)

function Assert-Condition {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw "Control de reproducibilidad fallido: $Message" }
}

$requiredCorpusColumns = @('search_ids', 'openalex_id', 'title', 'year', 'publication_date', 'source', 'type', 'language', 'cited_by_openalex', 'is_open_access', 'oa_status', 'duplicate_status')
$corpusColumns = @($corpus[0].PSObject.Properties.Name)
foreach ($column in $requiredCorpusColumns) {
    Assert-Condition ($corpusColumns -contains $column) "falta la columna '$column' en el corpus depurado"
}
$screeningColumns = @($screening[0].PSObject.Properties.Name)
Assert-Condition ($screeningColumns -contains 'provisional_decision') "falta la columna 'provisional_decision' en el cribado"
Assert-Condition ($all.Count -eq 744) "se esperaban 744 recuperaciones brutas y se encontraron $($all.Count)"
Assert-Condition ($firstDedup.Count -eq 738) "se esperaban 738 registros tras la primera deduplicación y se encontraron $($firstDedup.Count)"
Assert-Condition ($corpus.Count -eq 735) "se esperaban 735 registros tras la depuración secundaria y se encontraron $($corpus.Count)"
Assert-Condition ($screening.Count -eq $corpus.Count) "el cribado tiene $($screening.Count) filas y el corpus $($corpus.Count)"
Assert-Condition (@($corpus.openalex_id | Sort-Object -Unique).Count -eq $corpus.Count) "OpenAlex ID no es único en el corpus depurado"

function Export-Table {
    param([object[]]$Rows, [string]$Name)
    $Rows | Export-Csv (Join-Path $outputRoot $Name) -NoTypeInformation -Encoding utf8
}

function Md-Table {
    param([object[]]$Rows, [string[]]$Columns)
    if ($Rows.Count -eq 0) { return "_Sin datos._" }
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add("| " + ($Columns -join " | ") + " |")
    $lines.Add("| " + (($Columns | ForEach-Object { "---" }) -join " | ") + " |")
    foreach ($row in $Rows) {
        $values = foreach ($column in $Columns) {
            $value = [string]$row.$column
            $value.Replace("|", "\|").Replace("`r", " ").Replace("`n", " ")
        }
        $lines.Add("| " + ($values -join " | ") + " |")
    }
    return ($lines -join "`n")
}

$flow = @(
    [pscustomobject]@{ etapa = "Recuperaciones brutas"; registros = $all.Count; diferencia_anterior = "" }
    [pscustomobject]@{ etapa = "Después de deduplicar por DOI/OpenAlex ID"; registros = $firstDedup.Count; diferencia_anterior = $firstDedup.Count - $all.Count }
    [pscustomobject]@{ etapa = "Después de depuración secundaria"; registros = $corpus.Count; diferencia_anterior = $corpus.Count - $firstDedup.Count }
)

$byYear = @($corpus | Group-Object year | Sort-Object { [int]$_.Name } | ForEach-Object {
    [pscustomobject]@{ anio = $_.Name; publicaciones = $_.Count; porcentaje = ([math]::Round(100 * $_.Count / $corpus.Count, 1)).ToString("0.0", $culture) }
})

$byLanguage = @($corpus | ForEach-Object { if ([string]::IsNullOrWhiteSpace($_.language)) { "no_informado" } else { $_.language } } |
    Group-Object | Sort-Object Count -Descending | ForEach-Object {
        [pscustomobject]@{ idioma = $_.Name; registros = $_.Count; porcentaje = ([math]::Round(100 * $_.Count / $corpus.Count, 1)).ToString("0.0", $culture) }
    })

$byType = @($corpus | ForEach-Object { if ([string]::IsNullOrWhiteSpace($_.type)) { "no_informado" } else { $_.type } } |
    Group-Object | Sort-Object Count -Descending | ForEach-Object {
        [pscustomobject]@{ tipo = $_.Name; registros = $_.Count; porcentaje = ([math]::Round(100 * $_.Count / $corpus.Count, 1)).ToString("0.0", $culture) }
    })

$byOa = @($corpus | ForEach-Object { if ([string]::IsNullOrWhiteSpace($_.oa_status)) { "no_informado" } else { $_.oa_status } } |
    Group-Object | Sort-Object Count -Descending | ForEach-Object {
        [pscustomobject]@{ estado_acceso = $_.Name; registros = $_.Count; porcentaje = ([math]::Round(100 * $_.Count / $corpus.Count, 1)).ToString("0.0", $culture) }
    })

$familyRows = foreach ($family in 1..7) {
    $id = "B$family"
    $count = @($corpus | Where-Object { (($_.search_ids -split ';') | ForEach-Object { $_.Trim() }) -contains $id }).Count
    [pscustomobject]@{ familia = $id; registros = $count; porcentaje_del_corpus = ([math]::Round(100 * $count / $corpus.Count, 1)).ToString("0.0", $culture) }
}
$byFamily = @($familyRows)

$topSources = @($corpus | ForEach-Object { if ([string]::IsNullOrWhiteSpace($_.source)) { "No informado" } else { $_.source.Trim() } } |
    Group-Object | Sort-Object -Property @{ Expression = 'Count'; Descending = $true }, @{ Expression = 'Name'; Descending = $false } | Select-Object -First 15 | ForEach-Object {
        [pscustomobject]@{ fuente = $_.Name; registros = $_.Count }
    })

$topCited = @($corpus | Sort-Object { [int]$_.cited_by_openalex } -Descending | Select-Object -First 15 | ForEach-Object {
    [pscustomobject]@{
        titulo = $_.title
        anio = $_.year
        fuente = $_.source
        citas_openalex = [int]$_.cited_by_openalex
        openalex_id = $_.openalex_id
    }
})

$screeningByDecision = @($screening | Group-Object provisional_decision | Sort-Object Count -Descending | ForEach-Object {
    [pscustomobject]@{ categoria_provisional = $_.Name; registros = $_.Count; porcentaje = ([math]::Round(100 * $_.Count / $screening.Count, 1)).ToString("0.0", $culture) }
})

$inputManifest = @($allPath, $firstDedupPath, $corpusPath, $screeningPath | ForEach-Object {
    $file = Get-Item $_
    [pscustomobject]@{
        archivo = $file.FullName.Substring($RepositoryRoot.Length + 1).Replace('\', '/')
        filas = @(Import-Csv $file.FullName).Count
        sha256 = (Get-FileHash $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    }
})

Export-Table $flow "flow.csv"
Export-Table $byYear "publications-by-year.csv"
Export-Table $byFamily "records-by-search-family.csv"
Export-Table $byLanguage "records-by-language.csv"
Export-Table $byType "records-by-type.csv"
Export-Table $byOa "records-by-open-access.csv"
Export-Table $topSources "top-sources.csv"
Export-Table $topCited "top-cited-openalex.csv"
Export-Table $screeningByDecision "provisional-screening.csv"
Export-Table $inputManifest "input-manifest.csv"

$recentCount = @($corpus | Where-Object { [int]$_.year -ge 2021 }).Count
$oaCount = @($corpus | Where-Object { $_.is_open_access -eq "True" }).Count
$missingDoi = @($corpus | Where-Object { [string]::IsNullOrWhiteSpace($_.doi) }).Count
$missingSource = @($corpus | Where-Object { [string]::IsNullOrWhiteSpace($_.source) }).Count
$multiFamily = @($corpus | Where-Object { ($_.search_ids -split ';').Count -gt 1 }).Count
$mostFrequentYear = $byYear | Sort-Object { [int]$_.publicaciones } -Descending | Select-Object -First 1

$report = @"
# Resultados bibliométricos reproducibles

## Estado y alcance

`CORREGIDO` — 2026-11-11.

Estos resultados describen la recuperación definitiva de OpenAlex ejecutada el 2026-11-10 y depurada hasta 735 registros. Constituyen un **mapa descriptivo del corpus recuperado**, no una revisión bibliométrica exhaustiva mundial ni el corpus final de síntesis. El cribado humano y las búsquedas regionales continúan pendientes en T-204/T-205.

## Flujo del corpus

$(Md-Table $flow @('etapa','registros','diferencia_anterior'))

La depuración eliminó $($all.Count - $corpus.Count) recuperaciones: $($all.Count - $firstDedup.Count) en la primera deduplicación y $($firstDedup.Count - $corpus.Count) en la revisión secundaria.

## Distribución temporal

$(Md-Table $byYear @('anio','publicaciones','porcentaje'))

El año con más publicaciones recuperadas fue $($mostFrequentYear.anio), con $($mostFrequentYear.publicaciones) registros. En el periodo 2021–2026 se concentran $recentCount registros ($(([math]::Round(100 * $recentCount / $corpus.Count, 1)).ToString('0.0', $culture)) %), lo que muestra una producción reciente importante dentro de las cadenas ejecutadas. Esta frecuencia no demuestra por sí sola calidad ni pertinencia individual.

## Cobertura por familia de búsqueda

$(Md-Table $byFamily @('familia','registros','porcentaje_del_corpus'))

Las familias no son mutuamente excluyentes: $multiFamily registros aparecen en más de una familia, por lo que la suma de esta tabla puede superar 735. B1 corresponde a inteligencia de negocios, B2 a dashboards, B3 a pronóstico de demanda, B4 a curvas de reserva, B5 a operadores turísticos, B6 a búsquedas en español y B7 a búsquedas en portugués.

## Idioma, tipo y acceso abierto

### Idioma informado por OpenAlex

$(Md-Table $byLanguage @('idioma','registros','porcentaje'))

### Tipo documental

$(Md-Table $byType @('tipo','registros','porcentaje'))

### Estado de acceso abierto

$(Md-Table $byOa @('estado_acceso','registros','porcentaje'))

OpenAlex marca $oaCount registros como abiertos. Este metadato facilita la recuperación, pero no prueba que el texto completo haya sido descargado, leído o valorado.

## Fuentes con mayor presencia

$(Md-Table $topSources @('fuente','registros'))

La tabla informa frecuencia dentro del corpus recuperado; no es una clasificación de calidad editorial.

## Trabajos con mayor citación informada

$(Md-Table $topCited @('titulo','anio','fuente','citas_openalex','openalex_id'))

Las citas corresponden al valor informado por OpenAlex en la fecha de recuperación. Son dinámicas y no se utilizaron para decidir automáticamente la selección final ni para comparar la calidad de métodos heterogéneos.

## Organización provisional del cribado

$(Md-Table $screeningByDecision @('categoria_provisional','registros','porcentaje'))

La clasificación automática organiza el trabajo: no equivale a inclusión o exclusión académica. Los 553 candidatos de mapeo muestran que las cadenas recuperaron un conjunto amplio con conexión entre turismo y rutas analíticas; los 182 registros restantes requieren revisión humana o confirmación antes de cualquier descarte.

## Tendencias y brechas acotadas

- El pronóstico de demanda domina la recuperación por el volumen de B3, mientras que dashboards turísticos y búsquedas en portugués son mucho menos frecuentes en las cadenas ejecutadas.
- La producción recuperada se concentra en inglés y en artículos, lo que justifica complementar OpenAlex con búsquedas regionales para evitar una lectura sesgada del contexto latinoamericano.
- El corpus ofrece abundante evidencia sobre pronóstico turístico general, pero la menor recuperación de B5 indica una cobertura más limitada de trabajos directamente formulados para operadores turísticos.
- Estas observaciones describen el corpus recuperado y orientan el marco teórico; no prueban ausencia mundial de investigación ni sustituyen el análisis crítico de las fuentes seleccionadas.

## Controles y límites

- Registros sin DOI: $missingDoi.
- Registros sin fuente informada: $missingSource.
- Cuatro registros permanecen marcados para revisión manual por conflictos de título duplicado.
- La citación y el acceso abierto son metadatos variables; deben interpretarse con la fecha de corte 2026-11-10.
- Las búsquedas regionales y el cierre del cribado humano siguen pendientes; por ello, estos resultados no deben denominarse corpus final de síntesis.

## Reproducción

Desde la raíz del repositorio:

~~~powershell
./evidence/scripts/build-bibliometric-results.ps1
~~~

El script regenera este informe y las tablas CSV de la carpeta. `input-manifest.csv` conserva las rutas, filas y hashes SHA-256 de las entradas utilizadas.
"@

Set-Content -Path (Join-Path $outputRoot "README.md") -Value $report -Encoding utf8
Write-Output "Resultados generados en $outputRoot"
