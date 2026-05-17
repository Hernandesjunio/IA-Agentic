$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../../../..')).Path
$ScriptsDir = Join-Path $RepoRoot 'workflow/scripts'
$FixturesDir = Join-Path $RepoRoot 'workflow/scripts/tests/fixtures'
$PilotRoot = Join-Path $RepoRoot 'examples/pilot-target'

Describe 'check-stack-defined.ps1' {    It 'S1 missing stack fails' {
        $root = Join-Path $FixturesDir 'stack-missing'
        $null = & "$ScriptsDir/check-stack-defined.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'S2 stack not defined fails' {
        $root = Join-Path $FixturesDir 'stack-not-defined'
        $null = & "$ScriptsDir/check-stack-defined.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'S3 defined passes' {
        $root = Join-Path $FixturesDir 'stack-ok'
        & "$ScriptsDir/check-stack-defined.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
}

Describe 'check-approval-gates.ps1' {
    It 'G1 missing architect fails' {
        $root = Join-Path $FixturesDir 'gates-missing-arch'
        $null = & "$ScriptsDir/check-approval-gates.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'G2 missing techlead fails' {
        $root = Join-Path $FixturesDir 'gates-missing-tech'
        $null = & "$ScriptsDir/check-approval-gates.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'G3 pending fails' {
        $root = Join-Path $FixturesDir 'gates-pending'
        $null = & "$ScriptsDir/check-approval-gates.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'G4 both approved passes' {
        $root = Join-Path $FixturesDir 'gates-ok'
        & "$ScriptsDir/check-approval-gates.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
}

Describe 'check-handoff-consistency.ps1' {
    It 'H1 workflow-state not pass fails' {
        $root = Join-Path $FixturesDir 'handoff-bad-state'
        $null = & "$ScriptsDir/check-handoff-consistency.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'H2 aligned pass succeeds' {
        $root = Join-Path $FixturesDir 'handoff-ok'
        & "$ScriptsDir/check-handoff-consistency.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
}

Describe 'check-bmad-completeness.ps1' {
    It 'B1 missing files fails' {
        $root = Join-Path $FixturesDir 'bmad-missing'
        $null = & "$ScriptsDir/check-bmad-completeness.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'B2 empty sections fail' {
        $root = Join-Path $FixturesDir 'bmad-empty'
        $null = & "$ScriptsDir/check-bmad-completeness.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'B3 ok passes' {
        $root = Join-Path $FixturesDir 'bmad-ok'
        & "$ScriptsDir/check-bmad-completeness.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
}

Describe 'check-memory-consistency.ps1' {
    It 'M1 missing history fails' {
        $root = Join-Path $FixturesDir 'memory-m1-no-history'
        $null = & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'M3 minimal passes' {
        $root = Join-Path $FixturesDir 'memory-pass-minimal'
        & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
    It 'M4 open empty Impacto exits 2' {
        $root = Join-Path $FixturesDir 'memory-m4-uq-open-empty-impact'
        $null = & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 2
    }
    It 'M5 non-blocking passes' {
        $root = Join-Path $FixturesDir 'memory-m5-uq-nonblocking'
        & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
    It 'M6 blocking fails' {
        $root = Join-Path $FixturesDir 'memory-m6-uq-blocking'
        $null = & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'M8 contradiction pendente fails' {
        $root = Join-Path $FixturesDir 'memory-m8-contradiction-pendente'
        $null = & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'M9 contradiction resolvido passes' {
        $root = Join-Path $FixturesDir 'memory-m9-contradiction-resolvido'
        & "$ScriptsDir/check-memory-consistency.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
}

Describe 'check-evidence-trail.ps1' {
    It 'E1 missing evidence dir fails' {
        $root = Join-Path $FixturesDir 'evidence-no-dir'
        $null = & "$ScriptsDir/check-evidence-trail.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'E3 minimal passes' {
        $root = Join-Path $FixturesDir 'evidence-minimal'
        & "$ScriptsDir/check-evidence-trail.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
    It 'E12 review ok passes' {
        $root = Join-Path $FixturesDir 'evidence-review-ok'
        & "$ScriptsDir/check-evidence-trail.ps1" -ProjectRoot $root
        $LASTEXITCODE | Should -Be 0
    }
    It 'E14 blocking UQ warns on stderr' {
        $root = Join-Path $FixturesDir 'evidence-e14-uq-blocking-warn'
        $out = & "$ScriptsDir/check-evidence-trail.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 0
        ($out | Out-String) | Should -Match 'WARN'
    }
}

Describe 'run-tests.ps1' {
    It 'T1 fails without dotnet override' {
        $root = Join-Path $FixturesDir 'run-tests-no-dotnet'
        $null = & "$ScriptsDir/run-tests.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
    It 'T2 succeeds with VALIDATION_TEST_COMMAND' {
        $root = Join-Path $FixturesDir 'run-tests-no-dotnet'
        try {
            $env:VALIDATION_TEST_COMMAND = 'exit 0'
            & "$ScriptsDir/run-tests.ps1" -ProjectRoot $root
            $LASTEXITCODE | Should -Be 0
        }
        finally {
            Remove-Item Env:VALIDATION_TEST_COMMAND -ErrorAction SilentlyContinue
        }
    }
}

Describe 'check-format.ps1' {
    It 'F2 succeeds with VALIDATION_FORMAT_COMMAND' {
        $root = Join-Path $FixturesDir 'run-tests-no-dotnet'
        try {
            $env:VALIDATION_FORMAT_COMMAND = 'exit 0'
            & "$ScriptsDir/check-format.ps1" -ProjectRoot $root
            $LASTEXITCODE | Should -Be 0
        }
        finally {
            Remove-Item Env:VALIDATION_FORMAT_COMMAND -ErrorAction SilentlyContinue
        }
    }
}

Describe 'validate-solution.ps1' {
    It 'V1 fails on bad stack' {
        $root = Join-Path $FixturesDir 'stack-missing'
        $null = & "$ScriptsDir/validate-solution.ps1" -ProjectRoot $root 2>&1
        $LASTEXITCODE | Should -Be 1
    }
}
