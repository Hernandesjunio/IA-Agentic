#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$stackPath = Join-Path $ProjectRoot ".github\stack.md"
if (-not (Test-Path $stackPath)) {
    Write-Error "Missing .github/stack.md"
    exit 1
}

$content = Get-Content $stackPath -Raw
if ($content -match '(?m)^status:\s*defined\s*$') {
    Write-Host "OK: stack status is defined"
    exit 0
}

Write-Error "stack.md status is not 'defined'"
exit 1
