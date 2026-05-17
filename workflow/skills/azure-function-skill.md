# azure-function skill

Domínio: Azure Functions (isolated/in-process per stack).

## Referências

- `instructions/azure-functions.instructions.md`
- `prompts/implement-azure-function.prompt.md`

## Checklist rápido

- [ ] Trigger/binding, contrato e retries alinhados ao `stack.md`.
- [ ] Idempotência para filas, timers e eventos.
- [ ] Configuração via options/Key Vault sem secrets no repo.
- [ ] Observabilidade com correlation id, logs estruturados e métricas.
- [ ] Evidence com `dotnet test`, execução local ou validação equivalente.
