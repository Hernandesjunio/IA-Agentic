# Confidence score

| Afirmação | Score 0-1 | Base (evidence) | Validation ref |
|-----------|-----------|-----------------|----------------|
| | | | |

Regra: score < 0.7 exige `user-validation | pass` em `memory/validation-history.md`; preencha **Validation ref** com o timestamp (ou substring única) da linha correspondente.

## Regras

- Use quando a conclusão depender de inferência, ausência de evidência completa ou fonte externa.
- `Base (evidence)` deve apontar para source-map, comando, gate, ADR, BMAD ou validação do usuário.
- `Validation ref` deve identificar inequivocamente a entrada `user-validation` que aceita o risco para scores baixos.
- `Confidence: Low` sem blocker, pergunta aberta ou spike planejado não é permitido.
