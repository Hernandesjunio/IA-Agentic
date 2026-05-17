#Requires -Version 5.1
param(
    [string]$ProjectRoot = (Get-Location).Path
)

Push-Location $ProjectRoot
try {
    if ($env:VALIDATION_TEST_COMMAND) {
        & powershell -NoProfile -Command $env:VALIDATION_TEST_COMMAND
        exit $LASTEXITCODE
    }

    $stackFile = Join-Path ".github" "stack.md"
    $requiresDotnet = $false
    if (Test-Path $stackFile) {
        $requiresDotnet = (Get-Content $stackFile -Raw) -match 'dotnet|\.NET|C#|xUnit|NUnit|MSTest|ASP\.NET'
    }

    if (Get-Command dotnet -ErrorAction SilentlyContinue) {
        $solutions = @(
            Get-ChildItem -Path . -Filter "*.sln" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path . -Filter "*.slnx" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path "src" -Filter "*.sln" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path "src" -Filter "*.slnx" -File -ErrorAction SilentlyContinue
            Get-ChildItem -Path "tests" -Filter "*.csproj" -Recurse -File -ErrorAction SilentlyContinue
        )
        if ($solutions.Count -eq 0) {
            Write-Error "dotnet found, but no solution or test project was found"
            exit 1
        }
        dotnet test $solutions[0].FullName
        exit $LASTEXITCODE
    }

    if ($env:ALLOW_VALIDATION_SKIP -eq "true") {
        Write-Warning "test toolchain unavailable; skip explicitly allowed by ALLOW_VALIDATION_SKIP=true"
        exit 0
    }

    if ($requiresDotnet) {
        Write-Error "dotnet CLI not found for .NET stack"
    } else {
        Write-Error "configure VALIDATION_TEST_COMMAND for this stack or set ALLOW_VALIDATION_SKIP=true with evidence"
    }
    exit 1
} finally {
    Pop-Location
}
