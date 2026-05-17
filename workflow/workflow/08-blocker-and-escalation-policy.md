# 08 — Blocker and escalation policy

## Blocker

Declarar em `unresolved-questions.md` ou no gate `BLOCKED` com:

- ID do bloqueio
- Agente que bloqueou
- Motivo (segurança, fragilidade, ambiguidade, falta de evidence)
- Ação necessária para desbloquear

## Escalação

Escalar ao usuário quando:

- Self-consistency falha após 2 tentativas
- Contradição entre memory e evidence
- Gate `BLOCKED` sem caminho de refinamento claro

## Retorno ao refinamento

`BLOCKED` em architect ou techlead → PO ou usuário redefine requisitos; não avançar para developer.
