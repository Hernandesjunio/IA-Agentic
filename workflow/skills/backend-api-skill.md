---
name: backend-api
description: 'Implementar ou revisar APIs ASP.NET Core com camadas, DTOs e evidence após stack e gates.'
---

# backend-api skill

Domínio: APIs ASP.NET Core no projeto alvo.

**Skill vs instruction:** esta skill orienta o **agente** (contexto, checklist, handoff). `instructions/backend-api.instructions.md` são regras para o **IDE/Copilot** no projeto alvo após bootstrap.

## Quando usar

Tarefas `TASK-*` marcadas como API em `task-memory.md`.

## Entradas

- `stack.md`, `task-memory.md`, `instructions/backend-api.instructions.md`, gates APPROVED.

## Saídas

- Endpoints/handlers, testes, `task-memory.md` e evidence atualizados.

## Referências

- `instructions/backend-api.instructions.md`
- `prompts/implement-backend-api.prompt.md`

## Checklist

- [ ] Gates APPROVED + stack defined
- [ ] Boundaries API/Application/Domain/Infrastructure preservados
- [ ] DTOs, ProblemDetails e OpenAPI conforme stack
- [ ] DIP para persistência e integrações externas
- [ ] ProblemDetails, auth, testes
- [ ] Evidence + comando `dotnet build/test`

## Evidence esperada

- Logs de build/teste ou relatório equivalente; ligação a gate quando mudança for estrutural.

## Critério de parada

- Bloquear se gate não estiver APPROVED ou se a API violar contratos registrados em BMAD/stack.
