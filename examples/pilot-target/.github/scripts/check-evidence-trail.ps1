#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$evidenceDir = Join-Path $ProjectRoot ".github\evidence"
$memoryDir = Join-Path $ProjectRoot ".github\memory"
if (-not (Test-Path $evidenceDir)) {
    Write-Error "Missing .github/evidence/"
    exit 1
}

$files = @(Get-ChildItem $evidenceDir -Filter "*.md" -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 0 })
if ($files.Count -eq 0) {
    Write-Error "No populated evidence markdown files found"
    exit 1
}

function Test-PopulatedTableRow {
    param([string]$Path)
    $rows = Get-Content $Path | Where-Object {
        $_ -match '^\|' -and
        $_ -notmatch '^\|[\s-]+\|' -and
        $_ -notmatch '^\|\s*(Timestamp|Script|Afirmação|Acao|Ação|Responsável|ID)\s*\|'
    }
    return [bool]$rows
}

$populatedAny = $false
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    if ((Test-PopulatedTableRow -Path $file.FullName) -or $content -match '(?m)^(pass|fail|status:|blocker_id:|## Evid[eê]ncia|## Conclus[aã]o)') {
        $populatedAny = $true
        break
    }
}
if (-not $populatedAny) {
    Write-Error "Evidence files exist but contain no populated evidence rows"
    exit 1
}

$commandReport = Join-Path $evidenceDir "command-execution-report-template.md"
if ((Test-Path $commandReport) -and (Test-PopulatedTableRow -Path $commandReport)) {
    $commandCol = -1
    $exitCol = -1
    foreach ($line in Get-Content $commandReport) {
        $cols = $line.Split('|')
        if ($line -match '^\|' -and $line -match 'Comando' -and $line -match 'Exit') {
            for ($i = 0; $i -lt $cols.Count; $i++) {
                $name = $cols[$i].Trim()
                if ($name -eq "Comando") { $commandCol = $i }
                if ($name -eq "Exit" -or $name -eq "Exit code") { $exitCol = $i }
            }
            continue
        }
        if ($line -notmatch '^\|' -or $line -match '^\|[\s-]+\|' -or $commandCol -lt 0 -or $exitCol -lt 0) { continue }
        if ($cols.Count -le [Math]::Max($commandCol, $exitCol)) { continue }
        $command = $cols[$commandCol].Trim()
        $exitCode = $cols[$exitCol].Trim()
        if ($command -and $exitCode -notmatch '^\d+$') {
            Write-Error "Command evidence missing numeric exit code: $line"
            exit 1
        }
    }
}

$sourceMap = Join-Path $evidenceDir "source-map-template.md"
if ((Test-Path $sourceMap) -and (Test-PopulatedTableRow -Path $sourceMap)) {
    $claimCol = -1
    $refCol = -1
    $verifiedCol = -1
    foreach ($line in Get-Content $sourceMap) {
        $cols = $line.Split('|')
        if ($line -match '^\|' -and $line -match 'Verificado') {
            for ($i = 0; $i -lt $cols.Count; $i++) {
                $name = $cols[$i].Trim()
                if ($name -eq "Afirmação" -or $name -eq "Afirmacao" -or $name -eq "Arquivo") { $claimCol = $i }
                if ($name -eq "Arquivo:linha" -or $name -eq "Ref" -or $name -eq "Arquivo") { $refCol = $i }
                if ($name -eq "Verificado") { $verifiedCol = $i }
            }
            continue
        }
        if ($line -notmatch '^\|' -or $line -match '^\|[\s-]+\|' -or $verifiedCol -lt 0) { continue }
        if ($cols.Count -le [Math]::Max($verifiedCol, [Math]::Max($claimCol, $refCol))) { continue }
        $claim = $cols[$claimCol].Trim()
        $ref = $cols[$refCol].Trim()
        $verified = $cols[$verifiedCol].Trim().ToLowerInvariant()
        if ($claim -and $claim -notmatch '^(Afirmação|Afirmacao|Arquivo)$' -and (-not $ref -or $verified -notmatch '(sim|yes|true|verificado|pass)')) {
            Write-Error "Source-map evidence must include ref and verified status: $line"
            exit 1
        }
    }
}

$confidence = Join-Path $evidenceDir "confidence-score-template.md"
$historyPath = Join-Path $memoryDir "validation-history.md"
if (-not (Test-Path $historyPath)) { $historyPath = $null }
$userValLines = New-Object System.Collections.Generic.List[string]
if ($historyPath) {
    foreach ($hl in Get-Content $historyPath) {
        if ($hl -match '^\|' -and $hl -notmatch '^\|[\s-]+\|' -and
            $hl.ToLowerInvariant() -match 'user-validation' -and
            $hl.ToLowerInvariant() -match '\|\s*pass\s*\|') {
            $userValLines.Add($hl)
        }
    }
}

function Test-UserValidationRef {
    param([string]$Ref)
    if ([string]::IsNullOrWhiteSpace($Ref)) { return $false }
    foreach ($ul in $userValLines) {
        if ($ul.Contains($Ref)) { return $true }
    }
    return $false
}

if ((Test-Path $confidence) -and (Test-PopulatedTableRow -Path $confidence)) {
    $claimCol = -1
    $scoreCol = -1
    $baseCol = -1
    $vrefCol = -1
    foreach ($line in Get-Content $confidence) {
        $cols = $line.Split('|')
        if ($line -match '^\|' -and $line.ToLowerInvariant() -match 'afirma' -and $line.ToLowerInvariant() -match 'score') {
            for ($i = 0; $i -lt $cols.Count; $i++) {
                $name = $cols[$i].Trim().ToLowerInvariant()
                if ($name.StartsWith('afirma')) { $claimCol = $i }
                if ($name.StartsWith('score')) { $scoreCol = $i }
                if ($name.StartsWith('base')) { $baseCol = $i }
                if ($name -match 'validation ref') { $vrefCol = $i }
            }
            continue
        }
        if ($line -notmatch '^\|' -or $line -match '^\|[\s-]+\|' -or $claimCol -lt 0 -or $scoreCol -lt 0 -or $baseCol -lt 0) { continue }
        if ($cols.Count -le [Math]::Max($claimCol, [Math]::Max($scoreCol, $baseCol))) { continue }
        $claim = $cols[$claimCol].Trim()
        $scoreText = $cols[$scoreCol].Trim()
        $base = $cols[$baseCol].Trim()
        $vref = if ($vrefCol -ge 0 -and $cols.Count -gt $vrefCol) { $cols[$vrefCol].Trim() } else { '' }
        if (-not $claim -or $claim.ToLowerInvariant() -match '^afirma') { continue }
        $score = 0.0
        if (-not [double]::TryParse($scoreText, [ref]$score) -or $score -lt 0 -or $score -gt 1 -or -not $base) {
            Write-Error "Confidence evidence must include score 0-1 and base evidence: $line"
            exit 1
        }
        if ($score -lt 0.7) {
            if ($vrefCol -lt 0) {
                Write-Error "Confidence score below 0.7 requires Validation ref column in confidence table"
                exit 1
            }
            if ([string]::IsNullOrWhiteSpace($vref)) {
                Write-Error "Confidence score below 0.7 requires Validation ref for claim: $claim"
                exit 1
            }
            if (-not (Test-UserValidationRef -Ref $vref)) {
                Write-Error "Validation ref '$vref' does not match user-validation | pass for claim: $claim"
                exit 1
            }
        }
    }
}

$unresolved = Join-Path $memoryDir "unresolved-questions.md"
if ((Test-Path $unresolved) -and (Select-String -Path $unresolved -Pattern '\|[^|]+\|[^|]+\|[^|]+\|[^|]*open' -Quiet)) {
    $blockerFiles = @(Get-ChildItem $evidenceDir -Filter "blocker-declaration*.md" -File -ErrorAction SilentlyContinue)
    if ($blockerFiles.Count -eq 0) {
        Write-Warning "Open unresolved questions found without blocker declaration evidence"
    }
}

Write-Host "OK: evidence trail has objective minimum content"
exit 0
