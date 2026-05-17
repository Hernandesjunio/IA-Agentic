$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$mod = Get-Module -ListAvailable -Name Pester | Sort-Object Version -Descending | Select-Object -First 1
if (-not $mod -or $mod.Version -lt [version]'5.0') {
    Write-Host 'SKIP: install Pester 5+ (Install-Module Pester -Scope CurrentUser -Force)'
    exit 0
}
Import-Module Pester -MinimumVersion 5.0
$result = Invoke-Pester -Path (Join-Path $here 'WorkflowScripts.Tests.ps1') -PassThru
if ($result.FailedCount -gt 0) { exit 1 }
exit 0
