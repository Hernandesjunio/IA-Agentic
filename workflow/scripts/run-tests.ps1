#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

Push-Location $ProjectRoot
try {
    if (Test-Path "dotnet") {
        dotnet test
        exit $LASTEXITCODE
    }
    Write-Warning "dotnet CLI not found; configure test command for your stack"
    exit 0
} finally {
    Pop-Location
}
