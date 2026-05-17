# decompose-atomic-tasks

Decompor escopo em tarefas atômicas no **projeto alvo**.

## Pré-condições

- `gates/techlead-approval.md` → `APPROVED` ou em preparação pelo techlead-agent
- `bmad/execution-plan-template.md` disponível

## Entrada

- Escopo da entrega (execution plan ou brief)
- Restrições de `stack.md`

## Regras

- Cada tarefa: verbo + artefato + critério de pronto testável
- Tamanho: completável em uma sessão de agente
- IDs: `TASK-001`, `TASK-002`, …

## Saída

Atualizar `memory/task-memory.md`:

| ID | Tarefa | Status | Agente | Evidence |
|----|--------|--------|--------|----------|

## Negative validation

Para cada tarefa, declarar o que **não** faz parte do escopo (evita expansão silenciosa).
