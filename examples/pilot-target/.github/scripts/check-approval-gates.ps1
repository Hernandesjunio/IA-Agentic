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

    if ($content -notmatch '(?m)^status:\s*APPROVED\s*$') {
        Write-Error "Gate $fileName is not APPROVED"
        return $false
    }

    # Endurecimento: APPROVED precisa ser explícito como aprovação humana.
    if ($content -notmatch '(?m)^approved_by:\s*human\s*$') {
        Write-Error "Gate $fileName: approved_by inválido/ausente (esperado: 'approved_by: human')"
        return $false
    }

    if ($content -notmatch '(?m)^updated_at:\s*\S.+$') {
        Write-Error "Gate $fileName: updated_at inválido/ausente (preencha quando status=APPROVED)"
        return $false
    }

    if ($content -notmatch '(?m)^updated_by:\s*\S.+$') {
        Write-Error "Gate $fileName: updated_by inválido/ausente (preencha quando status=APPROVED)"
        return $false
    }

    return $true
}

$architect = Test-GateApproved "architect-approval.md"
$techlead = Test-GateApproved "techlead-approval.md"

if ($architect -and $techlead) {
    Write-Host "OK: architect and techlead gates APPROVED"
    exit 0
}
exit 1
