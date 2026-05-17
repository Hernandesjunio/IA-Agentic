#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

Push-Location $ProjectRoot
try {
    if ($env:VALIDATION_BUILD_COMMAND) {
        & powershell -NoProfile -Command $env:VALIDATION_BUILD_COMMAND
        exit $LASTEXITCODE
    }

    $stackFile = Join-Path ".github" "stack.md"
    $requiresDotnet = $false
    if (Test-Path $stackFile) {
        $requiresDotnet = (Get-Content $stackFile -Raw) -match 'dotnet|\.NET|C#|ASP\.NET'
    }

    if (Get-Command dotnet -ErrorAction SilentlyContinue) {
        $solutions = @(
            Get-ChildItem -Path . -Filter "*.sln" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path . -Filter "*.slnx" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path "src" -Filter "*.sln" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path "src" -Filter "*.slnx" -File -ErrorAction SilentlyContinue
        )
        if ($solutions.Count -eq 0) {
            Write-Error "dotnet found, but no solution was found for build validation"
            exit 1
        }
        dotnet build $solutions[0].FullName
        exit $LASTEXITCODE
    }

    if ($env:ALLOW_VALIDATION_SKIP -eq "true") {
        Write-Warning "build toolchain unavailable; skip explicitly allowed by ALLOW_VALIDATION_SKIP=true"
        exit 0
    }

    if ($requiresDotnet) {
        Write-Error "dotnet CLI not found for .NET stack"
    } else {
        Write-Error "configure VALIDATION_BUILD_COMMAND for this stack or set ALLOW_VALIDATION_SKIP=true with evidence"
    }
    exit 1
} finally {
    Pop-Location
}
