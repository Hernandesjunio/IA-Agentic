# Confidence score

| Afirmação | Score 0-1 | Base (evidence) |
|-----------|-------------|-----------------|
| | | |

Regra: score < 0.7 exige validação do usuário antes de handoff.

## Regras

- Use quando a conclusão depender de inferência, ausência de evidência completa ou fonte externa.
- `Base (evidence)` deve apontar para source-map, comando, gate, ADR, BMAD ou validação do usuário.
- `Confidence: Low` sem blocker, pergunta aberta ou spike planejado não é permitido.
