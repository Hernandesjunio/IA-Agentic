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

### Metadados obrigatórios quando `APPROVED`

Quando um gate estiver com `status: APPROVED`, o arquivo deve registrar:

- `approved_by: human` *(aprovação humana explícita; agente pode **propor**, mas não deve “auto-aprovar”)*  
- `updated_at: <ISO8601>` *(quando foi aprovado/atualizado)*  
- `updated_by: <identidade humana>` *(quem aprovou)*  
- `evidence_ref:` *(opcional; usar quando fizer sentido ligar a uma evidência, ex.: `.github/evidence/<arquivo>.md`)*  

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

### Metadados obrigatórios quando `APPROVED`

Mesma regra do Architect gate: `approved_by: human`, `updated_at`, `updated_by` e `evidence_ref` (opcional).

### Bloqueios não tolerados (exemplos)

- Plano de execução incompatível com stack
- Débito técnico crítico ignorado
- Testabilidade ou observabilidade ausentes no plano
- Tarefas atômicas não decompostas para escopo da entrega
- Dúvida bloqueante em `unresolved-questions.md` sem ação de desbloqueio
- Complexidade `4+` sem nota, técnica, confidence, evidence e validação compatíveis

## Protocolo humano de aprovação (para primeiro teste e auditoria)

O mecanismo de gate é propositalmente simples (markdown + validação por script). Para que ele tenha valor de governança:

1. O agente prepara/atualiza o conteúdo do gate, mas mantém `status: PENDING` (ou `BLOCKED` se aplicável).
2. Um **humano** revisa o checklist e as evidências relevantes no projeto alvo.
3. O humano altera o gate para `status: APPROVED` e preenche:
   - `approved_by: human`
   - `updated_at: <ISO8601>`
   - `updated_by: <seu nome ou identificador>`
   - `evidence_ref:` (opcional)
4. Só depois disso o orchestrator deve rotear para planejamento/implementação.

> Nota: este repositório não consegue impedir tecnicamente que um agente escreva `APPROVED` (isso depende do ambiente/controle de acesso). Por isso, o script de gate valida a presença dos metadados acima para reduzir “aprovação cosmética” sem rastreabilidade.

## Desenvolvimento

`backend-developer-agent` só com:

1. `stack.md` → `defined`
2. `architect-approval.md` → `APPROVED`
3. `techlead-approval.md` → `APPROVED`
4. último `self-consistency` → `pass`
5. nenhum blocker crítico `open`

## Scripts

- `check-stack-defined.ps1` / `.sh`
- `check-approval-gates.ps1` / `.sh`
