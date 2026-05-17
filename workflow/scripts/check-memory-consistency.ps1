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
    $lines = Get-Content $unresolved
    $statusIdx = -1
    $impactoIdx = -1
    foreach ($line in $lines) {
        if ($line -notmatch '^\|' -or $line -match '^\|[\s-]+\|') { continue }
        if ($line -match '(?i)Impacto' -and $line -match '(?i)Status' -and $line -match '(?i)ID') {
            $hdr = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
            for ($i = 0; $i -lt $hdr.Count; $i++) {
                $h = $hdr[$i].ToLowerInvariant()
                if ($h -eq 'status') { $statusIdx = $i }
                if ($h -eq 'impacto') { $impactoIdx = $i }
            }
            break
        }
    }
    if ($statusIdx -lt 0 -or $impactoIdx -lt 0) {
        Write-Error "unresolved-questions.md must define Status and Impacto columns in header"
        exit 2
    }
    $invalid = $false
    foreach ($line in $lines) {
        if ($line -notmatch '^\|' -or $line -match '^\|[\s-]+\|') { continue }
        $cells = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
        if ($cells.Count -le [Math]::Max($statusIdx, $impactoIdx)) { continue }
        if ($cells[0].ToLowerInvariant() -eq 'id') { continue }
        $status = $cells[$statusIdx].ToLowerInvariant()
        $impacto = $cells[$impactoIdx].ToLowerInvariant()
        if ($status -notmatch 'open') { continue }
        if ([string]::IsNullOrWhiteSpace($impacto)) {
            Write-Error "Open row with empty Impacto (ID $($cells[0]))"
            $invalid = $true
            continue
        }
        $isNb = $impacto -match 'não bloqueante|nao bloqueante|non-blocking|não-bloqueante|opcional|fase posterior'
        $isBl = ($impacto -match 'bloqueante') -and -not $isNb
        if ($isNb) { continue }
        if ($isBl) { $openBlockers++; continue }
        Write-Error "Unknown Impacto for open row (ID $($cells[0])): $impacto"
        $invalid = $true
    }
    if ($invalid) { exit 2 }
}

if ($openBlockers -gt 0) {
    Write-Error "Open blocking unresolved questions: $openBlockers"
    exit 1
}

$openContradictions = 0
if (Test-Path $contradictions) {
    $resCol = -1
    foreach ($line in Get-Content $contradictions) {
        if ($line -notmatch '^\|') { continue }
        $low = $line.ToLowerInvariant()
        if ($low -match '\|\s*id\s*\|' -and ($low -match 'fontes em conflito' -or $low -match '\|fontes\|')) {
            $resCol = -1
            $hdr = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
            for ($i = 0; $i -lt $hdr.Count; $i++) {
                $h = $hdr[$i].ToLowerInvariant()
                if ($h -eq 'resolução' -or $h -eq 'resolucao') { $resCol = $i }
                elseif ($h -match '^status\s*/\s*resolu') { $resCol = $i }
            }
            continue
        }
        if ($line -match '^\|[\s-]+\|') { continue }
        if ($resCol -lt 0) { continue }
        $cells = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
        if ($cells.Count -le $resCol) { continue }
        $id = $cells[0].ToLowerInvariant()
        if ([string]::IsNullOrWhiteSpace($id) -or $id -eq 'id') { continue }
        $val = $cells[$resCol].ToLowerInvariant()
        if ([string]::IsNullOrWhiteSpace($val)) { continue }
        $isOpen = $val -match '^(open|pendente|em aberto)$' -or $val -match '^pendente' -or $val -match '^open([^a-z]|$)'
        if ($isOpen) { $openContradictions++ }
    }
}

if ($openContradictions -gt 0) {
    Write-Error "Open contradictions found: $openContradictions"
    exit 1
}

Write-Host "OK: latest self-consistency pass; no blocking memory issues"
exit 0
