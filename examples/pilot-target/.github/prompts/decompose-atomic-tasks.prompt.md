# decompose-atomic-tasks

Decompor escopo em tarefas atômicas no **projeto alvo**.

## Pré-condições

- `gates/techlead-approval.md` → `APPROVED` ou em preparação pelo techlead-agent
- `bmad/execution-plan-template.md` disponível

## Entrada

- Escopo da entrega (execution plan ou brief)
- Restrições de `stack.md`
- Classificação de complexidade (`complexity-classification-skill.md`)

## Regras

- Cada tarefa: verbo + artefato + critério de pronto testável
- Tamanho: completável em uma sessão de agente
- IDs: `TASK-001`, `TASK-002`, …
- Complexidade `1-3`: decompor somente o necessário para validação direta
- Complexidade `4-6`: incluir dependências, testes e negative validation por tarefa
- Complexidade `7-8`: dividir por marcos verificáveis e registrar evidence/self-consistency por marco
- Complexidade `9-10`: não decompor para implementação antes de refinamento, spike ou ADR

## Saída

Atualizar `memory/task-memory.md`:

| ID | Tarefa | Complexidade | Status | Agente | Evidence |
|----|--------|---------------|--------|--------|----------|

## Negative validation

Para cada tarefa, declarar o que **não** faz parte do escopo (evita expansão silenciosa).
