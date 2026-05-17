# validate-evidence-trail

Validar integridade do evidence trail no projeto alvo.

## Entrada

- Caminho `/.github/evidence/`

## Verificações

1. Toda decisão em `decision-memory.md` tem ref em evidence ou project-facts?
2. Comandos em `command-execution-report` têm exit code registrado?
3. Confidence &lt; 0.7 tem validação de usuário em `validation-history.md`?
4. Bloqueios têm `blocker-declaration` ou gate BLOCKED?

## Scripts

Executar no root do projeto alvo:

```bash
./.github/scripts/check-evidence-trail.sh
./.github/scripts/check-memory-consistency.sh
```

## Saída

- `validation-report-template.md` preenchido
- `pass` ou lista de gaps a corrigir antes de handoff
