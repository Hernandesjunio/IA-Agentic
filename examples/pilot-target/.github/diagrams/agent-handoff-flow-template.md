# Agent handoff flow

Fluxo completo: ver `workflow/workflow/13-workflow-diagram.md` no repo workflow.

Resumo no projeto alvo — atualizar conforme `workflow-state.md`:

```mermaid
flowchart LR
  O[orchestrator] --> S[stack defined]
  S --> A[architect APPROVED]
  A --> T[techlead APPROVED]
  T --> M[memory + self-consistency]
  M --> D[developer]
  D --> R[reviewer opcional]
```
