# 06 — Validation policy

## Camadas

1. **Scripts** — `/.github/scripts/` no projeto alvo
2. **Negative validation** — para cada afirmação crítica, tentar provar o contrário; se não for possível invalidar, documentar em evidence; se invalidar, corrigir memory ou declarar blocker
3. **User as validation** — usuário confirma stack e aprovações críticas
4. **Self-consistency** — antes de handoff

## Scripts padrão

- `check-stack-defined`
- `check-approval-gates`
- `check-memory-consistency`
- `check-evidence-trail`
- `validate-solution`, `run-tests`, `check-format`

Falha de script = bloqueio até correção ou escalação documentada.

## Validação entre etapas

- Antes de cada handoff, `check-memory-consistency` deve confirmar que o último `self-consistency` em `validation-history.md` é `pass`.
- A mesma validação deve falhar quando houver blocker crítico `open` em `unresolved-questions.md`.
- Requisito mal refinado sem critério de aceite testável deve ser tratado como blocker, não como premissa implícita.
