---
name: security
description: 'Revisar segurança, secrets, dependências e conformidade antes de handoff ou deploy.'
---

# security skill

Revisão de segurança e conformidade.

## Quando usar

Revisão de PR, threat modeling leve, ou tarefas com auth/dados sensíveis em `task-memory.md`.

## Entradas

- Código alterado, `stack.md`, CI/CD, `instructions/security.instructions.md`.

## Saídas

- Findings priorizados; blockers e evidence em `evidence/` quando crítico.

## Referências

- `instructions/security.instructions.md`
- `agents/security-agent.md`
- Bloqueios → `blocker-declaration-template.md`

## Checklist

- [ ] AuthN/AuthZ, ownership de recurso e dados sensíveis revisados.
- [ ] Secrets fora do repo e configurações obrigatórias validadas.
- [ ] Dependências vulneráveis avaliadas.
- [ ] CodeQL/SAST condicional registrado quando stack/CI exigir.
- [ ] Findings críticos viram `BLOCKED` com evidence.

## Evidence esperada

- Referências a scans, ADR ou validação manual registrada para achados altos.

## Critério de parada

- Achado crítico sem mitigação documentada → declarar `BLOCKED` e não aprovar gate.
