# worker skill

Domínio: Workers e Console Apps .NET.

## Referências

- `instructions/workers.instructions.md`
- `prompts/implement-worker.prompt.md`

## Checklist rápido

- [ ] `CancellationToken` respeitado e graceful shutdown validado.
- [ ] Retry/backoff, timeout e DLQ/poison path quando houver mensageria.
- [ ] Health checks e readiness quando exigidos pela plataforma.
- [ ] Configuração validada no startup.
- [ ] Evidence com execução/testes e logs relevantes.
