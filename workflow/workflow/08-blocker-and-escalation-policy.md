# 08 — Blocker and escalation policy

## Blocker

Declarar em `unresolved-questions.md` ou no gate `BLOCKED` com:

- ID do bloqueio
- Agente que bloqueou
- Motivo (segurança, fragilidade, ambiguidade, falta de evidence)
- Impacto (`bloqueante` ou `não bloqueante`)
- Ação necessária para desbloquear
- Evidence ou fonte que mostrou o bloqueio

Requisitos mal refinados são **bloqueantes** quando impedem:

- critério de aceite testável
- decisão arquitetural ou de stack
- modelagem de dados
- regra de segurança/autorização
- contrato de integração externa
- definição de testes ou Definition of Done

## Escalação

Escalar ao usuário quando:

- Self-consistency falha após 2 tentativas
- Contradição entre memory e evidence
- Gate `BLOCKED` sem caminho de refinamento claro
- Requisito crítico permanece ambíguo após tentativa de refinamento
- Complexidade `9-10` sem spike, ADR ou validação arquitetural suficiente

## Retorno ao refinamento

`BLOCKED` em architect ou techlead → PO ou usuário redefine requisitos; não avançar para developer.

## Regra de avanço

Nenhum agente deve avançar para a próxima etapa se houver blocker `open` com impacto `bloqueante`.
