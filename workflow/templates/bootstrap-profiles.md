# Bootstrap profiles (contexto seletivo)

Use um perfil para reduzir cópia de skills/prompts/instructions irrelevantes ao projeto alvo.

| Perfil | Quando usar | Copia |
|--------|-------------|--------|
| `api-minimal` | API .NET REST simples (primeiro teste, MVP) | Instructions/skills/prompts de API + core de workflow |
| `full` | Projeto desconhecido ou multi-domínio | Tudo conforme `bootstrap-manifest.md` (comportamento legado) |

## `api-minimal` — listas

### Instructions (`workflow/instructions/` → `.github/instructions/`)

- `backend-api.instructions.md`
- `testing.instructions.md`
- `error-handling.instructions.md`
- `logging-observability.instructions.md`
- `dependency-injection.instructions.md`
- `configuration.instructions.md`
- `security.instructions.md`

### Skills (`workflow/skills/` → `.github/skills/`)

- `backend-api-skill.md`
- `test-generation-skill.md`
- `error-handling-skill.md`
- `observability-skill.md`
- `security-skill.md`
- `complexity-classification-skill.md`

### Prompts (`workflow/prompts/` → `.github/prompts/`)

- `bootstrap-target-project.prompt.md`
- `create-bmad-plan.prompt.md`
- `self-consistency-check.prompt.md`
- `decompose-atomic-tasks.prompt.md`
- `implement-backend-api.prompt.md`
- `generate-tests.prompt.md`
- `review-pr.prompt.md`
- `update-memory.prompt.md`
- `validate-evidence-trail.prompt.md`

## `full`

Copiar conforme tabela em `bootstrap-manifest.md` (`skills/*.md`, `prompts/*.prompt.md`, `instructions/*.instructions.md`).
