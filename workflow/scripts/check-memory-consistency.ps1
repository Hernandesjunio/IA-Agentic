#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$history = Join-Path $ProjectRoot ".github\memory\validation-history.md"
if (-not (Test-Path $history)) {
    Write-Error "Missing validation-history.md"
    exit 1
}

$content = Get-Content $history -Raw
if ($content -match 'consistency-check:\s*pass') {
    Write-Host "OK: last consistency-check is pass"
    exit 0
}

Write-Error "No passing consistency-check found in validation-history.md"
exit 1
