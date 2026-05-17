# Testes dos scripts `workflow/scripts`

Contratos **BATS** (Bash) e **Pester** (PowerShell) com fixtures em `fixtures/`, alinhados a [`docs/05-workflow-scripts-testing-improvements.md`](../../docs/05-workflow-scripts-testing-improvements.md).

## Pré-requisitos

| Ferramenta | Uso |
|------------|-----|
| **Node.js** + `npx` | `run-workflow-tests.sh` usa `npx -p bats@1.10.0 bats …` se `bats` não estiver no PATH |
| **bats-core** (opcional) | Instalação global: ver [bats-core](https://github.com/bats-core/bats-core) |
| **Pester 5+** (opcional) | `Install-Module Pester -Scope CurrentUser -Force` no Windows / PowerShell |

## Execução

Na raiz desta pasta (`workflow/scripts/tests`):

```bash
chmod +x run-workflow-tests.sh   # se necessário
./run-workflow-tests.sh bats
./run-workflow-tests.sh pester
./run-workflow-tests.sh all
```

- **Pester:** se o módulo não existir, `pester/run.ps1` termina com código 0 e mensagem `SKIP` (não falha o pipeline).
- **Integração total:** definir `WORKFLOW_FULL_VALIDATION=1` para o teste BATS que corre `validate-solution.sh` contra `examples/pilot-target` (exige `dotnet`, solution e piloto consistente).

## Estrutura

| Caminho | Função |
|---------|--------|
| `bats/*.bats` | Casos Bash invocando `*.sh` |
| `pester/WorkflowScripts.Tests.ps1` | Casos PowerShell invocando `*.ps1` |
| `pester/run.ps1` | Importa Pester 5+ e executa os testes |
| `fixtures/*` | Árvores sintéticas `.github/` por cenário |
