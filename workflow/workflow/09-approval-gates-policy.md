# 09 — Approval gates policy

## Stack gate

Arquivo: `/<alvo>/.github/stack.md`

- `status: draft` — apenas orchestrator, bootstrap e preenchimento de stack.
- `status: defined` — campos obrigatórios preenchidos (ver template).

**Nenhum** outro agente avança implementação sem `defined`.

## Architect gate

Arquivo: `/<alvo>/.github/gates/architect-approval.md`

| Status | Efeito |
|--------|--------|
| `APPROVED` | Permite tech lead e planejamento de implementação |
| `BLOCKED` | Volta ao refinamento; listar bloqueios |

### Bloqueios não tolerados (exemplos)

- Requisito de segurança indefinido ou violado
- Requisito funcional sem critério de aceite testável
- Fragilidade arquitetural crítica sem mitigação
- Dependência externa não validada
- Incompatibilidade com `stack.md`
- Complexidade `7-10` sem alternativas, ADR, spike ou decisão arquitetural suficiente

## Tech lead gate

Arquivo: `/<alvo>/.github/gates/techlead-approval.md`

Mesma semântica `APPROVED` | `BLOCKED`.

### Bloqueios não tolerados (exemplos)

- Plano de execução incompatível com stack
- Débito técnico crítico ignorado
- Testabilidade ou observabilidade ausentes no plano
- Tarefas atômicas não decompostas para escopo da entrega
- Dúvida bloqueante em `unresolved-questions.md` sem ação de desbloqueio
- Complexidade `4+` sem nota, técnica, confidence, evidence e validação compatíveis

## Desenvolvimento

`backend-developer-agent` só com:

1. `stack.md` → `defined`
2. `architect-approval.md` → `APPROVED`
3. `techlead-approval.md` → `APPROVED`
4. último `self-consistency` → `pass`
5. nenhum blocker crítico `open`

## Scripts

- `check-stack-defined.ps1` / `.sh`
- `check-approval-gates.ps1`
