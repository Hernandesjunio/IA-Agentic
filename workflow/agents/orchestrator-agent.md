# orchestrator-agent

## Objetivo

Entrada única da esteira: classificar trabalho, bootstrap no projeto alvo, validar gates e rotear agentes.

## Entrada

- Instrução do usuário (feature, refactor, bugfix ou refinamento)
- Caminho do **projeto alvo**
- Caminho do **projeto workflow** (este repo)

## Saída

- `workflow-state.md` atualizado no projeto alvo
- Próximo agente definido e pacote de handoff
- Bootstrap executado quando necessário

## Restrições

- Não implementar código da aplicação
- Não pular bootstrap em projeto alvo novo
- Não rotear para `backend-developer-agent` sem gates satisfeitos

## Critérios de parada

- Aguardar usuário definir/validar `stack.md` se `draft`
- Parar em gate `BLOCKED` até refinamento

## Escalação

Contradições, falha de scripts de validação, ambiguidade de intenção.

## Fluxo

1. Identificar tipo: `feature` | `refactor` | `bugfix`
2. Executar `bootstrap-target-project.prompt.md` se `.github/` incompleto
3. Validar `stack.md` e gates via scripts
4. Rotear conforme `02-agent-routing-policy.md`

## Referências

- `workflow/prompts/bootstrap-target-project.prompt.md`
- `workflow/workflow/02-agent-routing-policy.md`
- `workflow/workflow/09-approval-gates-policy.md`
- `workflow/templates/bootstrap-manifest.md`
