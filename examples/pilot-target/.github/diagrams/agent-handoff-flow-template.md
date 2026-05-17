# Agent handoff flow

Fluxo completo: ver `workflow/workflow/13-workflow-diagram.md` no repo workflow.

Resumo no projeto alvo — atualizar conforme `workflow-state.md`:

```mermaid
flowchart LR
  O[orchestrator] --> S[stack defined]
  S --> A[architect APPROVED]
  A --> T[techlead APPROVED]
  T --> C[complexidade + plano validado]
  C --> B{sem blocker critico open?}
  B -->|nao| Rf[refinamento]
  B -->|sim| M[memory + validation-history pass]
  M --> D[developer]
  D --> R[reviewer opcional]
```
