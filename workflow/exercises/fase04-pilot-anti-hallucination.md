# Exercício Fase 4 — anti-alucinação no piloto

Complementa `fase03-pilot-walkthrough.md` após gates aprovados.

## Objetivo

Aplicar políticas 05–08 e templates de evidence/memory sem contradições.

## Artefatos no piloto (estado de referência)

| Técnica | Caminho em `examples/pilot-target/.github/` |
|---------|---------------------------------------------|
| Evidence trail | `evidence/evidence-trail-template.md` |
| Source map | `evidence/source-map-template.md` |
| Validation report | `evidence/validation-report-template.md` |
| Handoff Fase 4 | `evidence/fase04-handoff-report.md` |
| Ground truth | `memory/project-facts.md` |
| Self-consistency | `memory/validation-history.md` |
| Contradiction | `memory/contradiction-log.md` (vazio = OK) |

## Checklist

1. Preencher `project-facts.md` apenas com fatos verificáveis.
2. Registrar ações em evidence trail a cada handoff.
3. Executar negative validation (ver validation-report).
4. Self-consistency `pass` antes de handoff para developer.
5. Rodar scripts em `examples/pilot-target/`:

```bash
.github/scripts/check-stack-defined.sh
.github/scripts/check-approval-gates.sh
.github/scripts/check-memory-consistency.sh
.github/scripts/validate-solution.sh
```

## Políticas (motor)

- `workflow/workflow/05-evidence-trail-policy.md`
- `workflow/workflow/07-anti-hallucination-policy.md`
- `workflow/prompts/validate-evidence-trail.prompt.md`
