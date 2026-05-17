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
