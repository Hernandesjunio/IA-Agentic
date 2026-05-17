# 07 — Anti-hallucination policy

## Técnicas

- Evidence trail para afirmações factuais
- Ground truth em `project-facts.md` (somente fatos verificados)
- Confidence scoring em inferências
- Blocker declaration explícita
- Contradiction escalation → `contradiction-log.md`
- Não prosseguir sem stack e gates documentados
- Fail-closed para validações ambíguas: ausência de evidence suficiente vira `BLOCKED`, não aprovação tácita
- Audit trail append-only: memory/evidence/validation-history não devem apagar histórico

## Proibições

- Inventar APIs, schemas ou dependências não presentes no repo alvo
- Marcar gate como `APPROVED` sem critérios do template satisfeitos
- Handoff com self-consistency `fail`
- Executar operações destrutivas, publicar artefatos ou alterar permissões sem solicitação explícita/evidence
- Usar ferramenta fora da allowlist do agente quando a política do alvo definir restrição
