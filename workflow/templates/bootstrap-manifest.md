# Bootstrap manifest

Copiar do repositório workflow para o **projeto alvo** (não sobrescrever arquivos existentes sem confirmação explícita).

**Perfis seletivos:** ver `bootstrap-profiles.md`. O prompt de bootstrap usa `BOOTSTRAP_PROFILE` (`api-minimal` por defeito no primeiro teste; `full` para cópia completa).

| Origem (workflow) | Destino (projeto alvo) |
|-------------------|------------------------|
| `templates/stack.md.template` | `.github/stack.md` |
| `templates/workflow-state.md.template` | `.github/workflow-state.md` |
| `templates/gates/architect-approval.md.template` | `.github/gates/architect-approval.md` |
| `templates/gates/techlead-approval.md.template` | `.github/gates/techlead-approval.md` |
| `templates/memory/*.md.template` | `.github/memory/*` (remover sufixo `.template`) |
| `templates/bmad/*` | `.github/bmad/*` |
| `templates/evidence/*` | `.github/evidence/*` (inclui `blocker-declaration-template.md`; sem entrada extra) |
| `templates/adr/*` | `.github/adr/*` |
| `templates/diagrams/*` | `.github/diagrams/*` |
| `templates/metrics/workflow-metrics-report.md.template` | `.github/metrics/workflow-metrics-report.md` |
| `scripts/*` | `.github/scripts/*` |
| `instructions/*.instructions.md` | `.github/instructions/*` *(ou subset do perfil)* |
| `skills/*.md` | `.github/skills/*` *(ou subset do perfil)* |
| `prompts/*.prompt.md` | `.github/prompts/*` *(ou subset do perfil)* |
| `copilot/copilot-instructions.md` | Referência no repo workflow apenas |
| `templates/target-copilot-instructions.md.template` | `.github/copilot-instructions.md` |

Criar pastas vazias se não existirem: `.github/bmad`, `.github/evidence`, `.github/adr`, `.github/diagrams`, `.github/gates`, `.github/memory`, `.github/metrics`, `.github/scripts`, `.github/instructions`, `.github/skills`, `.github/prompts`.
