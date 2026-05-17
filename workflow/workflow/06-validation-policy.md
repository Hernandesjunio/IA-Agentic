# 06 — Validation policy

## Camadas

1. **Scripts** — `/.github/scripts/` no projeto alvo
2. **Negative validation** — para cada afirmação crítica, tentar provar o contrário; se não for possível invalidar, documentar em evidence; se invalidar, corrigir memory ou declarar blocker
3. **User as validation** — usuário confirma stack e aprovações críticas
4. **Self-consistency** — antes de handoff

## Scripts padrão

- `check-stack-defined`
- `check-approval-gates`
- `check-bmad-completeness`
- `check-memory-consistency`
- `check-handoff-consistency`
- `check-evidence-trail`
- `build-solution`, `validate-solution`, `run-tests`, `check-format`

Falha de script = bloqueio até correção ou escalação documentada.

## Escopo automatizado dos scripts

- `check-stack-defined`: confirma `stack.md` existente e com `status: defined`.
- `check-approval-gates`: confirma gates de architect e techlead como `APPROVED` com `approved_by: human` e metadados (`updated_at`, `updated_by`).
- `check-bmad-completeness`: heurística de preenchimento mínimo dos 5 documentos BMAD no alvo.
- `check-memory-consistency`: confirma último `self-consistency | pass` e ausência de blockers críticos abertos.
- `check-handoff-consistency`: `check-memory-consistency` + `workflow-state.md` com `last_self_consistency_result: pass`.
- `build-solution`: compila solução .NET quando aplicável (antes de testes/format na cadeia `validate-solution`).
- `check-evidence-trail`: confirma evidence preenchida, comandos com exit code, source-map verificável e confidence com base registrada.
- `run-tests`: executa testes da stack configurada; ausência de toolchain obrigatória falha salvo skip explícito com evidence.
- `check-format`: executa verificação de formatação da stack configurada; ausência de toolchain obrigatória falha salvo skip explícito com evidence.
- `validate-solution`: orquestra `check-stack-defined` → `check-approval-gates` → `check-memory-consistency` → `check-evidence-trail` → `build-solution` → `run-tests` → `check-format` (não substitui revisão humana nem agentica de arquitetura/segurança).

Validações semânticas continuam obrigatórias por agente: suficiência de requisitos, aderência de arquitetura, qualidade dos testes, riscos de segurança e coerência de evidence.

## Validação entre etapas

- Antes de cada handoff, `check-memory-consistency` deve confirmar que o último `self-consistency` em `validation-history.md` é `pass`.
- A mesma validação deve falhar quando houver blocker crítico `open` em `unresolved-questions.md`.
- Requisito mal refinado sem critério de aceite testável deve ser tratado como blocker, não como premissa implícita.

### Cadência de self-consistency na implementação

- A **entrada** em `backend-developer-agent` exige, entre outras condições, último `self-consistency | pass` (ver `09-approval-gates-policy.md`).
- Em implementação **longa ou em vários marcos** com handoff entre agentes ou entre fases de trabalho, repetir `03-handoff-protocol.md` **antes de cada handoff**: memory atualizada → evidence quando aplicável → novo self-consistency → `workflow-state.md`, de forma que o último registo em `validation-history.md` do tipo `self-consistency` seja `pass` quando o próximo agente assumir.
