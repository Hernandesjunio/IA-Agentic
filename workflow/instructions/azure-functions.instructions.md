# azure-functions instructions

## Runtime

- Isolated worker vs in-process conforme `stack.md`.
- `host.json` e `local.settings.json` não commitar secrets.

## Triggers

- Documentar trigger/binding em comentário ou README da function.
- Idempotência em processamento de filas.

## DI

- Registrar serviços em `Program.cs` do worker isolated.

## Observabilidade

- Application Insights se na stack; correlation id em logs.

## Deploy

- Alinhar a slot/plano documentado em `stack.md`.
