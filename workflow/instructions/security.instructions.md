---
description: 'Segurança de API, auth, dados sensíveis e práticas OWASP no backend e CI.'
applyTo: '**/*.cs, **/*.csproj, **/.github/workflows/*.yml'
---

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
- CodeQL/SAST quando a stack ou CI/CD do alvo usar GitHub Actions ou exigir varredura.

## Agent safety

- Fail-closed para auth, autorização, secrets, PII e escopo de permissões ambíguos.
- Usar menor privilégio em tokens, roles, service principals e permissões de pipeline.
- Registrar audit/evidence para comandos de segurança, findings e decisões de aceite de risco.
- Não mascarar findings críticos como warnings; recomendar gate `BLOCKED`.

## Gate

Falha crítica → architect `BLOCKED` + `blocker-declaration-template.md`.
