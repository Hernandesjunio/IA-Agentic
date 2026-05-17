# 04 — Memory policy

## Localização

Toda memory operacional: `/<projeto-alvo>/.github/memory/`.

Este repositório workflow contém apenas `templates/memory/*.md.template`.

## Arquivos

| Arquivo | Uso |
|---------|-----|
| `memory.md` | Resumo da sessão e fase atual |
| `decision-memory.md` | Decisões tomadas |
| `task-memory.md` | Tarefas atômicas e status |
| `project-facts.md` | Fatos verificados (ground truth) |
| `unresolved-questions.md` | Perguntas em aberto |
| `validation-history.md` | Histórico de validações e self-consistency |
| `contradiction-log.md` | Contradições detectadas |

## Regras

- Não inferir fatos sem evidence ou confirmação do usuário.
- Atualizar antes de cada handoff.
- Em contradição: registrar em `contradiction-log.md` e escalar.
