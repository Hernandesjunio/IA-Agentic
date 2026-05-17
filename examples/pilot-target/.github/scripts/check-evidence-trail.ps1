#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$evidenceDir = Join-Path $ProjectRoot ".github\evidence"
if (-not (Test-Path $evidenceDir)) {
    Write-Error "Missing .github/evidence/"
    exit 1
}

$files = Get-ChildItem $evidenceDir -Filter "*.md" -ErrorAction SilentlyContinue
if ($files.Count -eq 0) {
    Write-Warning "No evidence markdown files found (non-blocking warning)"
}
Write-Host "OK: evidence directory exists"
exit 0
