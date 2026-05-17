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
  GateT -->|APPROVED| ReqCheck{requisitos claros e sem blocker crítico?}
  ReqCheck -->|não| Refine
  ReqCheck -->|sim| MemUpdate[memory-agent: atualizar memory]
  MemUpdate --> SelfCheck[self-consistency-check]
  SelfCheck -->|fail| Escalate[Escalar / corrigir]
  Escalate --> MemUpdate
  SelfCheck -->|pass| Handoff[handoff: validation-history pass]
  Handoff --> Dev[backend-developer-agent]
  Dev --> Valid[Scripts: test / format / validate]
  Valid --> Review[reviewer-agent opcional]
  Review --> Done([Entrega / memory final])
```

## Legenda

- **Hard stop:** stack não `defined`; gate `BLOCKED`; requisito ambíguo bloqueante; self-consistency `fail`
- **Handoff:** sempre após memory + último `self-consistency` em `validation-history.md` = `pass`
- **Projeto alvo:** todos os artefatos de estado em `/.github/`
