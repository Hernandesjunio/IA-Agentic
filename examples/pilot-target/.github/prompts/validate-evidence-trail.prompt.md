# validate-evidence-trail

Validar integridade do evidence trail no projeto alvo.

## Entrada

- Caminho `/.github/evidence/`

## Verificações

### Automatizadas por script

1. `/.github/evidence/` existe e possui markdown preenchido.
2. Evidence tem linhas reais, não apenas cabeçalho de template.
3. Comandos em `command-execution-report` têm comando e exit code numérico.
4. Source-map preenchido tem referência e status verificado.
5. Confidence preenchido tem score `0-1` e base de evidence.

### Agenticas/manuais

1. Toda decisão em `decision-memory.md` tem ref em evidence ou project-facts?
2. Confidence &lt; 0.7 tem validação de usuário em `validation-history.md`?
3. Bloqueios têm `blocker-declaration` ou gate `BLOCKED`?
4. A evidência é suficiente para sustentar a conclusão registrada?

## Scripts

Executar no root do projeto alvo:

```bash
./.github/scripts/check-evidence-trail.sh
./.github/scripts/check-memory-consistency.sh
```

## Saída

- `validation-report-template.md` preenchido
- `pass` ou lista de gaps a corrigir antes de handoff
