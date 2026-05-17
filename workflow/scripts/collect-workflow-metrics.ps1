# Coleta métricas Fase 11 (experimentos A–E) do projeto alvo.
param([string]$Root = ".")

$github = Join-Path $Root ".github"
$metricsDir = Join-Path $github "metrics"
$report = Join-Path $metricsDir "workflow-metrics-report.md"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$bash = Get-Command bash -ErrorAction SilentlyContinue
if ($bash) {
    & bash (Join-Path $scriptDir "collect-workflow-metrics.sh") $Root
    exit $LASTEXITCODE
}

New-Item -ItemType Directory -Force -Path $metricsDir | Out-Null
Write-Warning "bash not found; run collect-workflow-metrics.sh on Git Bash/WSL"
exit 1
