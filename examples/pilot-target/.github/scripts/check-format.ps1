#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

Push-Location $ProjectRoot
try {
    if (Get-Command dotnet -ErrorAction SilentlyContinue) {
        dotnet format --verify-no-changes
        exit $LASTEXITCODE
    }
    Write-Host "SKIP: dotnet format not available"
    exit 0
} finally {
    Pop-Location
}
