# 01 — BMAD lifecycle

Documentos BMAD vivem no **projeto alvo** em `/.github/bmad/`, instanciados a partir de `templates/bmad/`.

## Sequência sugerida

1. `business-brief-template.md` — contexto de negócio (PO)
2. `model-analysis-template.md` — análise de domínio/modelo
3. `architecture-plan-template.md` — plano arquitetural (Architect)
4. `decision-log-template.md` — decisões incrementais
5. `execution-plan-template.md` — plano de execução (Tech Lead)

## Critérios mínimos de completude (para avançar fase)

Os templates são propositadamente enxutos; ainda assim, para evitar BMAD “vazio” que passa por inércia, considere **mínimo**:

| Documento | Critérios mínimos (checklist) |
|----------|-------------------------------|
| Business brief | Problema e objetivo claros; stakeholders listados; critérios de aceite **mensuráveis/testáveis**; fora de escopo; riscos de negócio principais. |
| Model analysis | Entidades e relacionamentos principais; regras de domínio/invariantes; eventos relevantes (se existirem); questões em aberto (incluindo blockers). |
| Architecture plan | Componentes e boundaries; direção de dependências (Clean); integrações; segurança e resiliência; ADRs propostos (se houver trade-offs); riscos arquiteturais. |
| Decision log | Pelo menos 1 decisão relevante (ou nota explícita de “sem decisões significativas ainda”) com alternativas e motivo. |
| Execution plan | Complexidade preenchida (nota/técnica/confidence/evidências); CoVe preenchido; tarefas atômicas com validação/negative validation; ordem de implementação; testes e observabilidade; definition of done. |

## Gates

BMAD de implementação só avança com stack `defined` e gates de aprovação conforme `09-approval-gates-policy.md`.
