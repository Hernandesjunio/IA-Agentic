# Bootstrap target project

Copie os artefatos do **projeto workflow** para o **projeto alvo** conforme `templates/bootstrap-manifest.md`.

## Parâmetros

- `TARGET_PROJECT_PATH` — caminho absoluto do projeto alvo
- `WORKFLOW_ROOT` — caminho deste repositório workflow

## Passos

1. Criar `TARGET_PROJECT_PATH/.github/` e subpastas se não existirem.
2. Para cada entrada do manifest: copiar template → destino **somente se o destino não existir** (idempotente).
3. Renomear `*.md.template` → `*.md` em `memory/`.
4. Copiar `workflow/scripts/*` → `TARGET/.github/scripts/`.
5. Inicializar `workflow-state.md`: fase `bootstrap`, agente atual `orchestrator`.
6. Inicializar `stack.md` com `status: draft`.
7. Inicializar gates com `status: PENDING`.
8. Registrar evidence: `evidence/bootstrap-report.md` com lista de arquivos criados/ignorados.

## Saída

Relatório markdown com caminhos criados e próximo passo: definir `stack.md`.
