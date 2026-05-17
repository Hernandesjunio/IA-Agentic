# 13 — Workflow diagram (Mermaid completo)

Fluxo alinhado a `REQUIREMENTS.md` e `Prompt.md`: orchestrator → bootstrap → stack → roteamento → gates → handoff → desenvolvimento.

```mermaid
flowchart TD
  Start([Instrução do usuário]) --> Orch[orchestrator-agent]
  Orch --> Boot{bootstrap necessário?}
  Boot -->|sim| Bootstrap[Copiar templates → /.github/]
  Boot -->|não| StackCheck
  Bootstrap --> StackCheck{stack.md status defined?}
  StackCheck -->|não| FillStack[Preencher stack / user validation]
  FillStack --> StackCheck
  StackCheck -->|sim| Classify{Tipo de trabalho}
  Classify -->|feature| RouteF[Roteamento feature]
  Classify -->|refactor| RouteR[Roteamento refactor]
  Classify -->|bugfix| RouteB[Roteamento bugfix]
  RouteF --> PO[po-agent opcional]
  RouteF --> Arch[architect-agent]
  RouteR --> Arch
  RouteB --> TLdirect[techlead-agent]
  PO --> Arch
  Arch --> GateA{architect APPROVED?}
  GateA -->|BLOCKED| Refine[Refinamento / po-agent / usuário]
  Refine --> Arch
  GateA -->|APPROVED| TL[techlead-agent]
  TLdirect --> GateT
  TL --> GateT{techlead APPROVED?}
  GateT -->|BLOCKED| Refine
  GateT -->|APPROVED| MemUpdate[memory-agent: atualizar memory]
  MemUpdate --> SelfCheck[self-consistency-check]
  SelfCheck -->|fail| Escalate[Escalar / corrigir]
  Escalate --> MemUpdate
  SelfCheck -->|pass| Dev[backend-developer-agent]
  Dev --> Valid[Scripts: test / format / validate]
  Valid --> Review[reviewer-agent opcional]
  Review --> Done([Entrega / memory final])
```

## Legenda

- **Hard stop:** stack não `defined`; gate `BLOCKED`; self-consistency `fail`
- **Handoff:** sempre após memory + self-consistency `pass`
- **Projeto alvo:** todos os artefatos de estado em `/.github/`
