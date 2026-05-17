# Evidence trail

Registro append-only de evidências operacionais. Cada linha deve apontar para um artefato verificável ou comando registrado.

| Timestamp | Ação | Agente | Resultado | Ref |
|-----------|------|--------|-----------|-----|
| | | | pass/fail/BLOCKED | |

## Campos obrigatórios

- `Timestamp`: data/hora ISO-8601 quando a evidência foi gerada.
- `Ação`: atividade validada, como gate, build, teste, revisão, source-map ou handoff.
- `Agente`: agente responsável pela evidência.
- `Resultado`: `pass`, `fail`, `BLOCKED` ou resumo verificável.
- `Ref`: caminho para comando, relatório, gate, memory, BMAD, ADR ou fonte consultada.
