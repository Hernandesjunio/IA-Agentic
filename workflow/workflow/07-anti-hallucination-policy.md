# 07 — Anti-hallucination policy

## Técnicas

- Evidence trail para afirmações factuais
- Ground truth em `project-facts.md` (somente fatos verificados)
- Confidence scoring em inferências
- Blocker declaration explícita
- Contradiction escalation → `contradiction-log.md`
- Não prosseguir sem stack e gates documentados

## Proibições

- Inventar APIs, schemas ou dependências não presentes no repo alvo
- Marcar gate como `APPROVED` sem critérios do template satisfeitos
- Handoff com self-consistency `fail`
