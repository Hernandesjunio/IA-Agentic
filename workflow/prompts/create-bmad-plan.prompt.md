# create-bmad-plan

Gere ou atualize o pacote BMAD no **projeto alvo** (`/.github/bmad/`).

## Pré-condições

- `stack.md` → `status: defined` (recomendado antes de architecture/execution)
- Caminho do projeto alvo informado

## Entrada

- Objetivo da demanda (feature/refactor/bugfix)
- Artefatos existentes (brief, model analysis)

## Passos

Critérios mínimos por documento: `workflow/workflow/01-bmad-lifecycle.md` e checklists “Definition of done (mínimo)” nos templates BMAD.

1. Preencher `business-brief-template.md` se ausente ou incompleto.
2. Preencher `model-analysis-template.md` se houver domínio/dados novos.
3. Esboçar `architecture-plan-template.md` com camadas, boundaries, SOLID/Clean Architecture, segurança e perguntas abertas bloqueantes.
4. Registrar decisões iniciais em `decision-log-template.md`.
5. Não preencher `execution-plan-template.md` sem architect APPROVED.

## Saída

- Arquivos BMAD atualizados no alvo
- Diagramas aplicáveis atualizados em `/.github/diagrams/` quando arquitetura ou fluxo mudarem
- Entrada em `evidence/evidence-trail-template.md`
- Atualizar `memory/memory.md` com links

## Evidence

Listar arquivos lidos (código, ADRs) em `source-map-template.md`.
