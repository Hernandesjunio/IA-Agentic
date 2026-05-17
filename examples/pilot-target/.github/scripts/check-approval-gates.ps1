#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

function Test-GateApproved($fileName) {
    $path = Join-Path $ProjectRoot ".github\gates\$fileName"
    if (-not (Test-Path $path)) {
        Write-Error "Missing $path"
        return $false
    }
    $content = Get-Content $path -Raw
    if ($content -match '(?m)^status:\s*APPROVED\s*$') { return $true }
    Write-Error "Gate $fileName is not APPROVED"
    return $false
}

$architect = Test-GateApproved "architect-approval.md"
$techlead = Test-GateApproved "techlead-approval.md"

if ($architect -and $techlead) {
    Write-Host "OK: architect and techlead gates APPROVED"
    exit 0
}
exit 1
