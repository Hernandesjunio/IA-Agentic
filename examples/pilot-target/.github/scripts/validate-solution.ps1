#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
& "$scriptDir\check-stack-defined.ps1" -ProjectRoot $ProjectRoot
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& "$scriptDir\check-approval-gates.ps1" -ProjectRoot $ProjectRoot
exit $LASTEXITCODE
