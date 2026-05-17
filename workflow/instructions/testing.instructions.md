# testing instructions

## Framework

Seguir `stack.md` (xUnit, NUnit, MSTest).

## Pirâmide

- Unit: domínio e handlers isolados (mocks).
- Integração: API/DB com Testcontainers ou DB local se na stack.
- Evitar testes flaky (sem `Thread.Sleep`).

## Nomenclatura

`MethodName_StateUnderTest_ExpectedBehavior`

## CI

- Comando padrão: `dotnet test --no-build` ou conforme script em `.github/scripts/run-tests.*`.

## Evidence

Sempre registrar exit code do test run no evidence trail.
