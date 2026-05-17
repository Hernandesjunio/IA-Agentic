# security skill

Revisão de segurança e conformidade.

## Referências

- `instructions/security.instructions.md`
- `agents/security-agent.md`
- Bloqueios → `blocker-declaration-template.md`

## Checklist rápido

- [ ] AuthN/AuthZ, ownership de recurso e dados sensíveis revisados.
- [ ] Secrets fora do repo e configurações obrigatórias validadas.
- [ ] Dependências vulneráveis avaliadas.
- [ ] CodeQL/SAST condicional registrado quando stack/CI exigir.
- [ ] Findings críticos viram `BLOCKED` com evidence.
