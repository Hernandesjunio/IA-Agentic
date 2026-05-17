#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

function Fail([string]$message) {
    Write-Error $message
    exit 1
}

function Require-File([string]$path) {
    if (-not (Test-Path $path)) { Fail "missing $path" }
}

function Get-SectionContent([string[]]$lines, [string]$header) {
    $inSection = $false
    $buffer = New-Object System.Collections.Generic.List[string]
    foreach ($line in $lines) {
        if ($line -match ("^##\s+" + [regex]::Escape($header) + "\s*$")) {
            $inSection = $true
            $buffer.Clear()
            continue
        }
        if ($inSection -and $line -match '^##\s+') { break }
        if ($inSection) { $buffer.Add($line) }
    }
    return $buffer
}

function Require-SectionFilled([string]$filePath, [string]$header) {
    $lines = Get-Content $filePath
    $contentLines = Get-SectionContent -lines $lines -header $header
    if ($contentLines.Count -eq 0) { Fail "BMAD incompleto: seção '$header' vazia em $filePath" }
    $hasNonEmpty = $false
    foreach ($l in $contentLines) {
        if ($l.Trim().Length -gt 0) { $hasNonEmpty = $true; break }
    }
    if (-not $hasNonEmpty) { Fail "BMAD incompleto: seção '$header' vazia em $filePath" }
}

function Require-DecisionRow([string]$filePath) {
    $lines = Get-Content $filePath
    foreach ($line in $lines) {
        if ($line -match '^\|\s*Data\s*\|') { continue }
        if ($line -match '^\|\s*-{2,}\s*\|') { continue }
        if ($line -match '^\|.*[^\|\s].*\|') { return }
    }
    Fail "BMAD incompleto: decision log sem decisões preenchidas em $filePath"
}

function Require-ExecutionPlanMinimum([string]$filePath) {
    Require-SectionFilled -filePath $filePath -header "Escopo técnico"

    $raw = Get-Content $filePath -Raw
    if ($raw -notmatch '(?m)^\|\s*Nota\s*\|\s*[^\s\|]') { Fail "BMAD incompleto: 'Nota' vazia em $filePath" }
    if ($raw -notmatch '(?m)^\|\s*Técnica\s*\|\s*[^\s\|]') { Fail "BMAD incompleto: 'Técnica' vazia em $filePath" }

    $lines = Get-Content $filePath
    foreach ($line in $lines) {
        if ($line -match '^\|\s*ID\s*\|') { continue }
        if ($line -match '^\|\s*-{2,}\s*\|') { continue }
        if ($line -match '^\|\s*[^\|\s][^|]*\|') { return }
    }
    Fail "BMAD incompleto: nenhuma tarefa atômica preenchida em $filePath"
}

$bmadDir = Join-Path $ProjectRoot ".github\bmad"

$requiredFiles = @(
    "business-brief-template.md",
    "model-analysis-template.md",
    "architecture-plan-template.md",
    "decision-log-template.md",
    "execution-plan-template.md"
)

foreach ($f in $requiredFiles) {
    Require-File (Join-Path $bmadDir $f)
}

$bb = Join-Path $bmadDir "business-brief-template.md"
Require-SectionFilled $bb "Problema"
Require-SectionFilled $bb "Objetivo de negócio"
Require-SectionFilled $bb "Stakeholders"
Require-SectionFilled $bb "Critérios de aceite"
Require-SectionFilled $bb "Fora de escopo"
Require-SectionFilled $bb "Riscos de negócio"

$ma = Join-Path $bmadDir "model-analysis-template.md"
Require-SectionFilled $ma "Entidades"
Require-SectionFilled $ma "Relacionamentos"
Require-SectionFilled $ma "Regras de domínio"
Require-SectionFilled $ma "Eventos"
Require-SectionFilled $ma "Questões em aberto"

$ap = Join-Path $bmadDir "architecture-plan-template.md"
Require-SectionFilled $ap "Contexto"
Require-SectionFilled $ap "Componentes"
Require-SectionFilled $ap "Camadas e boundaries"
Require-SectionFilled $ap "Integrações"
Require-SectionFilled $ap "Segurança"
Require-SectionFilled $ap "Resiliência"
Require-SectionFilled $ap "ADRs propostos"
Require-SectionFilled $ap "Riscos arquiteturais"

Require-DecisionRow (Join-Path $bmadDir "decision-log-template.md")
Require-ExecutionPlanMinimum (Join-Path $bmadDir "execution-plan-template.md")

Write-Host "OK: BMAD completeness passed"
exit 0
