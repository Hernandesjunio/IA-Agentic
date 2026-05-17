# Fase 4 — Anti-alucinação — aplicada no piloto

## Políticas e templates (motor)

| Técnica | Onde |
|---------|------|
| Evidence trail | `05-evidence-trail-policy.md`, `templates/evidence/` |
| Negative validation | `06-validation-policy.md`, prompts review/decompose |
| User as validation | `06-validation-policy.md`, stack/gates |
| Blocker declaration | `08-blocker-and-escalation-policy.md`, `blocker-declaration-template.md` |
| Confidence score | `confidence-score-template.md` |
| Contradiction | `contradiction-log.md.template`, `07-anti-hallucination-policy.md` |
| Ground truth | `project-facts.md.template` |
| Self-consistency | `03-handoff-protocol.md`, `self-consistency-check.prompt.md` |

Prompts: `validate-evidence-trail.prompt.md`, `update-memory.prompt.md`

## Aplicação no piloto

| Artefato | Caminho |
|----------|---------|
| Relatório handoff | `examples/pilot-target/.github/evidence/fase04-handoff-report.md` |
| Exercício | `workflow/exercises/fase04-pilot-anti-hallucination.md` |
| Validação scripts | `examples/pilot-target/.github/evidence/validation-report-template.md` |

## Próximo

Fase 5–7 — memory/handoff/scripts validados no piloto; Fase 8+ ou implementação developer.
