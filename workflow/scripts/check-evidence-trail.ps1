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

function Get-BlockingUnresolvedCount {
    param([string]$Path)
    if (-not (Test-Path $Path)) { return 0 }
    $statusCol = -1
    $impactoCol = -1
    $count = 0
    foreach ($line in Get-Content $Path) {
        if ($line -notmatch '^\|') { continue }
        $cols = $line.Split('|')
        $lowerLine = $line.ToLowerInvariant()
        if ($lowerLine -match 'status' -and $lowerLine -match 'impacto') {
            for ($i = 0; $i -lt $cols.Count; $i++) {
                $name = $cols[$i].Trim().ToLowerInvariant()
                if ($name -eq 'status') { $statusCol = $i }
                if ($name -eq 'impacto') { $impactoCol = $i }
            }
            continue
        }
        if ($statusCol -lt 0 -or $impactoCol -lt 0) { continue }
        if ($line -match '^\|[\s-]+\|') { continue }
        if ($cols.Count -le [Math]::Max($statusCol, $impactoCol)) { continue }
        $id = $cols[2].Trim()
        if (-not $id -or $id.ToLowerInvariant() -eq 'id') { continue }
        $st = $cols[$statusCol].Trim().ToLowerInvariant()
        $im = $cols[$impactoCol].Trim().ToLowerInvariant()
        if ($st -notmatch 'open') { continue }
        if (-not $im) { continue }
        $nb = $im -match 'não bloqueante|nao bloqueante|non-blocking|não-bloqueante|opcional|fase posterior'
        $bl = ($im -match 'bloqueante') -and -not $nb
        if ($bl) { $count++ }
    }
    return $count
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

$trailPath = Join-Path $evidenceDir "evidence-trail-template.md"
if ((Test-Path $trailPath) -and (Test-PopulatedTableRow -Path $trailPath)) {
    $tsCol = -1; $acCol = -1; $reCol = -1; $rfCol = -1
    $dataRows = 0
    $badTrail = $false
    foreach ($line in Get-Content $trailPath) {
        if ($line -notmatch '^\|') { continue }
        $cols = $line.Split('|')
        $lowerLine = $line.ToLowerInvariant()
        if ($lowerLine -match 'timestamp' -and ($lowerLine -match 'ação|acao') -and $lowerLine -match 'resultado' -and $lowerLine -match 'ref') {
            $tsCol = $acCol = $reCol = $rfCol = -1
            for ($i = 0; $i -lt $cols.Count; $i++) {
                $name = $cols[$i].Trim().ToLowerInvariant()
                if ($name -eq 'timestamp') { $tsCol = $i }
                if ($name -eq 'ação' -or $name -eq 'acao') { $acCol = $i }
                if ($name -eq 'resultado') { $reCol = $i }
                if ($name -eq 'ref') { $rfCol = $i }
            }
            continue
        }
        if ($line -match '^\|[\s-]+\|' -or $tsCol -lt 0 -or $acCol -lt 0 -or $reCol -lt 0 -or $rfCol -lt 0) { continue }
        if ($cols.Count -le [Math]::Max($tsCol, [Math]::Max($acCol, [Math]::Max($reCol, $rfCol)))) { continue }
        $t = $cols[$tsCol].Trim()
        $a = $cols[$acCol].Trim()
        $rs = $cols[$reCol].Trim()
        $rfv = $cols[$rfCol].Trim()
        if (-not $t -or $t.ToLowerInvariant() -eq 'timestamp') { continue }
        if (-not $a -or $a.ToLowerInvariant() -match '^(ação|acao)$') { continue }
        if (-not $rs -or $rs.ToLowerInvariant() -eq 'resultado') { continue }
        $dataRows++
        if (-not $rfv -or $rfv.ToLowerInvariant() -eq 'ref') {
            Write-Error "Evidence trail rows require non-empty Ref: $line"
            $badTrail = $true
            break
        }
    }
    if ($badTrail) { exit 1 }
    if ($dataRows -gt 0 -and ($tsCol -lt 0 -or $acCol -lt 0 -or $reCol -lt 0 -or $rfCol -lt 0)) {
        Write-Error "evidence-trail-template.md has data-like rows but header missing Timestamp/Ação/Resultado/Ref"
        exit 1
    }
}

$workflowState = Join-Path $ProjectRoot ".github\workflow-state.md"
$valReportPath = Join-Path $evidenceDir "validation-report-template.md"
if ((Test-Path $workflowState) -and (Select-String -Path $workflowState -Pattern '^\s*phase:\s*review\s*$' -Quiet)) {
    if (-not (Test-Path $valReportPath)) {
        Write-Error "validation-report-template.md expected when workflow-state phase is review"
        exit 1
    }
    if (-not (Test-PopulatedTableRow -Path $valReportPath)) {
        Write-Error "validation-report-template.md must contain populated script rows when phase is review"
        exit 1
    }
    $inScriptsSection = $false
    $scrCol = -1
    $exCol = -1
    foreach ($line in Get-Content $valReportPath) {
        if ($line -match '^##\s+') {
            if ($line.ToLowerInvariant() -match '^##\s+scripts') {
                $inScriptsSection = $true
            }
            else {
                $inScriptsSection = $false
            }
            $scrCol = -1
            $exCol = -1
            continue
        }
        if (-not $inScriptsSection -or $line -notmatch '^\|') { continue }
        $cols = $line.Split('|')
        $lowerLine = $line.ToLowerInvariant()
        if ($lowerLine -match 'script' -and $lowerLine -match 'exit') {
            $scrCol = -1
            $exCol = -1
            for ($i = 0; $i -lt $cols.Count; $i++) {
                $name = $cols[$i].Trim().ToLowerInvariant()
                if ($name -eq 'script') { $scrCol = $i }
                if ($name -match '^exit') { $exCol = $i }
            }
            continue
        }
        if ($line -match '^\|[\s-]+\|' -or $scrCol -lt 0 -or $exCol -lt 0) { continue }
        if ($cols.Count -le [Math]::Max($scrCol, $exCol)) { continue }
        $scell = $cols[$scrCol].Trim()
        $ec = $cols[$exCol].Trim()
        if (-not $scell -or $scell.ToLowerInvariant() -eq 'script') { continue }
        if ($ec -notmatch '^\d+$') {
            Write-Error "Validation report scripts table requires numeric Exit code when Script is filled: $line"
            exit 1
        }
    }
    $inConcl = $false
    $amb = $false
    $gpass = $false
    $gfail = $false
    foreach ($line in Get-Content $valReportPath) {
        if ($line -match '^##\s+') {
            if ($line.ToLowerInvariant() -match '^##\s+conclus') {
                $inConcl = $true
            }
            elseif ($inConcl) {
                $inConcl = $false
            }
            continue
        }
        if (-not $inConcl) { continue }
        if ($line -match '^\s*pass\s*$') { $gpass = $true }
        elseif ($line -match '^\s*fail\s*$') { $gfail = $true }
        elseif ($line -match '^\s*pass\s*\|\s*fail\s*$') { $amb = $true }
    }
    if ($amb -or (-not $gpass -and -not $gfail)) {
        Write-Error "validation-report Conclusão must be explicit pass or fail (not only the model marker pass | fail)"
        exit 1
    }
}

$unresolved = Join-Path $memoryDir "unresolved-questions.md"
$blocking = Get-BlockingUnresolvedCount -Path $unresolved
if ($blocking -gt 0) {
    $blockerFiles = @(Get-ChildItem $evidenceDir -Filter "blocker-declaration*.md" -File -ErrorAction SilentlyContinue)
    $evidenceBlocked = Get-ChildItem $evidenceDir -Filter "*.md" -File -ErrorAction SilentlyContinue |
        Where-Object { (Select-String -Path $_.FullName -Pattern 'status:\s*open|BLOCKED' -Quiet) }
    if ($blockerFiles.Count -eq 0 -and -not $evidenceBlocked) {
        Write-Warning "Open blocking unresolved questions found without blocker declaration evidence"
    }
}

Write-Host "OK: evidence trail has objective minimum content"
exit 0
