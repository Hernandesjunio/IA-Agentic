#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$memory = Join-Path $ProjectRoot ".github\memory"
$history = Join-Path $memory "validation-history.md"
$unresolved = Join-Path $memory "unresolved-questions.md"
$contradictions = Join-Path $memory "contradiction-log.md"
if (-not (Test-Path $history)) {
    Write-Error "Missing validation-history.md"
    exit 1
}

$lastResult = $null
foreach ($line in Get-Content $history) {
    if ($line -notmatch '^\|') { continue }
    if ($line -match '^\|[\s-]+\|') { continue }

    $cells = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
    if ($cells.Count -lt 3) { continue }
    if ($cells[0].ToLowerInvariant() -eq "timestamp") { continue }

    $tipo = $cells[1].ToLowerInvariant()
    $resultado = $cells[2].ToLowerInvariant()
    if ($tipo -eq "self-consistency") {
        $lastResult = $resultado
    }
}

if (-not $lastResult) {
    Write-Error "No self-consistency entry found in validation-history.md"
    exit 1
}

if ($lastResult -ne "pass") {
    Write-Error "Last self-consistency is not pass: $lastResult"
    exit 1
}

$openBlockers = 0
if (Test-Path $unresolved) {
    foreach ($line in Get-Content $unresolved) {
        if ($line -notmatch '^\|') { continue }
        if ($line -match '^\|[\s-]+\|') { continue }

        $cells = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
        if ($cells.Count -lt 4) { continue }
        if ($cells[0].ToLowerInvariant() -eq "id") { continue }

        $status = $cells[3].ToLowerInvariant()
        $raw = $line.ToLowerInvariant()
        $isNonBlocking = $raw -match 'não bloqueia|nao bloqueia|non-blocking|opcional|fase posterior'
        if ($status -match 'open' -and -not $isNonBlocking) {
            $openBlockers++
        }
    }
}

if ($openBlockers -gt 0) {
    Write-Error "Open blocking unresolved questions: $openBlockers"
    exit 1
}

$openContradictions = 0
if (Test-Path $contradictions) {
    foreach ($line in Get-Content $contradictions) {
        if ($line -notmatch '^\|') { continue }
        if ($line -match '^\|[\s-]+\|') { continue }

        $cells = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
        if ($cells.Count -lt 4) { continue }
        if ($cells[0].ToLowerInvariant() -eq "id") { continue }

        if ($line.ToLowerInvariant() -match '\|\s*open\s*\|?') {
            $openContradictions++
        }
    }
}

if ($openContradictions -gt 0) {
    Write-Error "Open contradictions found: $openContradictions"
    exit 1
}

Write-Host "OK: latest self-consistency pass; no blocking memory issues"
exit 0
