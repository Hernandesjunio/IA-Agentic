#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
& "$scriptDir\check-memory-consistency.ps1" -ProjectRoot $ProjectRoot
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$state = Join-Path $ProjectRoot ".github\workflow-state.md"
if (-not (Test-Path $state)) {
    Write-Error "Missing $state (required for handoff consistency)"
    exit 1
}

$content = Get-Content $state -Raw
if ($content -notmatch '(?m)^last_self_consistency_result:\s*pass\s*$') {
    Write-Error "workflow-state last_self_consistency_result is not pass"
    exit 1
}

Write-Host "OK: handoff consistency passed"
exit 0
