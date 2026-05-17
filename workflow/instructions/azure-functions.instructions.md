---
description: 'Azure Functions: runtime isolado ou in-process, triggers, idempotência e configuração.'
applyTo: '**/*.cs, **/host.json, **/local.settings.json, **/*.csproj'
---

# azure-functions instructions

## Runtime

- Isolated worker vs in-process conforme `stack.md`.
- `host.json` e `local.settings.json` não commitar secrets.

## Triggers

- Documentar trigger/binding em comentário ou README da function.
- Idempotência em processamento de filas.
- Poison/dead-letter path definido para mensagens não processáveis.
- Timeouts e retries explícitos quando houver chamada externa.

## DI

- Registrar serviços em `Program.cs` do worker isolated.

## Observabilidade

- Application Insights se na stack; correlation id em logs.
- Logar trigger id/message id sem PII ou payload sensível.

## Deploy

- Alinhar a slot/plano documentado em `stack.md`.
