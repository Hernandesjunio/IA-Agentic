---
description: 'Testes automatizados .NET conforme stack (xUnit, NUnit, MSTest).'
applyTo: '**/*Tests/**/*.cs, **/*.csproj, **/*Test*.cs'
---

# testing instructions

## Framework

Seguir `stack.md` (xUnit, NUnit, MSTest).

## Pirâmide

- Unit: domínio e handlers isolados (mocks).
- Integração: API/DB com Testcontainers ou DB local se na stack.
- Evitar testes flaky (sem `Thread.Sleep`).
- Domain/Application: validar invariantes, casos de uso e erros de regra.
- Infrastructure: validar mapeamentos, queries e adapters com integração controlada.
- API/Functions/Worker: validar contratos, auth, ProblemDetails, idempotência e observabilidade relevante.

## Nomenclatura

`MethodName_StateUnderTest_ExpectedBehavior`

## CI

- Comando padrão: `dotnet test --no-build` ou conforme script em `.github/scripts/run-tests.*`.
- Skip de teste exige blocker, evidence ou decisão explícita no validation report.

## Evidence

Sempre registrar exit code do test run no evidence trail.
