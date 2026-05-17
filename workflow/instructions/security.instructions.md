# security instructions

## OWASP API

- Validar input; limitar payload; rate limit se público.
- Autorização em recurso, não só autenticação.

## Secrets

- User Secrets / Key Vault / variáveis de pipeline — nunca no repo.

## SQL

- Parâmetros; sem concatenação de SQL dinâmico não sanitizado.

## Dependências

- Alertar pacotes vulneráveis (`dotnet list package --vulnerable`).

## Gate

Falha crítica → architect `BLOCKED` + `blocker-declaration-template.md`.
