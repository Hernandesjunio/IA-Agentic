# Bootstrap target project

Copie os artefatos do **projeto workflow** para o **projeto alvo** conforme `templates/bootstrap-manifest.md`.

## Parâmetros

- `TARGET_PROJECT_PATH` — caminho absoluto do projeto alvo
- `WORKFLOW_ROOT` — caminho deste repositório workflow
- `BOOTSTRAP_PROFILE` — `api-minimal` (padrão recomendado) ou `full` (cópia completa). Ver `templates/bootstrap-profiles.md`.

## Passos

1. Criar `TARGET_PROJECT_PATH/.github/` e subpastas se não existirem.
2. Para cada entrada do manifest: copiar template → destino **somente se o destino não existir** (idempotente).
3. Renomear `*.md.template` → `*.md` em `memory/`.
4. Copiar `workflow/scripts/*` → `TARGET/.github/scripts/`.
5. Copiar skills conforme `BOOTSTRAP_PROFILE` em `templates/bootstrap-profiles.md` → `TARGET/.github/skills/` (não usar `skills/*` inteiro quando o perfil for `api-minimal`).
6. Copiar instructions e prompts conforme o mesmo perfil (substitui cópia cega de `instructions/*` e `prompts/*` quando não for `full`).
7. Inicializar `workflow-state.md`: fase `bootstrap`, agente atual `orchestrator`.
8. Inicializar `stack.md` com `status: draft` e `bootstrap_profile` igual ao perfil usado.
9. Inicializar gates com `status: PENDING`.
10. Registrar evidence: `evidence/bootstrap-report.md` com lista de arquivos criados/ignorados e o `BOOTSTRAP_PROFILE` aplicado.

## Saída

Relatório markdown com caminhos criados e próximo passo: definir `stack.md`.
